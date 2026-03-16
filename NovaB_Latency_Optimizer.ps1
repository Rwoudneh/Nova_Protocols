# NovaB Latency Optimization Protocol: BO7 Edition (Surgical-Aggressive)
# Warning: These settings modify system registry and power plans for MINIMAL latency.

# 1. Activate "Ultimate Performance" Power Plan (The 240Hz OLED Mandate)
Write-Host "Activating Ultimate Performance Power Plan..." -ForegroundColor Cyan
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-Null
$scheme = (powercfg /list | Select-String "Ultimate Performance").ToString().Split()[3]
powercfg /setactive $scheme

# 2. Network Registry "Surgical Strikes" (Disable Nagle's Algorithm)
Write-Host "Applying Network Latency Tweaks (TcpAckFrequency & TCPNoDelay)..." -ForegroundColor Cyan
$interfaces = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
Get-ChildItem $interfaces | ForEach-Object {
    $path = $_.PSPath
    New-ItemProperty -Path $path -Name "TcpAckFrequency" -Value 1 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
    New-ItemProperty -Path $path -Name "TCPNoDelay" -Value 1 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
}

# 3. System Profile Optimizations (Disable Throttling & Increase Responsiveness)
Write-Host "Optimizing System Scheduling for Gaming..." -ForegroundColor Cyan
$systemProfile = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile"
New-ItemProperty -Path $systemProfile -Name "NetworkThrottlingIndex" -Value 0xffffffff -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
New-ItemProperty -Path $systemProfile -Name "SystemResponsiveness" -Value 0 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null

# 4. Games Task Priority (Force Windows to prioritize BO7)
Write-Host "Setting Games Task to High Priority..." -ForegroundColor Cyan
$gamesTask = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games"
New-ItemProperty -Path $gamesTask -Name "GPU Priority" -Value 8 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
New-ItemProperty -Path $gamesTask -Name "Priority" -Value 6 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
New-ItemProperty -Path $gamesTask -Name "Scheduling Category" -Value "High" -PropertyType String -Force -ErrorAction SilentlyContinue | Out-Null
New-ItemProperty -Path $gamesTask -Name "SFIO Priority" -Value "High" -PropertyType String -Force -ErrorAction SilentlyContinue | Out-Null

Write-Host "NovaB Latency Protocol Applied. RESTART REQUIRED FOR FULL EFFECT." -ForegroundColor Green
Write-Host "Target: 240FPS | 4ms Frametime | Low Ping Hitreg." -ForegroundColor Yellow
