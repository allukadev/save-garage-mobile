@echo off
rem scripts/run_phone_lan.bat — Run Save Garage on this PC for phone access over Wi-Fi (free, instant)
cd /d "%~dp0.."
if not exist .venv\Scripts\python.exe (
  python -m venv .venv || exit /b 1
)
.venv\Scripts\python -c "import psutil, cryptography" 2>nul
if errorlevel 1 (
  .venv\Scripts\python -m pip install -r requirements.txt || exit /b 1
)
for /f "usebackq delims=" %%i in (`powershell -NoProfile -Command "(Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' -and $_.PrefixOrigin -ne 'WellKnown' } | Select-Object -First 1 -ExpandProperty IPAddress)"`) do set LAN_IP=%%i
if "%LAN_IP%"=="" set LAN_IP=0.0.0.0
echo.
echo  Save Garage (Phone / Wi-Fi Mode)
echo  Open on your phone browser: http://%LAN_IP%:7283
echo.
set SAVEGARAGE_HOSTED=1
set SAVEGARAGE_NO_BROWSER=1
set SAVEGARAGE_HOST=0.0.0.0
set SAVEGARAGE_PORT=7283
.venv\Scripts\python engine\main.py --no-browser %*
