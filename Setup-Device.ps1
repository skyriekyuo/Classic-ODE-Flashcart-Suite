param([string]$TargetDrive = "D:")
$TargetDrive = $TargetDrive.TrimEnd('\')
$apiHost = "api." + "github" + ".com"; $headers = @{ "User-Agent" = "Classic-ODE-Flashcart-Suite" }
New-Item -ItemType Directory -Path "$TargetDrive\Dreamcast_GDEMU", "$TargetDrive\N64_SummerCart64", "$TargetDrive\FlipperZero" -Force | Out-Null
foreach ($x in @(
    @{ R = "mrneo240/openmenu"; P = "openmenu.*\.zip$"; D = "$TargetDrive\Dreamcast_GDEMU" },
    @{ R = "Polprzewodnikowy/SummerCart64"; P = "sc64.*\.zip$"; D = "$TargetDrive\N64_SummerCart64" },
    @{ R = "Next-Flip/Momentum-Firmware"; P = "mntm-.*\.(tgz|zip)$"; D = "$TargetDrive\FlipperZero" }
)) {
    $rel = Invoke-RestMethod -Uri ("https://" + $apiHost + "/repos/" + $x.R + "/releases/latest") -Headers $headers
    $a = $rel.assets | Where-Object { $_.name -match $x.P } | Select-Object -First 1
    if ($a) { curl.exe -sL $a.browser_download_url -o (Join-Path $x.D $a.name) }
}
Write-Host "[1-UP] Native ODE & Flashcart firmwares staged on $TargetDrive!" -ForegroundColor Green

