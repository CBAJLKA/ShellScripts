$REMOTEPC = Read-Host -Prompt "Введите имя компьютера"
$REMOTEPRINTER = Read-Host -Prompt "Введите имя драйвера"
Remove-PrinterDriver -ComputerName $REMOTEPC -Name $REMOTEPRINTER