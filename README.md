# Sincerity Hub
**made by rayware** · Luau UI library

## Быстрый старт

Полный пример в [Test.loadstring.luau](Test.loadstring.luau). Первая строка подключает библиотеку из `refs/heads/main`, остальные создают окно и элементы. Нужна поддержка HttpGet и loadstring.

```lua
local Sincerity = assert(loadstring(game:HttpGet("https://raw.githubusercontent.com/feath3red/Sincerity-Hub/refs/heads/main/Sincerity.luau")))()
local Window = Sincerity:CreateWindow({Title="Garden", Id="Garden", Theme="Noir"})
local Tab = Window:CreateTab("Home", "home")
local Section = Tab:CreateSection("Display")
local Card = Section:CreateParagraph({Title="Flowers", Text="Roses"})
Section:CreateToggle({
    Name="Show flowers", Id="flowers", Default=true,
    Callback=function(visible) Card:Visible(visible) end
})
```

## API

Окно принимает Title, Id, Theme (Halo или Noir) и OnClose. Вкладку можно создать и через `Window:CreateTab({Name="Home", Icon="home", Order=1})`. Все элементы доступны на вкладке и в секции. Порядок секций сохраняется, даже когда ты добавляешь элементы в них по очереди.

| Метод | Поля таблицы | Результат |
| --- | --- | --- |
| CreateParagraph | Title, Text | Карточка с методами Set, Visible, Color, Size |
| CreateButton | Name, Callback | TextButton |
| CreateToggle | Name, Default | boolean |
| CreateSlider | Name, Min, Max, Default | Целое число |
| CreateDropdown | Name, Options, Default | Строка из массива Options |
| CreateInput | Name, Default, Placeholder, MaxLength | Текст после потери фокуса, до 256 байт |
| CreateColorPicker | Name, Default | Строка #RRGGBB, три ползунка RGB |
| CreateKeybind | Name, Default, Callback, OnChanged | Имя клавиши, например F2 |

Элементы со значением возвращают объект с методами `:Get()`, `:Set(value)` и `:Set(value, true)` для тихого изменения. Callback получает новое значение. У Keybind для этого служит OnChanged, а Callback вызывается по нажатию. При совпадении кнопок приоритет у клавиши меню. Escape отменяет назначение. Укажи уникальный Id для `Window:GetControl("flowers")` и стабильного сохранения. Иначе используется путь вкладки, секции и названия. Префикс hub. зарезервирован.

```lua
Window:Notify({Title="Garden", Content="Saved", Duration=3})
Window:Dialog({Title="Reset?", Content="Restore the card?", Callback=function(ok)
    if ok then Window:GetControl("flowers"):Set(true) end
end})
```

Новое уведомление заменяет предыдущее. `Window:Home()` открывает профиль, `Tab:Select()` — нужную вкладку. Методы окна — Open, Toggle, Minimize, Close, Destroy, SetTheme. RightShift и верхняя плашка переключают меню. Старые вызовы new, Tab, Toggle, Slider, Text, Choice и Button работают.

- Символы для Tab — home, user, eye, star, moon, swd, more, gear, aim. Старые имена profile, sword, settings, target тоже работают. Белые исходники в svg/, чёрные в svg/black/. Встроенные маски 32×32 окрашиваются под тему. Если EditableImage недоступен, используются символы шрифта. Логотип 137317238580464 должен быть доступен плейсу.

## Профили

Configs → Save / Load. Слоты 01–03 сохраняют тему, клавишу и значения контролов. По умолчанию они живут до полного закрытия. Для переноса между запусками выбери Export и скопируй выделенный текст. Вставь его в поле и нажми Import. Через API используются window:Export() и window:Import(json), возвращающий boolean.

Для постоянного хранения установи Profiles.server.luau как Script в ServerScriptService своего опубликованного плейса с доступом к DataStore. При запуске библиотека ищет SincerityProfiles в ReplicatedStorage. Cloud на карточке означает подключённый обработчик, Session — память текущего окна. Загрузка ручная. Сервер разделяет данные по UserId и Id окна, ограничивает обращения до одного за две секунды на игрока. При Try again подожди и повтори. До 12 пространств на игрока, 3 слота по 16 000 байт. Id — 1–24 латинских буквы, цифры, дефисы или подчёркивания. Используй эти данные только для настроек интерфейса.


## Локальный пример
Импортируй SincerityDemo.rbxmx в StarterPlayer → StarterPlayerScripts и нажми Play. Внутри LocalScript уже есть дочерний ModuleScript. Для самостоятельного подключения вместо модели создай ModuleScript Sincerity в ReplicatedStorage с содержимым Sincerity.luau и LocalScript в StarterPlayerScripts из Demo.client.luau. Выбери один способ запуска.
