@echo off
setlocal enabledelayedexpansion

:: Настройка путей
set "script_dir=%~dp0"
set "source_dir=%script_dir%source\"
set "computer_list=%script_dir%buffer.txt"
set "log_success=%script_dir%success.log"
set "log_error=%script_dir%error.log"

:: Шаблон пути назначения
set "target_path=\C$\Program Files\1cv8\"

:: Заголовок логов
echo %date% %time% - Start logging > "%log_success%"
echo %date% %time% - Start logging > "%log_error%"

:: Проверка наличия файла с компьютерами
if not exist "%computer_list%" (
    echo Файл %computer_list% не найден!
    pause
    exit /b 1
)

:: Главный цикл обработки
for /F "usebackq tokens=*" %%A in ("%computer_list%") do (
    set "computer=%%A"
    set "full_target=\\%%A%target_path%"
    
    echo Пытаюсь скопировать на: %%A
    echo Источник: "%source_dir%"
    echo Назначение: "!full_target!"
    
    xcopy "%source_dir%" "!full_target!" /E /H /C /I /Q /Y >nul 2>&1
    
    if errorlevel 1 (
        echo [ОШИБКА] Не удалось скопировать на %%A
        echo %%A >> "%log_error%"
    ) else (
        echo [УСПЕХ] Успешно скопировано на %%A
        echo %%A >> "%log_success%"
    )
    echo ---------------------------
)

:: Финализация
echo Логирование завершено:
echo Успешные копирования: "%log_success%"
echo Ошибки копирования:    "%log_error%"
pause
