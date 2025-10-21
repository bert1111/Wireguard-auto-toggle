@echo off
for /f "tokens=2 delims=:" %%A in ('netsh wlan show interfaces ^| findstr "SSID" ^| findstr /v "BSSID"') do (
    set ssid=%%A
)
set ssid=%ssid:~1%
echo Huidig netwerk: %ssid%

rem Controleer of huidig SSID overeenkomt met een van de “VPN uit”-netwerken
if /I "%ssid%"=="network1" goto stopvpn
if /I "%ssid%"=="network2" goto stopvpn
if /I "%ssid%"=="network3" goto stopvpn
if /I "%ssid%"=="network4" goto stopvpn
if /I "%ssid%"=="network5" goto stopvpn

goto startvpn

:stopvpn
echo Verbonden met netwerk waarbij VPN uit moet - WireGuard uitschakelen...
net stop WireGuardTunnel$name_of_your_connection
goto end

:startvpn
echo Verbonden met ander netwerk - WireGuard inschakelen...
net start WireGuardTunnel$name_of_your_connection
goto end

:end
exit /b
