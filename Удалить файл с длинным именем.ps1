$base = "\\?\UNC\PC-NAME\c$\Users\ivanov\Desktop"
$files = Get-ChildItem -LiteralPath $base -Force
for ($i = 0; $i -lt $files.Count; $i++) {
    Write-Host "$i`t$($files[$i].Name)"
}

$idx = Read-Host "Введите номер файла для удаления"
if ($idx -lt 0 -or $idx -ge $files.Count) { throw "Неверный индекс" }
$name = $files[$idx].Name
$extPath = Join-Path $base $name

Write-Host "Будет удалён файл:`n$extPath"
$yn = Read-Host "Удалить? (Y/N)"
if ($yn -notmatch '^[Yy]$') { Write-Host "Отмена"; return }

[System.IO.File]::Delete($extPath)
Write-Host "✓ Файл удалён"