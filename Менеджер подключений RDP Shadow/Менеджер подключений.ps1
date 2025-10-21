#Прикрутить https://social.technet.microsoft.com/Forums/ru-RU/54d7d896-9a36-4a40-bc98-ff512061b8ca/datagridview-powershell?forum=scrlangru
#Add required assembly
function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}
function OnOff([string]$pc){
    $ON = Test-Connection -CN $pc -Count 1 -BufferSize 16 -Quiet
    if ($ON -match ‘True’) {return 1}else{return 0}
}
function search([string]$srch,$param1 = $table){
    $list = $param1 | Where-Object { $_ -like "*$srch*" }
    if ($list -isnot [array]){$list = ,$list}
    $DataGrid.ItemsSource = $list
}
function RDPShadow([string]$venchile){
    $session = $(qwinsta.exe /server:$venchile) -replace "^[\s>]" , "" -replace "\s+" , "," | ConvertFrom-Csv |  Out-GridView -Title "Session" –PassThru | Select -ExpandProperty ID
    if ($session){
        $(mstsc /v:$venchile /shadow:$session /control)
    }
}
function Radmin([string]$id){#Теневое подключеие
    Start-Process -FilePath "C:\Program Files (x86)\Radmin Viewer 3\radmin.exe" -ArgumentList "/connect:$id"
}
function DameWare([string]$id){#Радмин подключение
    Start-Process -FilePath "C:\Program Files (x86)\SolarWinds\DameWare Remote Support\DWRCC.exe" -ArgumentList "-c: -m:$id -a:1"
}
function smb($cell){#SMB FOLDER
    $folder = '\\'+$cell.name+'\c$\users\'+$cell.sAMAccountName
    explorer.exe $folder
}
function net_user($cell){#NET USER
    $login = $cell.sAMAccountName
    start-Process -FilePath "cmd.exe" -ArgumentList "/k net user $login /domain" -verb runasuser
}
function update_password($cell){#UPDATE PASSWORD
    $login = $cell.sAMAccountName
    $user = get-ADUser $login -property *
    $user.pwdLastSet = 0
    Set-ADUser -Instance $user
    $user.pwdLastSet = -1
    Set-ADUser -Instance $user
    message("Пароль обновлен для пользователя $login")
}
function install_print([string]$id){#UPDATE PASSWORD
    $pc = $id
    if (OnOff($pc) -eq 1){
        $winrm_bool = Get-Service -ComputerName $pc -Name winrm | Select Status
        if ($winrm_bool.status -eq "Running"){
            $printer = Get-Printer -ComputerName s00-vm-pr01 | Out-GridView -PassThru | Select -ExpandProperty Name
            if ($printer -is [string]){
                Invoke-Command -ComputerName $pc -Scriptblock {
                    iex "RUNDLL32 PRINTUI.DLL,PrintUIEntry /ga /n""\\s00-vm-pr01\$printer"""
                    Stop-Service -Name spooler -Force
                    Start-Service -Name spooler
                }
                message("Принтер $printer установлен на пк $pc")
            }
        }else{
            message("На удаленном ПК выключена служба удаленного управления (WinRM)")
        }
    }else{
        message("$pc Выключен")
    }
}
function TableRefresh(){#CREATE TABLE
    CreateTable | Export-Csv -Encoding UTF8 -Path $PSScriptRoot\TABLEDATA.csv -NoTypeInformation
    $table = Import-Csv -Path $PSScriptRoot\TABLEDATA.csv
    $DataGrid.ItemsSource = $table
    message("Таблица AD обновлена")
}
function CreateTable{#Создание таблицы данных AD
    #Вывод таблицы с данными из AD с последующей передачей выбранного значения
    $ARRcomputers = Get-ADComputer -Filter * -Property Description | Select Description,Name,telephoneNumber,mail,sAMAccountName
    $ARRusers = Get-ADUser -Filter * -Properties telephoneNumber,mail | Select Name,telephoneNumber,mail,sAMAccountName
    for ($i = 0; $i -lt $ARRcomputers.Count; $i++) {
        $target = $ARRusers | Where-Object({$_.Name -eq $ARRcomputers[$i].Description})
        $ARRcomputers[$i].telephoneNumber = $target | Select -ExpandProperty telephoneNumber
        $ARRcomputers[$i].mail = $target | Select -ExpandProperty mail
        $ARRcomputers[$i].sAMAccountName = $target | Select -ExpandProperty sAMAccountName
    }
    return $ARRcomputers
}


$choose_lists = 0;
try {$table = Import-Csv -Path .\TABLEDATALOCAL.csv}
catch { "Import-Csv" }
if ($Error -eq "Import-Csv"){
    Export-Csv -Encoding UTF8 -Path .\TABLEDATALOCAL.csv -NoTypeInformation
    $table = Import-Csv -Path .\TABLEDATALOCAL.csv
}
$table = Import-Csv -Path $PSScriptRoot\TABLEDATA.csv

$ThemeColor = "Azure"
# Create a Window
Add-Type -AssemblyName System.Windows.Window
$Window = New-Object System.Windows.Window
$Window.Height = "670"
$Window.Width = "1200"
$Window.Title = "PowerShell WPF Window"
$window.WindowStartupLocation="CenterScreen"
 
# Create a grid container with 2 rows, one for the buttons, one for the datagrid
$Grid =  New-Object Windows.Controls.Grid
$Grid =  New-Object Windows.Controls.Grid
$Row1 = New-Object Windows.Controls.RowDefinition
$Row2 = New-Object Windows.Controls.RowDefinition
$Row3 = New-Object Windows.Controls.RowDefinition

$Row1.Height = "60"
$Row2.Height = "0"
$Row3.Height = "100*"
$grid.RowDefinitions.Add($Row1)
$grid.RowDefinitions.Add($Row2)
$grid.RowDefinitions.Add($Row3)

$row0_width = 75
$row0_height = 25
$row0_indent = 10

#AD
$bar_AD = New-Object Windows.Controls.Button
$bar_AD.SetValue([Windows.Controls.Grid]::RowProperty,0)
$bar_AD.Height = "25"
$bar_AD.Width = "150"
$bar_AD.Margin = "10,0,0,0"
$bar_AD.HorizontalAlignment = "Left"
$bar_AD.Content = "Active directory"
$bar_AD.VerticalAlignment = "Bottom"
$bar_AD.Background = $ThemeColor
#LOCAL
$bar_local = New-Object Windows.Controls.Button
$bar_local.SetValue([Windows.Controls.Grid]::RowProperty,0)
$bar_local.Height = "25"
$bar_local.Width = "150"
$bar_local.Margin = "0,0,0,0"
$bar_local.HorizontalAlignment = "Left"
$bar_local.Content = "Локальная книга"
$bar_local.VerticalAlignment = "Bottom"
$bar_local.Background = $ThemeColor
#Recent
$bar_recent = New-Object Windows.Controls.Button
$bar_recent.SetValue([Windows.Controls.Grid]::RowProperty,0)
$bar_recent.Height = "25"
$bar_recent.Width = "150"
$bar_recent.Margin = "320,0,0,0"
$bar_recent.HorizontalAlignment = "Left"
$bar_recent.Content = "Недавние"
$bar_recent.VerticalAlignment = "Bottom"
$bar_recent.Background = $ThemeColor


#Create FIND BAR
$Button_find = New-Object Windows.Controls.TextBox
$Button_find.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_find.Height = "25"
$Button_find.Width = "150"
$Button_find.Margin = "10,0,0,5"
$Button_find.HorizontalAlignment = "Left"
$Button_find.VerticalAlignment = "Bottom"
$Button_find.Background = "White"
$Button_find.Add_KeyUp({
    search($Button_find.text)
})


# Create a button to RADMIN
$Button_Processes = New-Object Windows.Controls.Button
$Button_Processes.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_Processes.Height = $row0_height
$Button_Processes.Width = $row0_width
$Button_Processes.Margin = "$row0_indent,0,0,0"
$Button_Processes.HorizontalAlignment = "Left"
$Button_Processes.VerticalAlignment = "Top"
$Button_Processes.Content = "Radmin"
$Button_Processes.Background = $ThemeColor
$row0_indent += 90
# Create a button to RDP SHADOW
$Button_Services = New-Object Windows.Controls.Button
$Button_Services.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_Services.Height = $row0_height
$Button_Services.Width = $row0_width
$Button_Services.Margin = "$row0_indent,0,0,0"
$Button_Services.HorizontalAlignment = "Left"
$Button_Services.VerticalAlignment = "Top"
$Button_Services.Content = "Shadow"
$Button_Services.Background = $ThemeColor
$row0_indent += 90
# Create a button to DAMEWARE
$Button_Cool = New-Object Windows.Controls.Button
$Button_Cool.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_Cool.Height = $row0_height
$Button_Cool.Width = $row0_width
$Button_Cool.Margin = "$row0_indent,0,0,0"
$Button_Cool.HorizontalAlignment = "Left"
$Button_Cool.VerticalAlignment = "Top"
$Button_Cool.Content = "DameWare"
$Button_Cool.Background = $ThemeColor
$row0_indent += 90
# Create a button to SMB Folder
$Button_smb = New-Object Windows.Controls.Button
$Button_smb.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_smb.Height = $row0_height
$Button_smb.Width = $row0_height
$Button_smb.Margin = "$row0_indent,0,0,0"
$Button_smb.HorizontalAlignment = "Left"
$Button_smb.VerticalAlignment = "Top"
$Button_smb.Content = "FOLDER"
$Button_smb.Background = $ThemeColor
$image = New-Object System.Windows.Controls.Image
$image.Source = "$PSScriptRoot\image\folder.png"
$image.Stretch = 'Fill'
$Button_smb.Content = $image
$row0_indent += 30
# Create a button to SMB Folder
$Button_user = New-Object Windows.Controls.Button
$Button_user.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_user.Height = $row0_height
$Button_user.Width = $row0_height
$Button_user.Margin = "$row0_indent,0,0,0"
$Button_user.HorizontalAlignment = "Left"
$Button_user.VerticalAlignment = "Top"
$Button_user.Content = "NET 
USER"
$Button_user.Background = $ThemeColor
$image = New-Object System.Windows.Controls.Image
$image.Source = "$PSScriptRoot\image\user.png"
$image.Stretch = 'Fill'
$Button_user.Content = $image
$row0_indent += 30
# Create a button to PASSWORD UPDATE
$Button_pass = New-Object Windows.Controls.Button
$Button_pass.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_pass.Height = $row0_height
$Button_pass.Width = $row0_height
$Button_pass.Margin = "$row0_indent,0,0,0"
$Button_pass.HorizontalAlignment = "Left"
$Button_pass.VerticalAlignment = "Top"
$Button_pass.Content = "UPDATE
  PASS"
$Button_pass.Background = $ThemeColor
$image = New-Object System.Windows.Controls.Image
$image.Source = "$PSScriptRoot\image\key.png"
$image.Stretch = 'Fill'
$Button_pass.Content = $image
$row0_indent += 30
# Create a button to INSTALL PRINT
$Button_print = New-Object Windows.Controls.Button
$Button_print.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_print.Height = $row0_height
$Button_print.Width = $row0_height
$Button_print.Margin = "$row0_indent,0,0,0"
$Button_print.HorizontalAlignment = "Left"
$Button_print.VerticalAlignment = "Top"
$Button_print.Content = "INSTALL
PRINTER"
$Button_print.Background = $ThemeColor
$image = New-Object System.Windows.Controls.Image
$image.Source = "$PSScriptRoot\image\printer.png"
$image.Stretch = 'Fill'
$Button_print.Content = $image
$row0_indent += 30
# Create a button to REFRESH ACTUAL DATA
$Button_refresh = New-Object Windows.Controls.Button
$Button_refresh.SetValue([Windows.Controls.Grid]::RowProperty,0)
$Button_refresh.Height = $row0_height
$Button_refresh.Width = $row0_height
$Button_refresh.Margin = "$row0_indent,0,0,0"
$Button_refresh.HorizontalAlignment = "Left"
$Button_refresh.VerticalAlignment = "Top"
$Button_refresh.Content = "Refresh"
$Button_refresh.Background = $ThemeColor
$image = New-Object System.Windows.Controls.Image
$image.Source = "$PSScriptRoot\image\refresh.png"
$image.Stretch = 'Fill'
$Button_refresh.Content = $image


# Create a datagrid
$DataGrid = New-Object Windows.Controls.DataGrid
$DataGrid.SetValue([Windows.Controls.Grid]::RowProperty,2)
$DataGrid.MinHeight = "100"
$DataGrid.MinWidth = "100"
$DataGrid.Margin = "10,0,0,0"
$DataGrid.HorizontalAlignment = "Stretch"
$DataGrid.VerticalAlignment = "Stretch"
$DataGrid.VerticalScrollBarVisibility = "Auto"
$DataGrid.GridLinesVisibility = "none"
$DataGrid.IsReadOnly = $true
$DataGrid.ItemsSource = $table


# Add the elements to the relevant parent control
$Grid.AddChild($DataGrid)
$grid.AddChild($Button_find)
$grid.AddChild($Button_Processes)
$grid.AddChild($Button_Services)
$grid.AddChild($Button_Cool)
$grid.AddChild($Button_refresh)
$grid.AddChild($Button_smb)
$grid.AddChild($Button_user)
#$grid.AddChild($bar_AD)
#$grid.AddChild($bar_local)
#$grid.AddChild($bar_recent)
$grid.AddChild($Button_pass)
$grid.AddChild($Button_print)

$window.Content = $Grid


$Button_Processes.Add_Click({
    Radmin($DataGrid.SelectedItems[0].name)
    })
$Button_Services.Add_Click({
    RDPShadow($DataGrid.SelectedItems[0].name)
    })
$Button_Cool.Add_Click({
    DameWare($DataGrid.SelectedItems[0].name)
})
$Button_smb.Add_Click({
    smb($DataGrid.SelectedItems[0])
})
$Button_user.Add_Click({
    net_user($DataGrid.SelectedItems[0])
})
$Button_pass.Add_Click({
    update_password($DataGrid.SelectedItems[0])
})
$Button_print.Add_Click({
    install_print($DataGrid.SelectedItems[0].name)
})
$Button_refresh.Add_Click({
    TableRefresh
})

$Button_Processes.Add_MouseEnter({
    $this.Cursor = "Hand"
    })
$Button_Cool.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_Services.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_find_accept.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_refresh.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_smb.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_user.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_pass.Add_MouseEnter({
    $this.Cursor = "Hand"
})
$Button_print.Add_MouseEnter({
    $this.Cursor = "Hand"
})


# Show the window
if (!$psISE)
{
    # Hide PS console window
    $windowcode = '[DllImport("user32.dll")] public static extern bool ShowWindowAsync(IntPtr hWnd, int nCmdShow);'
    $asyncwindow = Add-Type -MemberDefinition $windowcode -name Win32ShowWindowAsync -namespace Win32Functions -PassThru
    $null = $asyncwindow::ShowWindowAsync((Get-Process -PID $pid).MainWindowHandle, 0) 
 
    # Run as an application in it's own context
    $app = [Windows.Application]::new()
    $app.Run($Window)
}
Else
{
    [void]$window.ShowDialog()
}