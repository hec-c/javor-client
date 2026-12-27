# javor-client

Клиентская кодовая база проекта **Javor** для **BloxStrike** (Roblox), написанная на Luau. Репозиторий содержит загрузчик с UI-оболочкой, основной клиентский скрипт, рабочие заметки по проекту и лицензию CC0 1.0 Universal.

## Структура репозитория

| Файл | Назначение |
| --- | --- |
| `launcher.luau` | Точка входа и загрузчик (`secure-v4.17-shared-cascade-production`, ~1 278 строк). Подтягивает UI-библиотеку Cascade, рисует стартовое окно/док, управляет жизненным циклом загрузки и отчётами об ошибках. |
| `bloxstrike.luau` | Основной клиентский скрипт (`__javor_bloxstrike_runtime_v115`, ~20 573 строк). Реализует всю игровую логику, модули интерфейса на базе Cascade UI, систему биндов, конфигов и окно отправки баг-репортов. |
| `AGENTS.md` | Рабочие заметки и контекст проекта (переименован из `CLAUDE.md`): правила работы, пути, технические ловушки, инструменты разбора и состояние задач. |
| `LICENSE` | Лицензия **CC0 1.0 Universal** (Public Domain Dedication). |

## Как устроена архитектура

### 1. Разделение на загрузчик и основной скрипт

Проект разделён на `launcher.luau` и `bloxstrike.luau` по нескольким причинам:

- **Единый экземпляр UI-библиотеки (Cascade v1.4.0).** Загрузчик скачивает `dist.luau` один раз и передаёт его в основной скрипт через мост `__JAVOR_LOADER_BRIDGE` (`UiLibrary`), чтобы не грузить библиотеку повторно и не дублировать тему оформления.
- **Плавный старт и удержание UI.** Пока загрузчик не готов показать основной интерфейс, он держит флаг `Released ~= true` в `__JAVOR_LOADER_BRIDGE` (либо `__JAVOR_MAIN_UI_HOLD` в окружении), а `bloxstrike.luau` проверяет `__javorUiHeld()` и ждёт сигнала на отображение.
- **Изоляция платформенных особенностей.** На iOS часть экзекуторов ограничивает `UserInputService:GetPlatform()`, поэтому `launcher.luau` дополнительно определяет сенсорные устройства по комбинации `TouchEnabled == true` и `KeyboardEnabled ~= true`, используя упрощённый путь инициализации (`createSimpleBootstrap`).
- **Сборка и подписи.** В начале `bloxstrike.luau` предусмотрены плейсхолдеры для сборочного конвейера (Clyde):
  - `__JAVOR_CLYDE_USER_STAMP__` — идентификатор пользователя/выпуска;
  - `__JAVOR_CLYDE_BUILD_STAMP__` — идентификатор сборки;
  - `__JAVOR_CLYDE_SIGNATURE_STAMP__` — подпись сборки;
  - `__JAVOR_PROFILE_PATH__` — путь к профилю.

### 2. Загрузчик (`launcher.luau`)

Основные константы и обязанности:

- **Версия загрузчика:** `secure-v4.17-shared-cascade-production`
- **UI-библиотека:** `Cascade v1.4.0` (`https://github.com/cascadeui/Cascade/releases/download/v1.4.0/dist.luau`)
- **API:** `https://rscg.sannaluppa.com/api/v1`
- **Глобальная блокировка повторного запуска:** `__javor_secure_loader_v2`
- **Локальные файлы в директории `Javor/`:**
  - `Javor/telemetry_identity.json` — идентификатор клиента;
  - `Javor/loader_preferences.json` — сохранённые настройки и тема загрузчика;
  - `Javor/pending_loader_report.json` — отложенный отчёт об ошибке (досылается при следующем запуске через `flushPendingReport`);
  - `Javor/dock_position.json` — сохранённая позиция управляющего дока (`createControlDock`).
- **Используемые сервисы Roblox:** `HttpService`, `Players`, `RbxAnalyticsService`, `TweenService`, `UserInputService`.

### 3. Мост `__JAVOR_LOADER_BRIDGE`

Загрузчик и основной скрипт обмениваются состоянием через таблицу `__JAVOR_LOADER_BRIDGE` (сначала ищется в `getfenv(1)`, затем в `getgenv()` / `_G`):

- `UiLibrary` — ссылка на загруженную библиотеку Cascade;
- `Appearance` — параметры оформления / тема;
- `Released` — булев флаг, разрешающий показ основного UI;
- `Revision` — ревизия состояния моста.

### 4. Основной скрипт (`bloxstrike.luau`)

При запуске скрипт очищает остатки предыдущих версий рантайма (`__javor_bloxstrike_runtime_v86` … и т.д.) и регистрируется под ключом `__javor_bloxstrike_runtime_v115`.

Интерфейс строится в `Cascade` (`Window:Section({Title="JAVOR"})`) с 8 категориями в боковой панели:

| Категория | Модули (`ids`) | Назначение |
| --- | --- | --- |
| `combat` | `aimbot`, `trigger`, `weapon` | Логика прицеливания, триггера и оружия |
| `rage` | `rage` | Агрессивные режимы и настройки |
| `visuals` | `esp`, `radar`, `entities` | Отображение игроков, радар и сущности |
| `world` | `nades`, `effects`, `studio` | Гранаты, визуальные эффекты и настройки окружения |
| `movement` | `movement` | Модули передвижения |
| `camera` | `camera` | Управление камерой |
| `skins` | `skins` | Скины и панель предпросмотра (`skinPreviewPanel`) |
| `settings` | `config` | Конфиги (`buildConfigTools`), системные и пользовательские бинды (`buildSystemBindTools`), лог и выгрузка сессии (`unload`) |

Отдельно реализовано окно отправки баг-репортов (`ReportWindow`, вкладка `Bug report`).

Используемые сервисы Roblox: `CollectionService`, `ContentProvider`, `CoreGui`, `Debris`, `GuiService`, `HttpService`, `Lighting`, `LocalizationService`, `MarketplaceService`, `Players`, `RbxAnalyticsService`, `ReplicatedStorage`, `RunService`, `SoundService`, `Stats`, `TweenService`, `UserInputService`.

## Почему документация и заметки в `AGENTS.md`

Файл `CLAUDE.md` переименован в `AGENTS.md` как единое стандартное имя файла инструкций и контекста для ИИ-агентов (используется разными инструментами без привязки к одному клиенту).

## Лицензия

Проект распространяется под лицензией **CC0 1.0 Universal** — см. файл [`LICENSE`](LICENSE).
