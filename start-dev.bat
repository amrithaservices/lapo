@echo off
REM Windows batch script to start all three projects for local development

echo ========================================
echo Election Cart - Local Development Setup
echo ========================================
echo.

REM Check if projects exist
if not exist "electioncart_backend" (
    echo ERROR: electioncart_backend folder not found!
    pause
    exit /b 1
)

if not exist "electioncart_frontend" (
    echo ERROR: electioncart_frontend folder not found!
    pause
    exit /b 1
)

if not exist "electioncart_admin" (
    echo ERROR: electioncart_admin folder not found!
    pause
    exit /b 1
)

echo Starting all services...
echo.

REM Start Backend (Django)
echo [1/3] Starting Backend (Django) on port 8000...
start "Backend - Django" cmd /k "cd electioncart_backend && venv\Scripts\activate && python manage.py runserver"
timeout /t 3 /nobreak >nul

REM Start Frontend (Next.js)
echo [2/3] Starting Frontend (Next.js) on port 3000...
start "Frontend - Next.js" cmd /k "cd electioncart_frontend && npm run dev"
timeout /t 3 /nobreak >nul

REM Start Admin (React + Vite)
echo [3/3] Starting Admin (React + Vite) on port 5174...
start "Admin - React" cmd /k "cd electioncart_admin && npm run dev"

echo.
echo ========================================
echo All services started!
echo ========================================
echo.
echo Backend:  http://localhost:8000
echo Frontend: http://localhost:3000
echo Admin:    http://localhost:5174
echo.
echo Press any key to close this window...
echo (Services will continue running in separate windows)
pause >nul
