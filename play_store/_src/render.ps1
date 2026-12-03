# Render Play Store PNGs from HTML mockups using headless Chrome.
# Writes PNGs into the parent (mobile/play_store/) directory.

$ErrorActionPreference = "Stop"
$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$out = Split-Path -Parent $src

$chromeCandidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)
$chrome = $chromeCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $chrome) { throw "No Chrome or Edge found." }
Write-Host "Using browser: $chrome"

# Each job: HTML file -> PNG filename -> window size "WxH"
$jobs = @(
  @{ html = "screen_01_home.html";    png = "01_home.png";      size = "1080,1920" },
  @{ html = "screen_02_create.html";  png = "02_create_qr.png"; size = "1080,1920" },
  @{ html = "screen_03_sticker.html"; png = "03_sticker.png";   size = "1080,1920" },
  @{ html = "screen_04_login.html";   png = "04_login.png";     size = "1080,1920" },
  @{ html = "screen_05_my_qr.html";   png = "05_my_qr.png";     size = "1080,1920" },
  @{ html = "screen_06_profile.html"; png = "06_profile.png";   size = "1080,1920" },
  @{ html = "feature_graphic.html";   png = "feature_graphic.png"; size = "1024,500" },
  @{ html = "fold_portrait.html";     png = "fold_10x16_portrait.png";  size = "1200,1920" },
  @{ html = "fold_square.html";       png = "fold_1x1_square.png";      size = "1920,1920" },
  @{ html = "fold_landscape.html";    png = "fold_4x3_landscape.png";   size = "1600,1200" }
)

foreach ($j in $jobs) {
  $htmlPath = Join-Path $src $j.html
  if (-not (Test-Path $htmlPath)) { Write-Host "SKIP (missing): $($j.html)"; continue }
  $pngPath  = Join-Path $out  $j.png
  if (Test-Path $pngPath) { Remove-Item $pngPath }
  $uri = "file:///" + ($htmlPath -replace "\\","/")
  Write-Host "Rendering $($j.html) -> $($j.png) ($($j.size))"
  $udd = "--user-data-dir=$env:TEMP\chrome-headless-$([guid]::NewGuid())"
  $args = @("--headless=new","--disable-gpu","--no-sandbox","--hide-scrollbars","--force-device-scale-factor=1",$udd,"--window-size=$($j.size)","--screenshot=$pngPath",$uri)
  Start-Process -FilePath $chrome -ArgumentList $args -Wait -WindowStyle Hidden | Out-Null
  Start-Sleep -Milliseconds 200
  if (Test-Path $pngPath) {
    $kb = [math]::Round((Get-Item $pngPath).Length / 1024, 1)
    Write-Host "  OK  $($j.png)  ${kb} KB"
  } else {
    Write-Host "  FAIL $($j.png)"
  }
}

Write-Host ""
Write-Host "Done. Output: $out"
Get-ChildItem $out -Filter *.png | Select-Object Name, @{n="KB";e={[math]::Round($_.Length/1024,1)}} | Format-Table
