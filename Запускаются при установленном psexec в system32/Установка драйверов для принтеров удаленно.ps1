#Ввод скриптов
function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}
#Выбор расположения драйвера
#-----------------------------------------------------------------------------
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{
    Multiselect = $false # Multiple files can be chosen
	Filter = 'inf (*.inf)|*.inf' # Specified file types
}
Write-Host "Выберите файл INF для установки Драйвера"
[void]$FileBrowser.ShowDialog()

#Ввод переменных
#-----------------------------------------------------------------------------
$FILENAME = $FileBrowser.SafeFileName
$buf = $FileBrowser.FileNames -split $FILENAME
$FILEPATHLOCAL = $buf[0]
$buf = $FILEPATHLOCAL -split "\\"
$DRIVERPATHNAME = $buf[$buf.length-2]

#$FILENAME
#$FILEPATHLOCAL
$REMOTEPC = Read-Host -Prompt "Введите имя компьютера"
$SEL= Select-String -Path $FileBrowser.FileName -pattern "PRINTER1" -SimpleMatch
$buf = ($SEL[$SEL.Length-1] -split '"')[1]
$DRIVERNAME = $buf

$REMOTEPATH = "\\"+$REMOTEPC+"\c$\"+$DRIVERPATHNAME
#Вывод списка драйверов на удаленной машине
#-----------------------------------------------------------------------------
########Get-PrinterDriver -ComputerName $REMOTEPC
#Перенос файлов на удаленную машину
if ((Test-Path -Path $REMOTEPATH) -eq $false){
    #New-Item -Path $REMOTEPATH -ItemType Directory
    Copy-Item -Path $FILEPATHLOCAL -Destination $REMOTEPATH -Recurse
    Write-Host "Скопирован драйвер в "$REMOTEPATH
 }
#-----------------------------------------------------------------------------
if ((Test-Path -Path $REMOTEPATH) -eq $true){
    #Установка драйвера с последующей очисткой файлов
    psexec \\$REMOTEPC pnputil.exe -i -a $FILEPATHLOCAL\$FILENAME
    Add-PrinterDriver -ComputerName $REMOTEPC -Name $DRIVERNAME
    Remove-item $REMOTEPATH -Force -Recurse
    Write-Host "Очищен драйвер из "$REMOTEPATH
    message("Драйвер $FILENAME успешно установлен")
}