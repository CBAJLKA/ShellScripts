function message([string]$text){
    $wshell = New-Object -ComObject Wscript.Shell
    $Output = $wshell.Popup($text)
}
$OUList = "OU=Пользователи,DC=test,DC=org,DC=mps" # ветка в домене, откуда брать пользователей
#-------------------------------------------------------------------------------------------
$ADusers= Get-ADUser -Filter {Enabled -eq $true}  -SearchBase $OUList -Properties thumbnailPhoto  | ? {$_.thumbnailPhoto}
#------------------- Парсинг фото из ад, атрибут thumbnailPhoto
[void][reflection.assembly]::LoadWithPartialName("System.Windows.Forms")
$img = [System.Drawing.Image]$ADusers[21].thumbnailPhoto

[System.Windows.Forms.Application]::EnableVisualStyles();
$form = new-object Windows.Forms.Form
$form.Text = "Image Viewer"
$form.Width = 1920;
$form.Height =  1080;
$i = 1
$o = 1
$counter = 0
Foreach ($ADuser in $ADusers) {
    $counter++
    $img = [System.Drawing.Image]$ADuser.thumbnailPhoto
    $pictureBox = new-object Windows.Forms.PictureBox
    $pictureBox.Width =  $img.Size.Width;
    $pictureBox.Height =  $img.Size.Height;
    $pictureBox.Image = $img;
    $pictureBox.location = ""+$i*100+","+$o*100
    $form.controls.add($pictureBox)
    $i++
    if ($i -eq 17){
        $o++
        $i = 1
    }
    
}
$form.Add_Shown( { $form.Activate() } )
message("Всего фотографий: "+$counter)
$form.ShowDialog()

