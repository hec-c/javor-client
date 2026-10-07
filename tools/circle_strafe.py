"""
circle_strafe.py - W -> A -> S -> D -> W по кругу на уровне ОС (Windows).

Работает вне игры: перехватывает клавиатуру low-level хуком и шлёт нажатия
через SendInput скан-кодами (их видят и DirectInput / RawInput игры).

Запуск:
    python circle_strafe.py                 # активно только в окне "Roblox"
    python circle_strafe.py --window ""     # в любом окне
    python circle_strafe.py --rps 3 --steps 8 --dwell 0.85

Горячие клавиши:
    F6  - вкл / выкл кружение
    F7  - сменить направление (W-A-S-D  <->  W-D-S-A)
    F9  - медленнее      F10 - быстрее
    F11 - режим ходьбы (dwell <-> mix)
    F8  - выход

Ходьба во время кружения:
    Пока кружение включено, физические W/A/S/D не доходят до игры напрямую.
    Скрипт читает их как "куда игрок хочет идти" и сам решает, что нажать.
    В Роблоксе (и большинстве игр от 3-го лица) WASD считается от камеры, а
    персонаж поворачивается туда, куда идёт. Поэтому клавиша круга, на которой
    скрипт сейчас стоит, и есть то, куда смотрит / идёт персонаж.

    dwell (по умолчанию) - круг не прерывается, персонаж крутится полный оборот,
        но скрипт знает, на какой клавише он сейчас:
          - круг дошёл до стороны, куда ты хочешь идти - задерживается на ней;
          - круг на противоположной стороне - проскакивает её почти сразу;
          - боковые - обычная скорость.
        Время оборота при этом не меняется. В сумме персонаж едет, куда жмёшь.
        --dwell 0..0.95: сила (0.8: ~5x дольше на нужной клавише, чем без
        ходьбы, на противоположной ~в 2 раза меньше). Больше = быстрее ход.
        --boost: на боковых клавишах дожимать ещё и клавишу ходьбы
        (A -> A+W), ход быстрее, но круг становится "ломаным".

    mix - к кругу просто прибавляется направление ходьбы:
        итог = круг + направление_ходьбы * walk
        walk < 1   - петли, которые ползут в сторону ходьбы
        walk > 1   - круга почти нет, змейка

    Отпустил WASD, и снова чистый круг на месте.
    Выключил (F6), и скрипт возвращает игре те клавиши, которые ты сейчас держишь.
"""

import argparse
import ctypes
import math
import sys
import threading
import time

# ---------------------------------------------------------------- constants

VK_W, VK_A, VK_S, VK_D = 0x57, 0x41, 0x53, 0x44
VK_F6, VK_F7, VK_F8, VK_F9, VK_F10, VK_F11 = 0x75, 0x76, 0x77, 0x78, 0x79, 0x7A

SCAN = {"w": 0x11, "a": 0x1E, "s": 0x1F, "d": 0x20}
VK_TO_KEY = {VK_W: "w", VK_A: "a", VK_S: "s", VK_D: "d"}

WM_KEYDOWN, WM_KEYUP, WM_SYSKEYDOWN, WM_SYSKEYUP = 0x100, 0x101, 0x104, 0x105
WH_KEYBOARD_LL = 13
INPUT_KEYBOARD = 1
KEYEVENTF_KEYUP = 0x0002
KEYEVENTF_SCANCODE = 0x0008

MAGIC = 0x5C1C1E  # помечаем свои события, чтобы хук их пропускал

SIN_22_5 = math.sin(math.radians(22.5))
CIRCLE4 = ["w", "a", "s", "d"]  # угол 0, 90, 180, 270 градусов


# ------------------------------------------------------------- pure logic

def circle_vector(angle):
    """angle=0 -> W, pi/2 -> A, pi -> S, 3pi/2 -> D. Возвращает (x=вправо, y=вперёд)."""
    return -math.sin(angle), math.cos(angle)


def quantize8(x, y):
    """Вектор -> набор клавиш (одна из 8 сторон)."""
    m = math.hypot(x, y)
    if m < 1e-3:
        return frozenset()
    keys = set()
    if x > SIN_22_5 * m:
        keys.add("d")
    elif x < -SIN_22_5 * m:
        keys.add("a")
    if y > SIN_22_5 * m:
        keys.add("w")
    elif y < -SIN_22_5 * m:
        keys.add("s")
    return frozenset(keys)


def walk_vector(physical):
    x = (1 if "d" in physical else 0) - (1 if "a" in physical else 0)
    y = (1 if "w" in physical else 0) - (1 if "s" in physical else 0)
    m = math.hypot(x, y)
    return (x / m, y / m) if m else (0.0, 0.0)


def circle_keys(angle, steps):
    """Клавиши чистого круга для угла: на какой кнопке сейчас персонаж."""
    if steps == 4:
        idx = int(round((angle % math.tau) / (math.pi / 2))) % 4
        return frozenset(CIRCLE4[idx])
    return quantize8(*circle_vector(angle))


def walk_angle(wx, wy):
    """Направление ходьбы в той же системе углов, что и круг (0 = W, pi/2 = A)."""
    return math.atan2(-wx, wy)


def dwell_rate(angle, target, strength):
    """Множитель скорости вращения: медленно у target, быстро напротив.
    Нормирован так, что полный оборот занимает столько же времени."""
    s = min(max(strength, 0.0), 0.95)
    return (1.0 - s * math.cos(angle - target)) / math.sqrt(1.0 - s * s)


def desired_keys(angle, physical, steps, walk, mode="dwell", boost=False):
    wx, wy = walk_vector(physical)
    if wx == 0 and wy == 0:
        return circle_keys(angle, steps)
    if mode == "mix":
        cx, cy = circle_vector(angle)
        return quantize8(cx + wx * walk, cy + wy * walk)
    keys = circle_keys(angle, steps)
    if boost:
        kx, ky = walk_vector(keys)
        if kx * wx + ky * wy > -0.5:  # не противоположная сторона
            keys = quantize8(kx + wx, ky + wy)
    return keys


# ------------------------------------------------------------ win32 layer

class Win32:
    def __init__(self):
        from ctypes import wintypes as wt

        self.wt = wt
        self.user32 = ctypes.WinDLL("user32", use_last_error=True)
        self.kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
        self.winmm = ctypes.WinDLL("winmm")

        ULONG_PTR = ctypes.c_size_t
        LRESULT = ctypes.c_ssize_t

        class KEYBDINPUT(ctypes.Structure):
            _fields_ = [("wVk", wt.WORD), ("wScan", wt.WORD), ("dwFlags", wt.DWORD),
                        ("time", wt.DWORD), ("dwExtraInfo", ULONG_PTR)]

        class MOUSEINPUT(ctypes.Structure):
            _fields_ = [("dx", wt.LONG), ("dy", wt.LONG), ("mouseData", wt.DWORD),
                        ("dwFlags", wt.DWORD), ("time", wt.DWORD),
                        ("dwExtraInfo", ULONG_PTR)]

        class HARDWAREINPUT(ctypes.Structure):
            _fields_ = [("uMsg", wt.DWORD), ("wParamL", wt.WORD), ("wParamH", wt.WORD)]

        class _U(ctypes.Union):
            _fields_ = [("ki", KEYBDINPUT), ("mi", MOUSEINPUT), ("hi", HARDWAREINPUT)]

        class INPUT(ctypes.Structure):
            _anonymous_ = ("u",)
            _fields_ = [("type", wt.DWORD), ("u", _U)]

        class KBDLLHOOKSTRUCT(ctypes.Structure):
            _fields_ = [("vkCode", wt.DWORD), ("scanCode", wt.DWORD), ("flags", wt.DWORD),
                        ("time", wt.DWORD), ("dwExtraInfo", ULONG_PTR)]

        self.INPUT, self.KBDLLHOOKSTRUCT = INPUT, KBDLLHOOKSTRUCT
        self.HOOKPROC = ctypes.WINFUNCTYPE(LRESULT, ctypes.c_int, wt.WPARAM, wt.LPARAM)

        u = self.user32
        u.SendInput.argtypes = (wt.UINT, ctypes.POINTER(INPUT), ctypes.c_int)
        u.SendInput.restype = wt.UINT
        u.SetWindowsHookExW.argtypes = (ctypes.c_int, self.HOOKPROC, wt.HINSTANCE, wt.DWORD)
        u.SetWindowsHookExW.restype = wt.HHOOK
        u.CallNextHookEx.argtypes = (wt.HHOOK, ctypes.c_int, wt.WPARAM, wt.LPARAM)
        u.CallNextHookEx.restype = LRESULT
        u.UnhookWindowsHookEx.argtypes = (wt.HHOOK,)
        u.GetMessageW.argtypes = (ctypes.POINTER(wt.MSG), wt.HWND, wt.UINT, wt.UINT)
        u.GetForegroundWindow.restype = wt.HWND
        u.GetWindowTextW.argtypes = (wt.HWND, wt.LPWSTR, ctypes.c_int)
        self.kernel32.GetModuleHandleW.restype = wt.HMODULE

    def send(self, events):
        """events: список (key, down)."""
        if not events:
            return
        arr = (self.INPUT * len(events))()
        for i, (key, down) in enumerate(events):
            arr[i].type = INPUT_KEYBOARD
            arr[i].ki.wVk = 0
            arr[i].ki.wScan = SCAN[key]
            arr[i].ki.dwFlags = KEYEVENTF_SCANCODE | (0 if down else KEYEVENTF_KEYUP)
            arr[i].ki.dwExtraInfo = MAGIC
        self.user32.SendInput(len(events), arr, ctypes.sizeof(self.INPUT))

    def foreground_title(self):
        hwnd = self.user32.GetForegroundWindow()
        if not hwnd:
            return ""
        buf = ctypes.create_unicode_buffer(256)
        self.user32.GetWindowTextW(hwnd, buf, 256)
        return buf.value


# ------------------------------------------------------------------ app

class CircleStrafe:
    def __init__(self, args):
        self.args = args
        self.w = Win32()
        self.lock = threading.Lock()
        self.active = False       # включено пользователем (F6)
        self.running = False      # включено И нужное окно в фокусе -> хук блокирует WASD
        self.stop = False
        self.clockwise = args.clockwise
        self.rps = args.rps
        self.walk_mode = args.walk_mode
        self.physical = set()     # что реально зажато на клавиатуре
        self.game = set()         # что, по нашим данным, видит игра
        self.fkeys_down = set()
        self.hook = None
        self._proc = self.w.HOOKPROC(self._hook_proc)  # держим ссылку от GC

    # -- хук клавиатуры (поток с message loop)
    def _hook_proc(self, code, wparam, lparam):
        if code == 0:
            kb = ctypes.cast(lparam, ctypes.POINTER(self.w.KBDLLHOOKSTRUCT)).contents
            if kb.dwExtraInfo != MAGIC:
                down = wparam in (WM_KEYDOWN, WM_SYSKEYDOWN)
                up = wparam in (WM_KEYUP, WM_SYSKEYUP)
                vk = kb.vkCode
                key = VK_TO_KEY.get(vk)
                if key:
                    with self.lock:
                        if down:
                            self.physical.add(key)
                        elif up:
                            self.physical.discard(key)
                        if self.running:
                            return 1  # глотаем, игра получит только то, что смешаем мы
                        if down:
                            self.game.add(key)
                        elif up:
                            self.game.discard(key)
                elif vk in (VK_F6, VK_F7, VK_F8, VK_F9, VK_F10, VK_F11):
                    if down and vk not in self.fkeys_down:
                        self.fkeys_down.add(vk)
                        self._hotkey(vk)
                    elif up:
                        self.fkeys_down.discard(vk)
        return self.w.user32.CallNextHookEx(self.hook, code, wparam, lparam)

    def _hotkey(self, vk):
        with self.lock:
            if vk == VK_F6:
                self.active = not self.active
                print("[F6] кружение:", "ВКЛ" if self.active else "выкл")
            elif vk == VK_F7:
                self.clockwise = not self.clockwise
                print("[F7] направление:", "W-D-S-A" if self.clockwise else "W-A-S-D")
            elif vk == VK_F9:
                self.rps = max(0.25, round(self.rps - 0.25, 2))
                print(f"[F9] скорость: {self.rps} об/с")
            elif vk == VK_F10:
                self.rps = min(10.0, round(self.rps + 0.25, 2))
                print(f"[F10] скорость: {self.rps} об/с")
            elif vk == VK_F11:
                self.walk_mode = "mix" if self.walk_mode == "dwell" else "dwell"
                print("[F11] режим ходьбы:", self.walk_mode)
            elif vk == VK_F8:
                self.stop = True
                self.w.user32.PostQuitMessage(0)

    # -- генератор нажатий
    def _sync(self, desired):
        """Под self.lock: привести self.game к desired."""
        events = [(k, False) for k in self.game - desired]
        events += [(k, True) for k in desired - self.game]
        if events:
            self.w.send(events)
            self.game = set(desired)

    def _worker(self):
        angle = 0.0
        last = time.perf_counter()
        tick = self.args.tick / 1000.0
        window = self.args.window.lower()
        while not self.stop:
            now = time.perf_counter()
            dt = min(now - last, 0.1)
            last = now
            focused = not window or window in self.w.foreground_title().lower()
            with self.lock:
                run = self.active and focused
                if run and not self.running:
                    angle = 0.0  # каждый запуск начинаем с W
                self.running = run
                if run:
                    sign = -1.0 if self.clockwise else 1.0
                    rate = 1.0
                    wx, wy = walk_vector(self.physical)
                    if self.walk_mode == "dwell" and (wx or wy):
                        rate = dwell_rate(angle, walk_angle(wx, wy), self.args.dwell)
                    angle = (angle + sign * math.tau * self.rps * rate * dt) % math.tau
                    desired = desired_keys(angle, self.physical, self.args.steps,
                                           self.args.walk, self.walk_mode,
                                           self.args.boost)
                else:
                    desired = frozenset(self.physical)
                self._sync(desired)
            time.sleep(tick)
        with self.lock:
            self.running = False
            self._sync(frozenset(self.physical))

    def run(self):
        u = self.w.user32
        self.w.winmm.timeBeginPeriod(1)
        self.hook = u.SetWindowsHookExW(WH_KEYBOARD_LL, self._proc,
                                        self.w.kernel32.GetModuleHandleW(None), 0)
        if not self.hook:
            raise OSError(ctypes.get_last_error(), "SetWindowsHookExW failed")
        worker = threading.Thread(target=self._worker, daemon=True)
        worker.start()
        print("circle_strafe запущен. F6 вкл/выкл, F7 направление, "
              "F9/F10 скорость, F11 режим ходьбы, F8 выход.")
        print(f"окно: {self.args.window or 'любое'}, скорость {self.rps} об/с, "
              f"шагов {self.args.steps}, ходьба {self.walk_mode} "
              f"(dwell {self.args.dwell}, walk {self.args.walk})")
        msg = self.w.wt.MSG()
        try:
            while u.GetMessageW(ctypes.byref(msg), None, 0, 0) > 0:
                u.TranslateMessage(ctypes.byref(msg))
                u.DispatchMessageW(ctypes.byref(msg))
        finally:
            self.stop = True
            worker.join(1.0)
            u.UnhookWindowsHookEx(self.hook)
            self.w.winmm.timeEndPeriod(1)
            print("выход")


def main():
    p = argparse.ArgumentParser(description="W-A-S-D по кругу с возможностью ходить")
    p.add_argument("--rps", type=float, default=2.0,
                   help="оборотов в секунду (по умолчанию 2)")
    p.add_argument("--steps", type=int, choices=(4, 8), default=4,
                   help="4 = чистые W,A,S,D по очереди; 8 = с диагоналями, плавнее")
    p.add_argument("--walk-mode", choices=("dwell", "mix"), default="dwell",
                   help="dwell = задерживаться на нужной клавише (по умолчанию); "
                        "mix = прибавлять направление к кругу")
    p.add_argument("--dwell", type=float, default=0.8,
                   help="dwell: сила 0..0.95, больше = быстрее ход (по умолчанию 0.8)")
    p.add_argument("--boost", action="store_true",
                   help="dwell: на боковых клавишах дожимать клавишу ходьбы")
    p.add_argument("--walk", type=float, default=0.6,
                   help="mix: <1 петли, >1 змейка (по умолчанию 0.6)")
    p.add_argument("--clockwise", action="store_true",
                   help="начать в направлении W-D-S-A")
    p.add_argument("--window", default="Roblox",
                   help='работать только если заголовок окна содержит это ("" = везде)')
    p.add_argument("--tick", type=float, default=4.0, help="период обновления, мс")
    args = p.parse_args()
    if sys.platform != "win32":
        sys.exit("скрипт работает только на Windows")
    CircleStrafe(args).run()


if __name__ == "__main__":
    main()
