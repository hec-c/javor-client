"""
circle_strafe.py - спинбот + нормальная ходьба на уровне ОС (Windows, Roblox).

Работает вне игры: low-level хуки клавиатуры/мыши + SendInput (скан-коды и
относительные движения мыши, их видят RawInput / DirectInput игры).

=============================================================================
Почему два движка
=============================================================================
В Роблоксе в обычном режиме персонаж всегда смотрит туда, куда идёт. Поэтому
крутя только WASD нельзя одновременно ровно крутиться и идти: пока персонаж
смотрит назад - он и идёт назад.

mouse (по умолчанию, НОВОЕ) - крутим мышью.
    В Shift Lock или от 1-го лица персонаж всегда смотрит туда же, куда камера.
    Скрипт сам двигает мышь -> персонаж крутится на месте вокруг своей оси.
    Скрипт точно знает, на какой угол он сейчас повёрнут, и пересчитывает твои
    WASD под этот угол: держишь W, персонаж повёрнут на 90 вправо -> скрипт жмёт
    A, на 180 -> S, и т.д. (с промежуточными диагоналями). В итоге персонаж
    крутится, а идёт ровно туда, куда ты жмёшь, с полной скоростью.
    "Вперёд" = куда смотрела камера в момент включения (F6).
    Своей мышью можно поворачивать это "вперёд" прямо во время кручения.
    Камера крутится вместе с персонажем - это ограничение Роблокса, снаружи
    игры иначе нельзя.

keys (старое) - W -> A -> S -> D по кругу клавишами, без Shift Lock.
    Камера стоит на месте, но ходьба - компромисс: на нужной клавише круг
    задерживается, на противоположной проскакивает (--dwell).

=============================================================================
Запуск
=============================================================================
    python circle_strafe.py                       # движок mouse, окно Roblox
    python circle_strafe.py --px360 1430 --rps 2
    python circle_strafe.py --engine keys --rps 4
    python circle_strafe.py --window ""           # в любом окне

Первый запуск движка mouse - КАЛИБРОВКА (один раз):
    1. В Роблоксе включи Shift Lock (или 1-е лицо), кружение выключено.
    2. Жми F12 - скрипт сделает "один полный оборот".
    3. Если камера недокрутила - PgUp (+), перекрутила - PgDn (-). Повторяй F12,
       пока оборот не станет ровно 360 градусов.
    4. Запомни напечатанное значение и дальше запускай с --px360 ЗНАЧЕНИЕ.
    Значение зависит от чувствительности мыши в Роблоксе. В Windows лучше
    выключить "Повышенная точность установки указателя".

Горячие клавиши:
    F6  - вкл / выкл
    F7  - направление вращения
    F9 / F10 - медленнее / быстрее
    F11 - движок mouse <-> keys
    F12 - тестовый оборот (калибровка, только когда выключено)
    PgUp / PgDn - калибровка px360 (только когда выключено)
    F8  - выход
"""

import argparse
import ctypes
import math
import sys
import threading
import time

# ---------------------------------------------------------------- constants

VK_W, VK_A, VK_S, VK_D = 0x57, 0x41, 0x53, 0x44
VK_F6, VK_F7, VK_F8, VK_F9, VK_F10, VK_F11, VK_F12 = range(0x75, 0x7C)
VK_PRIOR, VK_NEXT = 0x21, 0x22
HOTKEYS = (VK_F6, VK_F7, VK_F8, VK_F9, VK_F10, VK_F11, VK_F12, VK_PRIOR, VK_NEXT)

SCAN = {"w": 0x11, "a": 0x1E, "s": 0x1F, "d": 0x20}
VK_TO_KEY = {VK_W: "w", VK_A: "a", VK_S: "s", VK_D: "d"}

WM_KEYDOWN, WM_KEYUP, WM_SYSKEYDOWN, WM_SYSKEYUP = 0x100, 0x101, 0x104, 0x105
WM_MOUSEMOVE = 0x200
WH_KEYBOARD_LL, WH_MOUSE_LL = 13, 14
INPUT_MOUSE, INPUT_KEYBOARD = 0, 1
KEYEVENTF_KEYUP, KEYEVENTF_SCANCODE = 0x0002, 0x0008
MOUSEEVENTF_MOVE = 0x0001

MAGIC = 0x5C1C1E  # помечаем свои события, чтобы хуки их пропускали

SIN_22_5 = math.sin(math.radians(22.5))
CIRCLE4 = ["w", "a", "s", "d"]
# 8 направлений по углу (0 = W, против часовой = влево): W, WA, A, AS, S, SD, D, DW
DIR8 = [frozenset(k) for k in ("w", "wa", "a", "as", "s", "sd", "d", "dw")]


# ------------------------------------------------------------- pure logic
# Углы: 0 = вперёд (W), pi/2 = влево (A), pi = назад (S), 3pi/2 = вправо (D).

def circle_vector(angle):
    """Возвращает (x=вправо, y=вперёд)."""
    return -math.sin(angle), math.cos(angle)


def quantize8(x, y):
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


def walk_vector(keys):
    x = (1 if "d" in keys else 0) - (1 if "a" in keys else 0)
    y = (1 if "w" in keys else 0) - (1 if "s" in keys else 0)
    m = math.hypot(x, y)
    return (x / m, y / m) if m else (0.0, 0.0)


def walk_angle(wx, wy):
    return math.atan2(-wx, wy)


class Dither:
    """Точное направление из 8 клавиш: чередует две соседние стороны
    в нужной пропорции (как ШИМ), чтобы среднее направление было точным."""

    def __init__(self):
        self.err = 0.0

    def keys(self, angle):
        pos = (angle % math.tau) / (math.pi / 4)
        lo = int(pos) % 8
        frac = pos - int(pos)
        self.err += frac
        if self.err >= 0.5:
            self.err -= 1.0
            return DIR8[(lo + 1) % 8]
        return DIR8[lo]


def mouse_walk_keys(physical, turn, dither):
    """Движок mouse: turn = на сколько камера/персонаж повёрнуты ВПРАВО от
    исходного "вперёд" (рад). Возвращает клавиши, ведущие в нужную сторону мира."""
    wx, wy = walk_vector(physical)
    if wx == 0 and wy == 0:
        return frozenset()
    # камера повернулась вправо на turn -> мировое "вперёд" теперь слева на turn
    return dither.keys(walk_angle(wx, wy) + turn)


def circle_keys(angle, steps):
    if steps == 4:
        idx = int(round((angle % math.tau) / (math.pi / 2))) % 4
        return frozenset(CIRCLE4[idx])
    return quantize8(*circle_vector(angle))


def dwell_rate(angle, target, strength):
    """Движок keys: медленно у target, быстро напротив; период оборота тот же."""
    s = min(max(strength, 0.0), 0.95)
    return (1.0 - s * math.cos(angle - target)) / math.sqrt(1.0 - s * s)


def keys_engine_keys(angle, physical, steps):
    return circle_keys(angle, steps)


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

        class MSLLHOOKSTRUCT(ctypes.Structure):
            _fields_ = [("pt", wt.POINT), ("mouseData", wt.DWORD), ("flags", wt.DWORD),
                        ("time", wt.DWORD), ("dwExtraInfo", ULONG_PTR)]

        self.INPUT = INPUT
        self.KBDLLHOOKSTRUCT, self.MSLLHOOKSTRUCT = KBDLLHOOKSTRUCT, MSLLHOOKSTRUCT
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
        u.GetCursorPos.argtypes = (ctypes.POINTER(wt.POINT),)
        self.kernel32.GetModuleHandleW.restype = wt.HMODULE

    def send_keys(self, events):
        """events: список (key, down)."""
        if not events:
            return
        arr = (self.INPUT * len(events))()
        for i, (key, down) in enumerate(events):
            arr[i].type = INPUT_KEYBOARD
            arr[i].ki.wScan = SCAN[key]
            arr[i].ki.dwFlags = KEYEVENTF_SCANCODE | (0 if down else KEYEVENTF_KEYUP)
            arr[i].ki.dwExtraInfo = MAGIC
        self.user32.SendInput(len(events), arr, ctypes.sizeof(self.INPUT))

    def send_mouse(self, dx):
        if not dx:
            return
        inp = self.INPUT()
        inp.type = INPUT_MOUSE
        inp.mi.dx = dx
        inp.mi.dwFlags = MOUSEEVENTF_MOVE
        inp.mi.dwExtraInfo = MAGIC
        self.user32.SendInput(1, ctypes.byref(inp), ctypes.sizeof(self.INPUT))

    def cursor_x(self):
        pt = self.wt.POINT()
        self.user32.GetCursorPos(ctypes.byref(pt))
        return pt.x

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
        self.active = False
        self.running = False      # active И окно в фокусе -> хук глотает WASD
        self.stop = False
        self.engine = args.engine
        self.clockwise = args.clockwise
        self.rps = args.rps
        self.px360 = args.px360
        self.physical = set()     # что реально зажато
        self.game = set()         # что, по нашим данным, видит игра
        self.phys_dx = 0          # своё движение мыши игрока (для mouse)
        self.calibrate = False
        self.fkeys_down = set()
        self.kb_hook = self.ms_hook = None
        self._kb_proc = self.w.HOOKPROC(self._kb_hook)
        self._ms_proc = self.w.HOOKPROC(self._ms_hook)

    # -- хуки (поток с message loop)
    def _kb_hook(self, code, wparam, lparam):
        if code == 0:
            kb = ctypes.cast(lparam, ctypes.POINTER(self.w.KBDLLHOOKSTRUCT)).contents
            if kb.dwExtraInfo != MAGIC:
                down = wparam in (WM_KEYDOWN, WM_SYSKEYDOWN)
                up = wparam in (WM_KEYUP, WM_SYSKEYUP)
                key = VK_TO_KEY.get(kb.vkCode)
                if key:
                    with self.lock:
                        if down:
                            self.physical.add(key)
                        elif up:
                            self.physical.discard(key)
                        if self.running:
                            return 1
                        if down:
                            self.game.add(key)
                        elif up:
                            self.game.discard(key)
                elif kb.vkCode in HOTKEYS:
                    if down and kb.vkCode not in self.fkeys_down:
                        self.fkeys_down.add(kb.vkCode)
                        self._hotkey(kb.vkCode)
                    elif up:
                        self.fkeys_down.discard(kb.vkCode)
        return self.w.user32.CallNextHookEx(self.kb_hook, code, wparam, lparam)

    def _ms_hook(self, code, wparam, lparam):
        if code == 0 and wparam == WM_MOUSEMOVE and self.running:
            ms = ctypes.cast(lparam, ctypes.POINTER(self.w.MSLLHOOKSTRUCT)).contents
            if ms.dwExtraInfo != MAGIC:
                # курсор ещё не сдвинут: разница = движение мыши игрока
                dx = ms.pt.x - self.w.cursor_x()
                with self.lock:
                    self.phys_dx += dx
        return self.w.user32.CallNextHookEx(self.ms_hook, code, wparam, lparam)

    def _hotkey(self, vk):
        with self.lock:
            if vk == VK_F6:
                self.active = not self.active
                print("[F6]", "ВКЛ" if self.active else "выкл", f"({self.engine})")
            elif vk == VK_F7:
                self.clockwise = not self.clockwise
                print("[F7] вращение:", "вправо" if self.clockwise else "влево")
            elif vk == VK_F9:
                self.rps = max(0.25, round(self.rps - 0.25, 2))
                print(f"[F9] скорость: {self.rps} об/с")
            elif vk == VK_F10:
                self.rps = min(10.0, round(self.rps + 0.25, 2))
                print(f"[F10] скорость: {self.rps} об/с")
            elif vk == VK_F11:
                self.engine = "keys" if self.engine == "mouse" else "mouse"
                print("[F11] движок:", self.engine)
            elif vk == VK_F12 and not self.active:
                self.calibrate = True
            elif vk in (VK_PRIOR, VK_NEXT) and not self.active:
                step = max(1, round(self.px360 * 0.005))
                self.px360 += step if vk == VK_PRIOR else -step
                self.px360 = max(10, self.px360)
                print(f"px360 = {self.px360}   (F12 - проверить оборот)")
            elif vk == VK_F8:
                self.stop = True
                self.w.user32.PostQuitMessage(0)

    # -- генерация ввода
    def _sync(self, desired):
        """Под self.lock: привести self.game к desired."""
        events = [(k, False) for k in self.game - desired]
        events += [(k, True) for k in desired - self.game]
        if events:
            self.w.send_keys(events)
            self.game = set(desired)

    def _calibration_turn(self):
        print(f"тестовый оборот: {self.px360} px")
        sent, start = 0, time.perf_counter()
        while sent < self.px360 and not self.stop:
            target = min(self.px360, int(self.px360 * (time.perf_counter() - start)))
            self.w.send_mouse(target - sent)
            sent = target
            time.sleep(0.004)
        print("если не ровно 360: PgUp = больше, PgDn = меньше, F12 = ещё раз")

    def _worker(self):
        angle = 0.0          # keys: фаза круга
        turn = 0.0           # mouse: поворот камеры вправо от "вперёд", рад
        frac_px = 0.0
        dither = Dither()
        last = time.perf_counter()
        tick = self.args.tick / 1000.0
        window = self.args.window.lower()
        while not self.stop:
            now = time.perf_counter()
            dt = min(now - last, 0.1)
            last = now
            if self.calibrate:
                self.calibrate = False
                self._calibration_turn()
                last = time.perf_counter()
                continue
            focused = not window or window in self.w.foreground_title().lower()
            dx = 0
            with self.lock:
                run = self.active and focused
                if run and not self.running:
                    angle = turn = frac_px = 0.0
                    self.phys_dx = 0
                self.running = run
                if not run:
                    desired = frozenset(self.physical)
                elif self.engine == "mouse":
                    sign = 1.0 if self.clockwise else -1.0   # +dx = вправо
                    frac_px += sign * self.px360 * self.rps * dt
                    dx = int(frac_px)
                    frac_px -= dx
                    turn += math.tau * (dx + self.phys_dx) / self.px360
                    self.phys_dx = 0
                    turn %= math.tau
                    # упреждение: игра применит клавиши чуть позже, чем поворот
                    lead = sign * math.tau * self.rps * self.args.lead / 1000.0
                    desired = mouse_walk_keys(self.physical, turn + lead, dither)
                else:
                    sign = -1.0 if self.clockwise else 1.0
                    rate = 1.0
                    wx, wy = walk_vector(self.physical)
                    if wx or wy:
                        rate = dwell_rate(angle, walk_angle(wx, wy), self.args.dwell)
                    angle = (angle + sign * math.tau * self.rps * rate * dt) % math.tau
                    desired = keys_engine_keys(angle, self.physical, self.args.steps)
                self._sync(desired)
            self.w.send_mouse(dx)
            time.sleep(tick)
        with self.lock:
            self.running = False
            self._sync(frozenset(self.physical))

    def run(self):
        u = self.w.user32
        self.w.winmm.timeBeginPeriod(1)
        hmod = self.w.kernel32.GetModuleHandleW(None)
        self.kb_hook = u.SetWindowsHookExW(WH_KEYBOARD_LL, self._kb_proc, hmod, 0)
        self.ms_hook = u.SetWindowsHookExW(WH_MOUSE_LL, self._ms_proc, hmod, 0)
        if not self.kb_hook or not self.ms_hook:
            raise OSError(ctypes.get_last_error(), "SetWindowsHookExW failed")
        worker = threading.Thread(target=self._worker, daemon=True)
        worker.start()
        print("circle_strafe запущен. F6 вкл/выкл, F7 направление, F9/F10 скорость,")
        print("F11 движок, F12 + PgUp/PgDn калибровка, F8 выход.")
        print(f"движок {self.engine}, окно: {self.args.window or 'любое'}, "
              f"{self.rps} об/с, px360 {self.px360}")
        if self.engine == "mouse":
            print("mouse: включи Shift Lock (или 1-е лицо) в Роблоксе.")
        msg = self.w.wt.MSG()
        try:
            while u.GetMessageW(ctypes.byref(msg), None, 0, 0) > 0:
                u.TranslateMessage(ctypes.byref(msg))
                u.DispatchMessageW(ctypes.byref(msg))
        finally:
            self.stop = True
            worker.join(2.0)
            u.UnhookWindowsHookEx(self.kb_hook)
            u.UnhookWindowsHookEx(self.ms_hook)
            self.w.winmm.timeEndPeriod(1)
            print(f"выход (px360 = {self.px360})")


def main():
    p = argparse.ArgumentParser(description="спинбот + ходьба (Roblox, Windows)")
    p.add_argument("--engine", choices=("mouse", "keys"), default="mouse",
                   help="mouse = крутить камерой в Shift Lock (персонаж на месте, "
                        "ходьба полная); keys = W-A-S-D по кругу")
    p.add_argument("--rps", type=float, default=2.0, help="оборотов в секунду")
    p.add_argument("--px360", type=int, default=1200,
                   help="mouse: пикселей мыши на полный оборот камеры (F12 калибровка)")
    p.add_argument("--lead", type=float, default=12.0,
                   help="mouse: упреждение поворота, мс (если при ходьбе уводит вбок "
                        "по направлению вращения - увеличь, против - уменьши)")
    p.add_argument("--steps", type=int, choices=(4, 8), default=4,
                   help="keys: 4 = W,A,S,D; 8 = с диагоналями")
    p.add_argument("--dwell", type=float, default=0.8,
                   help="keys: 0..0.95, задержка на нужной клавише при ходьбе")
    p.add_argument("--clockwise", action="store_true", help="крутиться вправо")
    p.add_argument("--window", default="Roblox",
                   help='работать только если заголовок окна содержит это ("" = везде)')
    p.add_argument("--tick", type=float, default=4.0, help="период обновления, мс")
    args = p.parse_args()
    if sys.platform != "win32":
        sys.exit("скрипт работает только на Windows")
    CircleStrafe(args).run()


if __name__ == "__main__":
    main()
