# Check if the script is already running as Administrator
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$isRunAsAdmin = $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isRunAsAdmin) {
    Write-Host "Not running as Admin. Launching a new elevated window..." -ForegroundColor Yellow
    # Relaunch the script with Administrator privileges
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"cd '$PSScriptRoot'; npx quartz sync; pause`"" -Verb RunAs
    exit
}

# If we are here, we have Admin rights
Write-Host "Running 'npx quartz sync' with Admin privileges..." -ForegroundColor Green
npx quartz sync

# Keeps the window open so you can see the result
Read-Host -Prompt "Press Enter to exit"