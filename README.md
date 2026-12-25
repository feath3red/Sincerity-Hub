# Sincerity Hub

**made by rayware** · Библиотека интерфейсов на Luau

[Первое меню](#start) · [Окно и вкладки](#window) · [Элементы](#widgets) · [Значения](#state) · [Диалоги](#dialogs) · [Конфиги](#configs) · [Ошибки](#help)

[Готовый пример](Test.loadstring.luau) · [Исходный код](Sincerity.luau) · [Пример LocalScript](Demo.client.luau) · [Модель](SincerityDemo.rbxmx)

<a id="start"></a>
## Первое меню за пять минут

Соберём редактор карточки. На вкладке **Editor** пользователь сможет менять подпись, скрывать карточку и возвращать исходный текст. Дальше добавим размер, цвет, список вариантов и клавишу предпросмотра.

**Как читать примеры.** Первый блок — целый скрипт. Блоки из разделов «Элементы», «Диалоги» и «Конфиги» можно дописать под ним в том же файле. Переменные `Window`, `Editor`, `Panel` и `Card` остаются доступны. Подключать библиотеку повторно не нужно.

```lua
local Sincerity = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/feath3red/Sincerity-Hub/refs/heads/main/Sincerity.luau")))()

local Window = Sincerity:CreateWindow({
    Title = "My Journal",
    Id = "Journal",
    Theme = "Halo",
    OnClose = function()
        print("Journal closed")
    end,
})

local Editor = Window:CreateTab("Editor", "star")
local Panel = Editor:CreateSection("Preview")
local Card = Panel:CreateParagraph({
    Title = "Today's note",
    Text = "Golden hour",
})

local Caption = Panel:CreateInput({
    Name = "Caption",
    Id = "caption",
    Default = "Golden hour",
    Placeholder = "Write a note",
    MaxLength = 100,
    Callback = function(text)
        Card:Set(text)
    end,
})

local Shown = Panel:CreateToggle({
    Name = "Show card",
    Id = "shown",
    Default = true,
    Callback = function(enabled)
        Card:Visible(enabled)
    end,
})

Panel:CreateButton({
    Name = "Reset preview",
    Callback = function()
        Caption:Set("Golden hour")
        Shown:Set(true)
    end,
})

Editor:Select()
```

**Проверка.** Введи `Morning` и нажми Enter или коснись места вне поля. Подпись станет `Morning`. Выключи **Show card** — карточка исчезнет. Нажми **Reset preview** — она появится с исходным текстом.

Первая строка использует `game:HttpGet` и `loadstring` и берёт текущую версию из `refs/heads/main`. В обычном Roblox LocalScript замени только первую строку на следующую, предварительно поместив [модуль](Sincerity.luau) с именем `Sincerity` в `ReplicatedStorage`.

```lua
local Sincerity = require(game:GetService("ReplicatedStorage"):WaitForChild("Sincerity"))
```

### Как связаны части скрипта

1. `Sincerity` — библиотека. `CreateWindow` возвращает окно. В нём уже есть Sincerity, Configs и Settings.
2. `Editor` — добавленная тобой вкладка. `Editor:Select()` открывает её вместо профиля. Убери эту строку, если хочешь начинать с Sincerity.
3. `Panel` — секция внутри вкладки. Элементы можно создавать и прямо на `Editor`.
4. `Card` — ссылка на карточку. Она объявлена до функций, которые её меняют.
5. `Callback` — функция, которую библиотека вызывает при действии пользователя. Например, `Caption` передаёт ей строку, а `Shown` — `true` или `false`.

В `Panel:CreateToggle({...})` двоеточие передаёт саму секцию методу. В фигурных скобках перечислены настройки. Имена полей чувствительны к регистру. Пиши `Callback`, а не `callback`. Если функция уже объявлена, передай `Callback = greet`. Запись `Callback = greet()` вызовет её сразу.

<a id="window"></a>
## Окно и вкладки

### CreateWindow

| Поле | По умолчанию | Назначение |
| --- | --- | --- |
| `Title` | `"Sincerity Hub"` | Заголовок в верхней панели. Заставка и вкладка Sincerity сохраняют название библиотеки. |
| `Id` | `"Default"` | Ключ пространства конфигов. От 1 до 24 латинских букв, цифр, `_` или `-`. Для разных проектов указывай разные Id. |
| `Theme` | `"Halo"` | `Halo` — кремовая тема, `Noir` — тёмная с золотым акцентом. |
| `BannerImage` | GitHub → Roblox | Строка вида `"rbxassetid://123456"` для собственной картинки. Подставь доступный ID. |
| `OnClose` | Нет | Функция без аргументов. Здесь отключай свои обработчики и останавливай свои задачи. |

Одновременно работает одно окно Sincerity на игрока. Повторный `CreateWindow` заменяет предыдущее. Чтобы добавить ещё одну страницу, вызывай `CreateTab` на существующем окне.

### CreateTab и CreateSection

```lua
local Notes = Window:CreateTab({
    Name = "Notes",
    Icon = "home",
    Order = 20,
})
local Tips = Notes:CreateSection({Name = "Shortcuts"})
Tips:CreateParagraph({Title = "Navigation", Text = "Use RightShift to toggle the menu."})
Notes:CreateButton({Name = "Back to editor", Callback = function()
    Editor:Select()
end})
```

Короткие формы — `Window:CreateTab("Notes", "home")` и `Notes:CreateSection("Shortcuts")`. Выбери одну форму. `Order` задаёт порядок по возрастанию. У профиля порядок 0, у Configs и Settings — 10000 и 10001. При пропуске `Order` используется число ранее созданных вкладок. Без `Icon` появится звезда.

| Имя | Значок | Имя | Значок |
| --- | --- | --- | --- |
| `home` | Дом | `gear` | Настройки |
| `user` | Профиль | `eye` | Глаз |
| `star` | Звезда | `moon` | Луна |
| `swd` | Меч | `aim` | Прицел |
| `more` | Три точки | `discord` | Discord |
| `telegram` | Telegram | `youtube` | YouTube |

Поддерживаются прежние имена `profile`, `sword`, `settings`, `target`. Исходники лежат в [svg](svg/) и [svg/black](svg/black/). Когда EditableImage недоступен, библиотека показывает символы шрифта.

### Управление окном

| Вызов | Что произойдёт |
| --- | --- |
| `Window:Open()` | Откроет окно после завершения заставки. |
| `Window:Minimize()` | Свернёт окно, оставив верхнюю плашку. |
| `Window:Toggle()` | Переключит видимость. |
| `Window:Home()` | Выберет профиль Sincerity. |
| `Editor:Select()` | Выберет вкладку Editor. |
| `Window:SetTheme("Noir")` | Сменит тему. Для возврата используй `"Halo"`. |
| `Window:Close()` | Закроет окно с анимацией без дополнительного вопроса. Крестик в интерфейсе сам запрашивает подтверждение. |
| `Window:Destroy()` | Сразу удалит интерфейс и освободит ресурсы библиотеки. |

Эти методы выполняют действие без возвращаемого значения. Перетаскивай окно за заголовок. Нажми **RightShift** или верхнюю плашку, чтобы свернуть и вернуть меню. В **Settings → Menu key** можно назначить другую клавишу. На узком экране вкладки прокручиваются горизонтально.

<a id="widgets"></a>
## Элементы

У каждого элемента со значением есть `Name` — подпись, `Id` — ключ, `Default` — начальное значение и необязательный `Callback`. Кнопка и карточка не хранят значение в профиле. У привязки клавиши два отдельных события.

### CreateParagraph · карточка

В первом примере `Card` хранит объект карточки. Заголовок задаётся через `Title` или `Name`, описание — через `Text` или `Content`. При передаче обеих форм приоритет у `Name` и `Text`.

```lua
Card:Set(Caption:Get())    -- меняет описание, заголовок остаётся прежним
Card:Visible(Shown:Get())  -- скрывает или показывает всю карточку
Card:Size(14)              -- размер текста описания
Card:Color("#916126")      -- собственный цвет вместо цвета темы
```

После `Color` текст сохраняет заданный цвет при переключении темы. Для текста, который должен автоматически менять цвет вместе с темой, пропусти `Color` и пример выбора цвета ниже.

### CreateInput · ввод текста

См. `Caption` в первом скрипте. `Default` и `Placeholder` по умолчанию пустые. Подсказка видна только при пустом поле. Значение принимается при потере фокуса. Если строка превышает лимит, возвращается предыдущее значение.

`MaxLength` ограничивает число **байтов**, максимум 256. Например, `"Привет"` занимает 12 байт в UTF-8. Если текст меняется в коде, используй `Caption:Set("Доброе утро")`.

### CreateToggle · переключатель

`Shown` из первого примера принимает только `true` или `false`. По умолчанию выключен. Для инверсии текущего значения вызови `Shown:Set(not Shown:Get())`.

### CreateSlider · целочисленный ползунок

```lua
local Style = Editor:CreateSection("Typography")
local FontSize = Style:CreateSlider({
    Name = "Font size",
    Id = "size",
    Min = 12,
    Max = 24,
    Default = 14,
    Callback = function(px)
        Card:Size(px)
    end,
})
Card:Size(FontSize:Get())

Style:CreateButton({
    Name = "Large text",
    Callback = function()
        FontSize:Set(22)
    end,
})
```

`Min` по умолчанию 0, `Max` — 100, `Default` — нижняя граница. Обе границы входят в диапазон. `Max` должен быть больше `Min`. Дробные значения не поддерживаются. Для десятых долей используй целые от 0 до 10 и дели значение на 10 внутри обработчика.

Кнопка **Large text** меняет значение того же ползунка. В профиль сохраняется один размер, и при восстановлении не возникает конфликта между двумя настройками.

### CreateColorPicker · выбор цвета

```lua
local Ink = Style:CreateColorPicker({
    Name = "Ink",
    Id = "ink",
    Default = "#916126",
    Callback = function(hex)
        Card:Color(hex)
    end,
})
Card:Color(Ink:Get())
```

Нажми на образец цвета, чтобы открыть ползунки R, G и B. Формат — строка `#RRGGBB` с шестью шестнадцатеричными цифрами. Значение по умолчанию — `"#FFCE60"`. Для Roblox-свойства типа Color3 преобразуй строку через `Color3.fromHex(hex:sub(2))`.

### CreateDropdown · список с одним выбранным пунктом

```lua
local Actions = Editor:CreateSection("Actions")
local Greeting = Actions:CreateDropdown({
    Name = "Greeting",
    Id = "greeting",
    Options = {"Hello", "Welcome", "Hi"},
    Default = "Welcome",
    Callback = function(choice)
        print("Selected", choice)
    end,
})
```

`Options` — непустой массив строк. Без `Default` выбирается первый пункт. `Greeting:Set("Hi")` выберет третий пункт по тексту. Числовой индекс здесь не подходит. Если удалить вариант, который сохранён в старом конфиге, проверка этого конфига может завершиться ошибкой.

### CreateButton · действие по нажатию

```lua
local function preview()
    Window:Notify({
        Title = Greeting:Get(),
        Content = Caption:Get(),
        Duration = 3,
    })
end

local PreviewButton = Actions:CreateButton({
    Name = "Preview",
    Callback = preview,
})
PreviewButton.Text = "Preview note"
```

Метод возвращает Roblox `TextButton`. Надпись меняется через `.Text`. При нажатии функция читает актуальные значения поля и списка. Для кнопки не нужны `Id` и `Default`.

### CreateKeybind · горячая клавиша

```lua
local Shortcut = Actions:CreateKeybind({
    Name = "Preview key",
    Id = "previewKey",
    Default = "F2",
    Callback = preview,
    OnChanged = function(keyName)
        print("New shortcut", keyName)
    end,
})
```

- `Callback` запускает действие по нажатию клавиши. В примере кнопка и клавиша используют одну функцию.
- `OnChanged` получает новое имя при переназначении. `Shortcut:Set("F3")` изменит привязку без запуска предпросмотра.
- `Default` — строковое имя из `Enum.KeyCode`, по умолчанию `"F2"`. `Escape` отменяет выбор. `Unknown` и `Escape` назначить нельзя.
- Клавиша меню имеет приоритет. Пока пользователь вводит текст, горячие клавиши не срабатывают. Если два действия имеют одну клавишу, могут сработать оба.

<a id="state"></a>
## Чтение и изменение значений

Для Toggle, Slider, Dropdown, Input, ColorPicker и Keybind методы создания возвращают объект управления. `Get()` читает значение, `Set(value)` меняет его, `Set(value, true)` меняет его без обработчика. `Set` ничего не возвращает.

```lua
local sizeControl = Window:GetControl("size")
if sizeControl then
    print("Before", sizeControl:Get())
    sizeControl:Set(18)        -- обновит ползунок и вызовет Callback при изменении
    sizeControl:Set(16, true)  -- обновит только ползунок
    Card:Size(sizeControl:Get())
end
```

**Когда срабатывает Callback.** Создание элемента с `Default` само по себе не запускает обработчик. Повторная установка того же значения тоже его не вызывает. Если хочешь сразу отобразить начальное состояние, прочитай его через `Get()`, как в примере с цветом. Обработчики запускаются через `task.spawn`. При загрузке профиля не рассчитывай на конкретный порядок вызовов.

**Как выбрать Id.** В одном окне ключи уникальны для всех вкладок. Если `Id` пропущен, библиотека строит его из пути, например `Editor/Preview/Caption`. Переименование секции меняет такой ключ. Для долгосрочных конфигов используй явный `Id` и сохраняй его при переводе интерфейса. Префикс `hub.` оставь библиотеке. `GetControl` возвращает `nil`, если ключ не найден.

<a id="dialogs"></a>
## Уведомления и подтверждения

`Window:Notify` принимает `Title`, `Content` или `Text` и `Duration` в секундах. Заголовок по умолчанию — Sincerity, длительность — 3 секунды. Новое уведомление заменяет предыдущее. В примере с кнопкой его вызывает `preview()`.

```lua
Actions:CreateButton({
    Name = "Reset text size",
    Callback = function()
        Window:Dialog({
            Title = "Reset text size?",
            Content = "Set the note back to 14 px?",
            ConfirmText = "Reset",
            Callback = function(confirmed)
                if not confirmed then return end
                FontSize:Set(14)
                Window:Notify({Title = "Done", Content = "Text size restored"})
            end,
        })
    end,
})
```

`Dialog` показывает окно и возвращает управление сразу. Код, зависящий от ответа, помещай в `Callback`. Подтверждение передаёт `true`, Cancel и Escape — `false`. Без `ConfirmText` кнопка называется Confirm. В один момент отображается один диалог.

<a id="configs"></a>
## Конфиги и автозагрузка

### Через меню

1. Открой **Editor**, измени подпись, размер и цвет. Перетащи окно за заголовок.
2. Перейди в **Configs** и нажми **Save** у слота **01**. Запись заменит прежнее содержимое этого слота.
3. Измени размер ещё раз и нажми **Load** у **01**. Вернутся значения на момент сохранения.
4. В **Autoload** выбери **01**. При следующем запуске с тем же `Id` окна после заставки появится **Saved Config Loaded!**, если профиль успешно применён.
5. Чтобы убрать автозагрузку, выбери **Off**. Содержимое слота останется доступным.

**Autoload не сохраняет правки автоматически.** Нажимай Save после изменений. Профиль хранит значения элементов, тему, клавишу меню и относительное положение окна. Кнопки, текст карточек, функции и произвольные локальные переменные в JSON не входят. В нашем редакторе текст восстанавливается из `caption` через обработчик поля ввода.

### Через код

Этот блок добавляет две кнопки. Запись происходит только по нажатию. Для примера используется слот 02.

```lua
local Profiles = Editor:CreateSection("Profiles")
Profiles:CreateButton({
    Name = "Save to 02 and enable autoload",
    Callback = function()
        local saved = Window:SaveConfig(2)
        local enabled = saved and Window:SetAutoload(2)
        local result = "Save failed"
        if saved then
            result = enabled and "Saved, autoload on" or "Saved, autoload unchanged"
        end
        Window:Notify({Title = "Slot 02", Content = result})
    end,
})

Profiles:CreateButton({
    Name = "Load 02",
    Callback = function()
        local loaded = Window:LoadConfig(2)
        Window:Notify({
            Title = "Slot 02",
            Content = loaded and "Loaded" or "Check slot and storage",
        })
    end,
})
```

| Вызов | Результат |
| --- | --- |
| `Window:SaveConfig(1)` | `true` при успешной записи в текущее хранилище, иначе `false`. |
| `Window:LoadConfig(1)` | `true` после применения. Для пустого или недоступного слота — `false`. |
| `Window:SetAutoload(1)` | Сохраняет выбор и возвращает признак успеха. Не создаёт профиль в пустом слоте. |
| `Window:SetAutoload(0)` | Отключает автозагрузку. |
| `Window:GetAutoload()` | Число от 0 до 3. До завершения стартового чтения может вернуть 0. |
| `Window:Export()` | Строка JSON с текущим состоянием. |
| `Window:Import(json)` | Проверяет строку и возвращает `true` при успешном применении. Не записывает слот. |

Номера слотов — числа `1`, `2`, `3`. Ноль допустим только для отключения автозагрузки. Неверный номер вызывает ошибку. Пока одна операция с хранилищем выполняется, следующая может вернуть `false`. Не вызывай сохранение при каждом движении ползунка.

### Перенос между сессиями

В Configs нажми **Export**, скопируй выделенный JSON. В другом запуске вставь его в поле **Transfer** и нажми **Import**. Если результат устраивает, запиши его через Save. Имена ключей и типы значений должны совпадать.

Пример кнопки отмены временной правки. Снимок живёт в переменной до закрытия окна.

```lua
local backup
Profiles:CreateButton({
    Name = "Take snapshot",
    Callback = function()
        backup = Window:Export()
    end,
})
Profiles:CreateButton({
    Name = "Restore snapshot",
    Callback = function()
        if not backup or not Window:Import(backup) then
            Window:Notify({Content = "Take a valid snapshot first"})
        end
    end,
})
```

### Где лежат настройки

- Local — JSON в файловом хранилище клиента, когда доступны readfile и writefile. На слот оставляются две версии. Saved появляется после чтения записанных данных обратно. Удаление файлов или смена хранилища клиента может сделать конфиги недоступными.
- Cloud — при отсутствии локального файлового API можно установить актуальный Profiles.server.luau в ServerScriptService своего плейса с доступом к DataStore. Старые серверные слоты читаются, для Autoload нужна новая версия обработчика. Максимум 4 запроса подряд, затем 1 за 2 секунды.
- Session only — данные остаются в PlayerGui после закрытия окна до выхода из текущей сессии. Для переноса сохрани текст из Export.

Профили разделены по UserId игрока и Id окна. Лимит слота — 16 000 байт. При облачном хранении используй ключи элементов длиной до 80 байт. Старые конфиги могут содержать ключи ещё не созданных элементов. Если позже добавить элемент с таким же Id и совместимым значением, библиотека применит его при создании.

## Совместимость с коротким синтаксисом

`Sincerity.new(options)` вызывает тот же конструктор, что и `Sincerity:CreateWindow(options)`. В старом варианте используется точка. Для существующего окна доступны такие вызовы.

```lua
local Extras = Window:Tab("Extras", "more", 30)
Extras:Section("Quick settings")
local Info = Extras:Text("Status", "Ready")
local Flag = Extras:Toggle("extraFlag", "Visible", true, function(v) Info:Visible(v) end)
Extras:Slider("extraSize", "Size", 12, 22, 14, function(v) Info:Size(v) end)
Extras:Choice("extraMode", "Mode", {"Ready", "Busy"}, "Ready", function(v) Info:Set(v) end)
Extras:Button("Switch visibility", function() Flag:Set(not Flag:Get()) end)
```

`Section` возвращает заголовок TextLabel, а `CreateSection` — контейнер для дочерних элементов. `Choice` по нажатию переключает варианты по кругу. `CreateDropdown` раскрывает список.

<a id="help"></a>
## Частые ошибки

| Симптом | Что проверить |
| --- | --- |
| `Unique control id required` | Найди повторяющийся или пустой Id. Два разных раздела тоже не могут использовать один явный ключ. |
| `Invalid initial value` | Сравни Default с типом элемента, диапазоном ползунка и значениями Options. Цвет начинается с `#`. |
| `Invalid value for …` | Проверь значение в Set. Для переключателя передавай `true`, а не строку `"true"`. |
| `Invalid Id` | Для окна задай короткий ключ без пробелов, например `MyJournal_2`. Отображаемое название с пробелами вынеси в Title. |
| `attempt to index nil` | Проверь, где объявлена переменная. Для GetControl нужен Id существующего элемента со значением. |
| После запуска виден профиль | Поставь `Editor:Select()` после создания вкладки. |
| При создании карточка не меняется | Явно примени `Default` через `Get()`. Обработчик срабатывает на изменение. |
| Клавиша не реагирует | Убери фокус с поля ввода, закрой диалог и проверь конфликт с Menu key. |
| Профиль не загрузился | Проверь режим хранения, Id окна, номер слота и совместимость данных. Попробуй Load вручную. |
| Баннер не отображается | Проверь доступ к `assets/banner.b64`, EditableImage и резервному изображению `110177626924702` и статус модерации в Roblox. Можно указать BannerImage в CreateWindow. Логотип использует ID `137317238580464`. |

## Локальный пример
Импортируй SincerityDemo.rbxmx в StarterPlayer → StarterPlayerScripts и нажми Play. Внутри LocalScript уже есть дочерний ModuleScript. Для самостоятельного подключения вместо модели создай ModuleScript Sincerity в ReplicatedStorage с содержимым Sincerity.luau и LocalScript в StarterPlayerScripts из Demo.client.luau. Выбери один способ запуска.

## Sincerity

Под баннером расположены кнопки [Discord](https://discord.gg/zCgffKbYah), [Telegram](https://t.me/SincerityUI) и [YouTube](https://www.youtube.com/@sincerityHub). Нажатие копирует ссылку или открывает поле для ручного копирования. Иконки взяты из [Simple Icons](https://github.com/simple-icons/simple-icons).

Сначала Sincerity загружает [баннер с GitHub](assets/banner.b64). При ошибке загрузки, распаковки или создания изображения либо через 8 секунд ожидания библиотека переключается на `rbxassetid://110177626924702`. Запоздавший ответ GitHub не заменяет резервную картинку. Пока изображение не готово, видна надпись Sincerity. Если в `CreateWindow` задан `BannerImage`, загружается только указанное изображение.
