@echo off
setlocal
cd /d "%~dp0"
echo WaterIQ Bangladesh Intelligence v4.0
echo Open http://127.0.0.1:8000/ in your browser
echo Press Ctrl+C here to stop the local server.
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 -m http.server 8000 --bind 127.0.0.1 --directory dist
) else (
  where python >nul 2>nul
  if errorlevel 1 (
    echo Python 3 was not found. Install it or follow XAMPP instructions in README.md.
    pause
    exit /b 1
  )
  python -m http.server 8000 --bind 127.0.0.1 --directory dist
)
