@echo off
REM Stop eventuele oude WireGuard services
sc stop WireGuardTunnel$client >nul 2>&1
timeout /t 3 >nul
taskkill /IM wireguard.exe /F >nul 2>&1
taskkill /IM wireguard-service.exe /F >nul 2>&1
taskkill /IM wireguard-tunnelservice.exe /F >nul 2>&1

REM Controleer of de service draait
sc query WireGuardTunnel$client | find "RUNNING" >nul
if %errorlevel%==0 (
    exit /b 0
) else (
    REM Start de WireGuard tunnel opnieuw
    "C:\Program Files\WireGuard\wireguard.exe" /installtunnelservice "C:\Windows\System32\Wireguard Profile\client.conf"
)
exit /b 0

