@echo off
REM Script to check what files will be included in the new repo

echo ========================================
echo Checking files to be included
echo ========================================
echo.

echo Checking for .git folders (should be removed):
echo.
if exist "electioncart_backend\.git" (
    echo [X] electioncart_backend\.git EXISTS - will be removed
) else (
    echo [OK] electioncart_backend\.git - not found
)

if exist "electioncart_frontend\.git" (
    echo [X] electioncart_frontend\.git EXISTS - will be removed
) else (
    echo [OK] electioncart_frontend\.git - not found
)

if exist "electioncart_admin\.git" (
    echo [X] electioncart_admin\.git EXISTS - will be removed
) else (
    echo [OK] electioncart_admin\.git - not found
)

echo.
echo Checking for .env files (will be included):
echo.
if exist "electioncart_backend\.env" (
    echo [OK] electioncart_backend\.env - found
) else (
    echo [!] electioncart_backend\.env - NOT FOUND
)

if exist "electioncart_frontend\.env.local" (
    echo [OK] electioncart_frontend\.env.local - found
) else (
    echo [!] electioncart_frontend\.env.local - NOT FOUND
)

if exist "electioncart_admin\.env" (
    echo [OK] electioncart_admin\.env - found
) else (
    echo [!] electioncart_admin\.env - NOT FOUND
)

echo.
echo Checking for folders to exclude:
echo.
if exist ".kiro" (
    echo [!] .kiro folder exists - will be excluded by .gitignore
) else (
    echo [OK] .kiro - not found
)

if exist ".vscode" (
    echo [!] .vscode folder exists - will be excluded by .gitignore
) else (
    echo [OK] .vscode - not found
)

echo.
echo Checking for node_modules (should be excluded):
echo.
if exist "electioncart_frontend\node_modules" (
    echo [!] electioncart_frontend\node_modules - will be excluded by .gitignore
) else (
    echo [OK] electioncart_frontend\node_modules - not found
)

if exist "electioncart_admin\node_modules" (
    echo [!] electioncart_admin\node_modules - will be excluded by .gitignore
) else (
    echo [OK] electioncart_admin\node_modules - not found
)

echo.
echo Checking for Python venv (should be excluded):
echo.
if exist "electioncart_backend\venv" (
    echo [!] electioncart_backend\venv - will be excluded by .gitignore
) else (
    echo [OK] electioncart_backend\venv - not found
)

echo.
echo ========================================
echo Summary
echo ========================================
echo.
echo The following will be INCLUDED:
echo - All source code files
echo - .env files (WARNING: contains sensitive data!)
echo - Configuration files
echo - Documentation
echo.
echo The following will be EXCLUDED:
echo - .git folders (removed by script)
echo - .kiro/ and .vscode/ folders
echo - node_modules/
echo - venv/
echo - __pycache__/
echo - build artifacts
echo.
pause
