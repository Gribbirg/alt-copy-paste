# Alt Copy Paste

Скрипт [AltCopyPaste.ahk](AltCopyPaste.ahk) для AutoHotkey v2 под Windows. Сочетания работают с левым Alt на физических клавишах в русской и английской раскладках.

| Клавиши с левым Alt | Действие |
| --- | --- |
| Пробел | Переключить язык через Win + Пробел |
| C, X, V | Копировать, вырезать, вставить |
| A | Выделить всё |
| Z | Отменить |
| Shift + Z или Y | Повторить |
| F, S | Найти, сохранить |

Левый Alt + Пробел занимает сочетание системного меню окна. Ctrl + Пробел остаётся свободным для приложений.

## Обновление на этом ПК

Автозагрузка использует ярлык `Alt Copy Paste.lnk` и рабочую копию в `%LOCALAPPDATA%\AltCopyPaste`. Изменения в репозитории вступят в силу после копирования файла и перезапуска. В PowerShell из корня проекта выполните следующие команды.

```powershell
$dir = Join-Path $env:LOCALAPPDATA 'AltCopyPaste'
$exe = Join-Path $dir 'AutoHotkey64.exe'
$target = Join-Path $dir 'AltCopyPaste.ahk'
$source = (Resolve-Path .\AltCopyPaste.ahk).Path
$check = Start-Process $exe -ArgumentList "/validate `"$source`"" -Wait -PassThru
if ($check.ExitCode -ne 0) { throw 'Ошибка проверки AutoHotkey' }
Copy-Item -LiteralPath $target -Destination "$target.$(Get-Date -Format yyyyMMdd-HHmmss).bak" -ErrorAction Stop
Copy-Item -LiteralPath $source -Destination $target -ErrorAction Stop
Start-Process $exe -ArgumentList "`"$target`"" -WorkingDirectory $dir -WindowStyle Hidden
```

В пустом текстовом поле нажмите левый Alt + Пробел дважды. Язык должен смениться и вернуться к исходному без ввода пробелов. Для отката восстановите рабочий файл из резервной копии и снова запустите последнюю команду.

## Поиск по коду

`kb code search alt-copy-paste "<!Space"` находит обработчик смены языка. Файл `.ignore` ограничивает текстовый индекс скриптами AutoHotkey в корне проекта.

## Лицензия

[MIT](LICENSE)
