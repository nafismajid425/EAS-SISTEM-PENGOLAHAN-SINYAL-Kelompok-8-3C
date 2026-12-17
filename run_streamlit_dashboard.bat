@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "PY=.venv\Scripts\python.exe"
if not exist "%PY%" goto setup
if not exist "backend\dsp_core.py" goto missing
echo Biarkan jendela ini terbuka. Tekan Ctrl+C untuk berhenti.
"%PY%" -m streamlit run streamlit_dashboard.py --server.address 127.0.0.1 --server.headless false
if errorlevel 1 pause
exit /b
:setup
call setup_and_run.bat
exit /b
:missing
echo Folder backend tidak lengkap. Pulihkan dari repositori kelompok.
pause
exit /b 1
