# (c) 2026 José Caetano Silva
# License: CC BY-SA 4.0 / GPL v3

param ( [string]$ShortcutPath, [string]$TargetPath, [string]$ArgumentsForTarget, [string]DescriptionOfTarget, [string]TargetIcon )

$desktopDir = [Environment]::GetFolderPath("Desktop")
$menuDir = [Environment]::GetFolderPath("StartMenu")
$pathSeparator = [System.IO.Path]::DirectorySeparatorChar
$shortcutType = Split-Path -Path $ShortcutPath -Extension -Resolve  # $ShortcutPath + .lnk for EXEs .url for URLs

$WshShell = New-Object -COMObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($ShortcutPath)
$Shortcut.WindowStyle = 1  # 1=Normal; 3=Maximized; 7=Minimized
$Shortcut.Description = $DescriptionOfTarget
$Shortcut.TargetPath = $TargetPath
if ($shortcutType -ieq '.lnk') {
  $Shortcut.Arguments = $ArgumentsForTarget
  $Shortcut.WorkingDirectory = Split-Path -Path $TargetPath -Parent -Resolve
  #$Shortcut.IconLocation = $TargetPath + ", 0"
}
if ($TargetIcon -neq '') {
  $Shortcut.IconLocation = $TargetIcon
}
#$Shortcut.Hotkey = "ALT+CTRL+F"
$Shortcut.Save()

