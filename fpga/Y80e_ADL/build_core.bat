@echo off
setlocal
rem Regenerate only after editing the canonical files under core_src.
where py >nul 2>&1
if errorlevel 1 goto try_python
py -3 "%~dp0build_core.py" --write
exit /b %errorlevel%
:try_python
where python >nul 2>&1
if errorlevel 1 goto no_python
python "%~dp0build_core.py" --write
exit /b %errorlevel%
:no_python
echo ERROR: Install Python 3 or run build_core.py using your Python 3 executable.
exit /b 1
