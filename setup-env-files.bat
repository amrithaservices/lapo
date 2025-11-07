@echo off
REM Script to create .env files from examples for all projects

echo ========================================
echo Creating .env files from examples
echo ========================================
echo.

REM Backend
if exist "electioncart_backend\.env.example" (
    if not exist "electioncart_backend\.env" (
        copy "electioncart_backend\.env.example" "electioncart_backend\.env"
        echo [✓] Created electioncart_backend\.env
    ) else (
        echo [!] electioncart_backend\.env already exists - skipping
    )
) else (
    echo [X] electioncart_backend\.env.example not found
)

REM Frontend
if exist "electioncart_frontend\.env.example" (
    if not exist "electioncart_frontend\.env.local" (
        copy "electioncart_frontend\.env.example" "electioncart_frontend\.env.local"
        echo [✓] Created electioncart_frontend\.env.local
    ) else (
        echo [!] electioncart_frontend\.env.local already exists - skipping
    )
) else (
    echo [X] electioncart_frontend\.env.example not found
)

REM Admin
if exist "electioncart_admin\.env.example" (
    if not exist "electioncart_admin\.env" (
        copy "electioncart_admin\.env.example" "electioncart_admin\.env"
        echo [✓] Created electioncart_admin\.env
    ) else (
        echo [!] electioncart_admin\.env already exists - skipping
    )
) else (
    echo [X] electioncart_admin\.env.example not found
)

echo.
echo ========================================
echo Done!
echo ========================================
echo.
echo IMPORTANT: Edit the .env files with your actual credentials:
echo - Backend:  electioncart_backend\.env
echo - Frontend: electioncart_frontend\.env.local
echo - Admin:    electioncart_admin\.env
echo.
echo See LOCAL_DEVELOPMENT_SETUP.md for configuration details.
echo.
pause
