# PowerShell script to setup the app icon and run the generator
$iconDir = "assets\icon"
if (-not (Test-Path $iconDir)) {
    New-Item -ItemType Directory -Path $iconDir -Force
    Write-Host "Created directory: $iconDir"
}

$sourceIcon = "C:\Users\calm\.gemini\antigravity\brain\eb1d58f4-741c-4f7b-80d1-65514aebd241\know_ethiopia_trivia_logo_1778409795495.png"
$destIcon = "assets\icon\app_icon.png"

if (Test-Path $sourceIcon) {
    Copy-Item -Path $sourceIcon -Destination $destIcon -Force
    Write-Host "Copied icon to: $destIcon"
} else {
    Write-Error "Source icon not found at $sourceIcon. Please make sure the path is correct."
    exit 1
}

Write-Host "Running flutter pub get..."
flutter pub get

Write-Host "Running flutter_launcher_icons..."
dart run flutter_launcher_icons

Write-Host "`nDone! App icons generated successfully."
