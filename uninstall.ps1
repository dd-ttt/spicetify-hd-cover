# uninstall.ps1 — removes hd-cover.js and the auto-reapply task
$spice = "$env:LOCALAPPDATA\spicetify\spicetify.exe"
if (Test-Path $spice) {
  & $spice config extensions hd-cover.js-
  Remove-Item (Join-Path (Split-Path (& $spice -c)) "Extensions\hd-cover.js") -ErrorAction SilentlyContinue
  & $spice apply
}
Unregister-ScheduledTask -TaskName "Spicetify auto" -Confirm:$false -ErrorAction SilentlyContinue
Remove-Item "$env:LOCALAPPDATA\spicetify-auto" -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "Uninstalled." -ForegroundColor Green
