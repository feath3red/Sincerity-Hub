# Sincerity Hub
**made by rayware** · Roblox UI library

## Запуск в Studio

Импортируй SincerityDemo.rbxmx в StarterPlayer → StarterPlayerScripts и нажми Play. Внутри LocalScript уже есть дочерний ModuleScript. Для самостоятельного подключения вместо модели создай ModuleScript Sincerity в ReplicatedStorage с содержимым Sincerity.luau и LocalScript в StarterPlayerScripts из Demo.client.luau. Выбери один способ запуска.

Test.loadstring.luau — отдельная самодостаточная копия демо для клиентской среды с доступным loadstring и Roblox API. В ней зафиксирован исходник этой версии, нет сетевой загрузки кода. Обычный LocalScript использует require. Серверный LoadStringEnabled для меню не нужен.

## Первое окно

```lua
local UI = require(game:GetService("ReplicatedStorage"):WaitForChild("Sincerity"))
local window = UI.new({Id="Garden", Theme="Noir"})
local page = window:Tab("Garden", "star")
page:Section("Flowers")
local card = page:Text("Collection", "Roses")
page:Choice("flower", "Flower", {"Roses","Daisies"}, "Roses", function(value)
    card:Set(value)
end)
page:Slider("font", "Text size", 12, 22, 13, function(value)
    card:Size(value)
end)
local visible = page:Toggle("visible", "Show card", true, function(value)
    card:Visible(value)
end)
page:Button("Reset visibility", function() visible:Set(true) end)
```

- Один активный экземпляр на игрока. Повторный запуск заменяет окно. Для очистки своих подключений передай OnClose в UI.new.
- window:Open(), :Toggle(), :Minimize(), :Close() с анимацией, :Destroy() сразу. :Home() возвращает профиль, page:Select() выбирает вкладку.
- window:SetTheme("Halo") — кремовая тема. "Noir" — угольная с золотом. Клавиша по умолчанию RightShift. Settings → Menu key, затем новая клавиша. Escape отменяет выбор. Верхняя плашка работает и на сенсорном экране.
- Toggle, Choice и целочисленный Slider возвращают контрол с :Get() и :Set(value, silent). Callback получает изменённое значение. Для смены Choice нажимай на текущее значение. У каждого контрола собственный стабильный id. Префикс hub. зарезервирован.
- Символы для Tab — home, user, eye, star, moon, swd, more, gear, aim. Старые имена profile, sword, settings, target тоже работают. Белые исходники в svg/, чёрные в svg/black/. Встроенные маски 32×32 окрашиваются под тему. Если EditableImage недоступен, используются символы шрифта. Логотип 137317238580464 должен быть доступен плейсу.

## Профили

Configs → Save / Load. Слоты 01–03 сохраняют тему, клавишу и значения контролов. По умолчанию они живут до полного закрытия. Для переноса между запусками выбери Export и скопируй выделенный текст. Вставь его в поле и нажми Import. Через API используются window:Export() и window:Import(json), возвращающий boolean.

Для постоянного хранения установи Profiles.server.luau как Script в ServerScriptService своего опубликованного плейса с доступом к DataStore. При запуске библиотека ищет SincerityProfiles в ReplicatedStorage. Cloud на карточке означает подключённый обработчик, Session — память текущего окна. Загрузка ручная. Сервер разделяет данные по UserId и Id окна, ограничивает обращения до одного за две секунды на игрока. При Try again подожди и повтори. До 12 пространств на игрока, 3 слота по 16 000 байт. Id — 1–24 латинских буквы, цифры, дефисы или подчёркивания. Используй эти данные только для настроек интерфейса.
