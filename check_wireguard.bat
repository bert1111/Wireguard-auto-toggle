@echo off
REM Controleer of de WireGuardTunnel$name_of_your_connection-service actief is
sc query WireGuardTunnel$name_of_your_connection | find "RUNNING" >nul
if %errorlevel%==0 (
    REM Service draait al — niets doen
    exit /b 0
) else (
    REM Service is niet actief — start deze
    "C:\Program Files\WireGuard\wireguard.exe" /installtunnelservice "C:\Path\to\Wireguard Profile\conf_file.conf"
)
exit /b 0
