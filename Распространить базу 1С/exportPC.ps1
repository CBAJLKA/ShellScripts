<#
.SYNOPSIS
Экспорт списка компьютеров из AD для использования с скриптом установки 1C

.DESCRIPTION
Генерирует текстовый файл с именами компьютеров в формате, совместимом с buffer.txt
#>

param(
    [string]$OrganizationalUnit = "OU=����������� �������,OU=������� �������,DC=refservice,DC=org,DC=mps",
    [string]$NameFilter = "*",
    [string]$OutputPath = ".\buffer.txt"
)

begin {
    # Проверка модуля ActiveDirectory
    if (-not (Get-Module -Name ActiveDirectory)) {
        try {
            Import-Module ActiveDirectory -ErrorAction Stop
        }
        catch {
            Write-Error "Модуль ActiveDirectory не установлен!"
            exit 1
        }
    }

    # Создание директории для файла при необходимости
    $outputDir = Split-Path $OutputPath -Parent
    if (-not (Test-Path $outputDir)) {
        New-Item -ItemType Directory -Path $outputDir | Out-Null
    }
}

process {
    try {
        # Получаем список компьютеров
        $computers = Get-ADComputer -Filter { 
            Name -like $NameFilter -and 
            Enabled -eq $true
        } -SearchBase $OrganizationalUnit | 
        Select-Object -ExpandProperty Name

        # Проверка результатов
        if (-not $computers) {
            Write-Host "Компьютеры не найдены!" -ForegroundColor Yellow
            exit 2
        }

        # Сохраняем в файл
        $computers | Out-File $OutputPath -Encoding UTF8
        Write-Host "Успешно экспортировано $($computers.Count) компьютеров в $OutputPath" -ForegroundColor Green
    }
    catch {
        Write-Error "Ошибка: $_"
        exit 3
    }
}

end {
    # Выводим пример использования
    Write-Host "`nПример использования скрипта установки:"
    Write-Host ".\install_1c.cmd" -ForegroundColor Cyan
}
