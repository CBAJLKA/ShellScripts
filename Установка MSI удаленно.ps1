Write-Host "Введите имя компьютера"
$PC = read-host
#Write-Host "Загружается список установленных приложений, после - нажмите отмена"
#Get-WmiObject Win32_Product -ComputerName $PC | Out-GridView -PassThru
$FileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{
    Multiselect = $true # Multiple files can be chosen
	Filter = 'MSI (*.msi, *.msix)|*.msi;*.msix' # Specified file types
}
Write-Host "Выберите файл MSI для установки приложения"
[void]$FileBrowser.ShowDialog()
$FILENAME = $FileBrowser.SafeFileName
$FILEPATHLOCAL = $FileBrowser.FileNames
$FILEPATHREMOTE = "\\"+$PC+"\c$"

if (($pc -ne "") -and ($FILENAME -ne "") -and ($FILEPATHREMOTE -ne "")){
    xcopy $FILEPATHLOCAL $FILEPATHREMOTE /s /e /y
    psexec \\$PC c:\Windows\system32\msiexec.exe /i $FILEPATHREMOTE\$FILENAME /qn /quiet /norestart
    Del /S /Q $FILEPATHREMOTE\$FILENAME
    Remove-Item $FILEPATHREMOTE\$FILENAME -Force

    Write-Host "Установка завершена"
}else{
    Write-Host "Установка отменена"
}
