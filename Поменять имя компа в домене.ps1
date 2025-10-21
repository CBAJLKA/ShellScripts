function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}
Write-Host "Введите имя компьютера"
$PCNAME = read-host
Write-Host "Введите НОВОЕ имя компьютера, на которое вы бы хотели поменять текущее"
$NEWPCNAME = read-host
$DOMAIN = $env:UserDomain
$USER = $env:UserName

Rename-Computer -ComputerName $PCNAME -NewName $NEWPCNAME -DomainCredential $DOMAIN\$USER -Force
Read-Host -Prompt "Press Enter to exit"