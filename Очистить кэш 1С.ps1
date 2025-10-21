function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}

[string]$pc = Get-ADComputer -Filter * | Out-GridView –PassThru | Select -ExpandProperty Name
$people = Get-WmiObject Win32_LoggedOnUser -ComputerName $pc | Select Antecedent -Unique | Out-GridView –PassThru

$user = $people -split 'Name="'
$user = $user[1] -split '"'
$user = $user[0]

$path1 = "\\"+$pc+"\c$\Users\"+$user+"\AppData\local\1C\1Cv8"
$path2 = "\\"+$pc+"\c$\Users\"+$user+"\AppData\Roaming\1C\1Cv8"
Get-ChildItem -Path $path1 | Remove-Item -Recurse -Confirm:$false -Force
Get-ChildItem -Path $path2 | Remove-Item -Recurse -Confirm:$false -Force
message("Компьтер: "+$pc+"`nПользователь: "+$user+"`n`nУдален кэш из директории: "+$path1 + " и " + $path2);