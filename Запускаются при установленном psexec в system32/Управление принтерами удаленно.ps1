<# 
.NAME
    Untitled
#>

Add-Type -AssemblyName System.Windows.Forms
[System.Windows.Forms.Application]::EnableVisualStyles()

$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(456,300)
$Form.text                       = "Управление принтерами"
$Form.TopMost                    = $false

$ip_pc                           = New-Object system.Windows.Forms.TextBox
$ip_pc.multiline                 = $false
$ip_pc.width                     = 183
$ip_pc.height                    = 20
$ip_pc.location                  = New-Object System.Drawing.Point(143,20)
$ip_pc.Font                      = New-Object System.Drawing.Font('Microsoft Sans Serif',10)
$ip_pc.BackColor                 = [System.Drawing.ColorTranslator]::FromHtml("#96d3ea")

$Label1s                         = New-Object system.Windows.Forms.Label
$Label1s.text                    = "IP принтера"
$Label1s.AutoSize                = $true
$Label1s.width                   = 25
$Label1s.height                  = 10
$Label1s.location                = New-Object System.Drawing.Point(38,54)
$Label1s.Font                    = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$ip_print                        = New-Object system.Windows.Forms.TextBox
$ip_print.multiline              = $false
$ip_print.width                  = 183
$ip_print.height                 = 20
$ip_print.location               = New-Object System.Drawing.Point(143,52)
$ip_print.Font                   = New-Object System.Drawing.Font('Microsoft Sans Serif',10)
$ip_print.BackColor              = [System.Drawing.ColorTranslator]::FromHtml("#96d3ea")

$Label2                          = New-Object system.Windows.Forms.Label
$Label2.text                     = "Имя ПК"
$Label2.AutoSize                 = $true
$Label2.width                    = 25
$Label2.height                   = 10
$Label2.location                 = New-Object System.Drawing.Point(54,24)
$Label2.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)
$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(456,400)
$Form.text                       = "Управление принтерами"
$Form.TopMost                    = $false

$list_printers                   = New-Object system.Windows.Forms.Button
$list_printers.text              = "Список принтеров"
$list_printers.width             = 115
$list_printers.height            = 30
$list_printers.location          = New-Object System.Drawing.Point(10,188)
$list_printers.Font              = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Label1                          = New-Object system.Windows.Forms.Label
$Label1.text                     = "Имя принтера"
$Label1.AutoSize                 = $true
$Label1.width                    = 25
$Label1.height                   = 10
$Label1.location                 = New-Object System.Drawing.Point(10,84)
$Label1.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$name_print                      = New-Object system.Windows.Forms.TextBox
$name_print.multiline            = $false
$name_print.width                = 183
$name_print.height               = 20
$name_print.location             = New-Object System.Drawing.Point(143,81)
$name_print.Font                 = New-Object System.Drawing.Font('Microsoft Sans Serif',10)
$name_print.BackColor            = [System.Drawing.ColorTranslator]::FromHtml("#96d3ea")

$list_ports                      = New-Object system.Windows.Forms.Button
$list_ports.text                 = "Список портов"
$list_ports.width                = 115
$list_ports.height               = 30
$list_ports.location             = New-Object System.Drawing.Point(10,227)
$list_ports.Font                 = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Label3                          = New-Object system.Windows.Forms.Label
$Label3.text                     = "Информация"
$Label3.AutoSize                 = $true
$Label3.width                    = 25
$Label3.height                   = 10
$Label3.location                 = New-Object System.Drawing.Point(21,161)
$Label3.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(456,400)
$Form.text                       = "Управление принтерами"
$Form.TopMost                    = $false

$list_drivers                    = New-Object system.Windows.Forms.Button
$list_drivers.text               = "Список драйверов"
$list_drivers.width              = 115
$list_drivers.height             = 30
$list_drivers.location           = New-Object System.Drawing.Point(10,266)
$list_drivers.Font               = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Label4                          = New-Object system.Windows.Forms.Label
$Label4.text                     = "Драйвера"
$Label4.AutoSize                 = $true
$Label4.width                    = 25
$Label4.height                   = 10
$Label4.location                 = New-Object System.Drawing.Point(175,160)
$Label4.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$inst_driver                     = New-Object system.Windows.Forms.Button
$inst_driver.text                = "Изменить принтер"
$inst_driver.width               = 115
$inst_driver.height              = 30
$inst_driver.location            = New-Object System.Drawing.Point(146,188)
$inst_driver.Font                = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$del_driver                      = New-Object system.Windows.Forms.Button
$del_driver.text                 = "Удалить"
$del_driver.width                = 115
$del_driver.height               = 30
$del_driver.location             = New-Object System.Drawing.Point(146,227)
$del_driver.Font                 = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Label5                          = New-Object system.Windows.Forms.Label
$Label5.text                     = "Порты"
$Label5.AutoSize                 = $true
$Label5.width                    = 25
$Label5.height                   = 10
$Label5.location                 = New-Object System.Drawing.Point(182,282)
$Label5.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(456,400)
$Form.text                       = "Управление принтерами"
$Form.TopMost                    = $false

$inst_port                       = New-Object system.Windows.Forms.Button
$inst_port.text                  = "Добавить"
$inst_port.width                 = 115
$inst_port.height                = 30
$inst_port.location              = New-Object System.Drawing.Point(146,307)
$inst_port.Font                  = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$del_port                        = New-Object system.Windows.Forms.Button
$del_port.text                   = "Удалить"
$del_port.width                  = 115
$del_port.height                 = 30
$del_port.location               = New-Object System.Drawing.Point(146,346)
$del_port.Font                   = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Label6                          = New-Object system.Windows.Forms.Label
$Label6.text                     = "Принтеры"
$Label6.AutoSize                 = $true
$Label6.width                    = 25
$Label6.height                   = 10
$Label6.location                 = New-Object System.Drawing.Point(314,160)
$Label6.Font                     = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$inst_print                      = New-Object system.Windows.Forms.Button
$inst_print.text                 = "Установить"
$inst_print.width                = 115
$inst_print.height               = 30
$inst_print.location             = New-Object System.Drawing.Point(285,188)
$inst_print.Font                 = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$del_print                       = New-Object system.Windows.Forms.Button
$del_print.text                  = "Удалить"
$del_print.width                 = 115
$del_print.height                = 30
$del_print.location              = New-Object System.Drawing.Point(285,227)
$del_print.Font                  = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$Form                            = New-Object system.Windows.Forms.Form
$Form.ClientSize                 = New-Object System.Drawing.Point(456,400)
$Form.text                       = "Управление принтерами"
$Form.TopMost                    = $false

$rename_print                    = New-Object system.Windows.Forms.Button
$rename_print.text               = "Переименовать"
$rename_print.width              = 115
$rename_print.height             = 30
$rename_print.location           = New-Object System.Drawing.Point(285,266)
$rename_print.Font               = New-Object System.Drawing.Font('Microsoft Sans Serif',10)

$quick_inst                      = New-Object system.Windows.Forms.Button
$quick_inst.text                 = "Быстрая установка"
$quick_inst.width                = 280
$quick_inst.height               = 30
$quick_inst.location             = New-Object System.Drawing.Point(90,120)
$quick_inst.Font                 = New-Object System.Drawing.Font('Microsoft Sans Serif',16)

$Form.controls.AddRange(@($quick_inst))
$Form.controls.AddRange(@($inst_port,$del_port,$Label6,$inst_print,$del_print))
$Form.controls.AddRange(@($list_drivers,$Label4,$inst_driver,$del_driver,$Label5))
$Form.controls.AddRange(@($list_printers,$Label1,$name_print,$list_ports,$Label3))
$Form.controls.AddRange(@($ip_pc,$Label1s,$ip_print,$Label2))
function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}
Add-Type -Name Window -Namespace Console -MemberDefinition '
[DllImport("Kernel32.dll")]
public static extern IntPtr GetConsoleWindow();

[DllImport("user32.dll")]
public static extern bool ShowWindow(IntPtr hWnd, Int32 nCmdShow);
'
function Hide-Console
{
    $consolePtr = [Console.Window]::GetConsoleWindow()
    #0 hide
    [Console.Window]::ShowWindow($consolePtr, 0)
}
Hide-Console


function f_list_printers([string]$text){
     return Get-Printer -ComputerName $text | Out-GridView -PassThru | Select -ExpandProperty Name
}
function f_list_drivers([string]$text){
     return Get-PrinterDriver -Name * -ComputerName $text| Out-GridView -PassThru | Select -ExpandProperty Name
}
function f_list_ports([string]$text){
     return Get-Printerport -Name * -ComputerName $text -ErrorAction SilentlyContinue | Out-GridView -PassThru | Select -ExpandProperty Name
}
function f_inst_port([string]$machine,[string]$portName){
    $checkPortExists = Get-Printerport -Name $portName -ComputerName $machine -ErrorAction SilentlyContinue
    if (-not $checkPortExists) {
        Add-PrinterPort -name $portName -ComputerName $machine -PrinterHostAddress $portName
        message("Установлен порт: "+$portName)
        return 1
    }
}
function f_del_port([string]$machine,[string]$portname){
    $checkPortExists = Get-Printerport -Name $portname -ComputerName $machine -ErrorAction SilentlyContinue
    $checkNameExists
    if ($checkPortExists) {
        message("Удален порт: "+$portName)
        Remove-PrinterPort  -name $portname -ComputerName $machine
    }
}
function f_quick_inst([string]$machine, [string]$portname, [string]$name_printer){
    $inst = f_inst_port $machine $portname
    if ($inst){
        message("Выберите драйвер для принтера")
        $drivername = f_list_drivers($machine)
        Add-Printer -Name $name_printer -ComputerName $machine -DriverName $drivername -PortName $portName
        message("Установлен принтер: "+$name_printer)
    }else{
        message("Данный порт уже занят, для установки принтера удалите порт и начните установку заново")
    }
    
}
#function f_rename_print([string]$machine){
#    $print = f_list_printers($machine)
#    Rename-Printer -ComputerName $machine -Name $print -NewName " hp2050_Salary"
#    message("Удалён принтер: "+$print)
#    
#}

function f_set_print([string]$machine){
    $portName = f_list_ports($machine)
    $print = f_list_printers($machine)
    $drivername = f_list_drivers($machine)
	Set-Printer -ComputerName $machine -name $print -PortName $portName
    message("Установлен принтер: "+$print+" Порт: "+$portName+" Драйвер: "+$drivername)
    
}
function f_inst_print([string]$machine,[string]$name_printer){
    $portName = f_list_ports($machine)
    $drivername = f_list_drivers($machine)
    Add-Printer -Name $name_printer -ComputerName $machine -DriverName $drivername -PortName $portName
    message("Установлен принтер: "+$print)
    
}
function f_del_print([string]$machine){
    $print = f_list_printers($machine)
    Remove-Printer -Name $print -ComputerName $machine
    message("Удалён принтер: "+$print)
    
}
function f_inst_driver([string]$machine){
    Add-Type -AssemblyName System.Windows.Forms
    $FileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{
        Multiselect = $false # Multiple files can be chosen
	    Filter = 'INF (*.inf,)|*.inf' # Specified file types
    }
 
    [void]$FileBrowser.ShowDialog()
    $path = $FileBrowser.FileNames;
    Add-PrinterDriver -Name "DRIVER" -ComputerName $machine -InfPath $path
    message("Драйвер установлен: "+$print)
    
}


$quick_inst.Add_Click({
    f_quick_inst $ip_pc.Text $ip_print.Text $name_print.Text
    })
$list_printers.Add_Click({
    f_list_printers($ip_pc.Text)
    })
$list_drivers.Add_Click({
    f_list_drivers($ip_pc.Text)
    })
$list_ports.Add_Click({
    f_list_ports($ip_pc.Text)
    })
$inst_port.Add_Click({
    f_inst_port $ip_pc.Text $ip_print.Text
    })
$del_port.Add_Click({
    f_del_port $ip_pc.Text $ip_print.Text
    })
$inst_print.Add_Click({
    f_inst_print $ip_pc.Text $name_print.Text
    })
$del_print.Add_Click({
    f_del_print $ip_pc.Text
    })
$inst_driver.Add_Click({
    f_set_print $ip_pc.Text
    })


#region Logic 

#endregion

[void]$Form.ShowDialog()