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

Перетащи окно за заголовок мышью или пальцем. Максимальный размер — 768×480. В Configs нажми Save у слота 01–03 и выбери его номер в Autoload. При следующем запуске загрузятся сохранённые значения, тема, клавиша меню и положение окна. Выбери Off, чтобы отключить автозагрузку. После правок нажми Save снова. Load применяет слот вручную. Для переноса используй Export / Import.

- Local — JSON в файловом хранилище клиента, когда доступны readfile и writefile. На слот оставляются две версии. Saved появляется после чтения записанных данных обратно. Удаление файлов или смена хранилища клиента может сделать конфиги недоступными.
- Cloud — при отсутствии локального файлового API можно установить актуальный Profiles.server.luau в ServerScriptService своего плейса с доступом к DataStore. Старые серверные слоты читаются, для Autoload нужна новая версия обработчика. Максимум 4 запроса подряд, затем 1 за 2 секунды.
- Session only — данные остаются в PlayerGui после закрытия окна до выхода из текущей сессии. Для переноса сохрани текст из Export.

Настройки разделены по UserId и Id окна. Id — 1–24 латинских буквы, цифры, дефисы или подчёркивания. Слот до 16 000 байт. Методы окна SaveConfig(i), LoadConfig(i), SetAutoload(i) возвращают признак успеха. GetAutoload() возвращает номер или 0. Export() выдаёт JSON, Import(json) проверяет и применяет его.

## Локальный пример
Импортируй SincerityDemo.rbxmx в StarterPlayer → StarterPlayerScripts и нажми Play. Внутри LocalScript уже есть дочерний ModuleScript. Для самостоятельного подключения вместо модели создай ModuleScript Sincerity в ReplicatedStorage с содержимым Sincerity.luau и LocalScript в StarterPlayerScripts из Demo.client.luau. Выбери один способ запуска.

## Sincerity

Под баннером расположены кнопки [Discord](https://discord.gg/SxSearpFX), [Telegram](https://t.me/SincerityUI) и [YouTube](https://www.youtube.com/@sincerityHub). Нажатие копирует ссылку или открывает поле для ручного копирования. Иконки взяты из [Simple Icons](https://github.com/simple-icons/simple-icons).

Исходник баннера — assets/banner.webp. Для отрисовки библиотека загружает assets/banner.b64 (512×288 RGBA, Zstd, Base64). В демо-модели копия встроена в BannerData. При отсутствии EditableImage или HTTP можно передать BannerImage с доступным rbxassetid:// в CreateWindow.
