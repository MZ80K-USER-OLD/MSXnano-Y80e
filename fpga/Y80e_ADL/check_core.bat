@echo off
setlocal
rem Verify without overwriting the Gowin input.
where py >nul 2>&1
if errorlevel 1 goto try_python
py -3 "%~dp0build_core.py" --check %*
exit /b %errorlevel%
:try_python
where python >nul 2>&1
if errorlevel 1 goto no_python
python "%~dp0build_core.py" --check %*
exit /b %errorlevel%
:no_python
echo ERROR: Install Python 3 or run build_core.py using your Python 3 executable.
exit /b 1
