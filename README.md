# Wireguard-auto-toggle
Automatically toggle vpn connection by ssid

Copy both files together with your .conf file to a folder of your choice.
In WireguardToggle.bat change the ssid names to your ssids you want the vpn not active with.
Change WireGuardTunnel$name_of_your_connection to your connection.

In check_wireguard.bat change WireGuardTunnel$name_of_your_connection to your connection and change the path where you stored both files found here and your .conf file.

Now you need to make two tasks in task scheduler.

Name one WireGuardCheck. Set execute with most authority. Hidden and configure for windows 10.
On the triggers tab set start task at login and specify for which users.
On the actions tab Program/script is cmd.exe and add /c "C:\Path\to\Wireguard Profile\check_wireguard.bat" to parameters.
Remove the "start only when on battery power" option and set "start on any connection" option on the next tab.

The other task is named WireguardToggle.
First tab same as above.
On the trigger tab set start at event, logbook NetworkProfile/Operational, source is "Networkprofile" and event-id is "10000".
I added a timeout for 5 seconds here too.
On the actions tab, again set cmd.exe and add /c "C:\Path\to\Wireguard Profile\WireguardToggle.bat" to parameters.
Also remove the battery option.
On the next tab I didn't add anything.


