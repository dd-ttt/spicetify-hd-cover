# install.ps1 — installs hd-cover.js and the auto-reapply task
# Requires Spicetify already installed (https://spicetify.app)

$repo  = "https://raw.githubusercontent.com/dd-ttt/spicetify-hd-cover/main"
$spice = "$env:LOCALAPPDATA\spicetify\spicetify.exe"
if (-not (Test-Path $spice)) {
  Write-Host "Spicetify not found. Install it first: https://spicetify.app" -ForegroundColor Red
  return
}

# 1) Extension
$root = Split-Path (& $spice -c)
$ext  = Join-Path $root "Extensions"
New-Item -ItemType Directory -Force -Path $ext | Out-Null
Invoke-WebRequest -UseBasicParsing "$repo/hd-cover.js" -OutFile (Join-Path $ext "hd-cover.js")
& $spice config extensions hd-cover.js
& $spice apply

# 2) Auto-reapply after Spotify updates (checks every 15 minutes)
$dir = "$env:LOCALAPPDATA\spicetify-auto"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
@'
# Spotify restores xpui.spa when it updates -> Spicetify has been removed
if (Test-Path "$env:APPDATA\Spotify\Apps\xpui.spa") {
  & "$env:LOCALAPPDATA\spicetify\spicetify.exe" backup apply *>> "$env:LOCALAPPDATA\spicetify-auto\log.txt"
  Add-Content "$env:LOCALAPPDATA\spicetify-auto\log.txt" "$(Get-Date) reapplied"
}
'@ | Set-Content "$dir\check.ps1" -Encoding UTF8

$action  = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$dir\check.ps1`""
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) -RepetitionInterval (New-TimeSpan -Minutes 15)
Register-ScheduledTask -TaskName "Spicetify auto" -Action $action -Trigger $trigger -Force | Out-Null

Write-Host "Done! HD cover installed and Spicetify will reapply itself after Spotify updates." -ForegroundColor Green
