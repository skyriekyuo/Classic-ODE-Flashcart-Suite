param([ValidateSet("dsi","r4","ps1_xstation","saturn_saroo","everdrive")][string]$Target = "dsi", [string]$Drive = "E:")
if(-not (Test-Path "$Drive\")){throw "Target SD card $Drive not found!"}
$map = @{
    dsi = @("roms\nds","roms\dsiware","roms\gb","roms\gbc","roms\gba","_nds\TWiLightMenu\boxart")
    r4 = @("Games\NDS","Games\GB","Games\GBC","__rpg")
    ps1_xstation = @("00xstation","PS1_Games","Saves")
    saturn_saroo = @("SAROO\ISO","SAROO\SAVES","SAROO\THEMES")
    everdrive = @("EDGB","EDGBA","EDFC","EDSNES","ED64","MEGA","SAVES")
}
$map[$Target] | ForEach-Object { New-Item "$Drive\$_" -ItemType Directory -Force | Out-Null }
py "$PSScriptRoot\build_classic_art.py" "$Drive\"
Write-Host "Configured $Drive for $($Target.ToUpper())!" -ForegroundColor Green
