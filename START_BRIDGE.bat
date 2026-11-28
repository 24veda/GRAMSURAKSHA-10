@echo off
REM Reads your Arduino (HC-05 Bluetooth COM port or USB) and sends it to your Render site.
REM 1) Edit the 3 lines below.  2) First time only:  pip install pyserial   3) Double-click this file.
set SITE=https://YOUR-APP-NAME.onrender.com
set COMPORT=COM5
set TOKEN=PASTE_GS_DEVICE_TOKEN_FROM_RENDER
cd /d "%~dp0gs_backend"
python gs_bt_bridge.py --port %COMPORT% --device uno-tank-1 --token %TOKEN% --api %SITE%
pause
