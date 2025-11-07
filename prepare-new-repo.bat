@echo off
REM Script to prepare folders for new repository
REM Removes .git folders from subfolders but keeps all files including .env

echo ========================================
echo Preparing folders for new repository
echo ========================================
echo.

REM Remove .git folders from each subfolder
echo [1/3] Removing git from electioncart_backend...
if exist "electioncart_backend\.git" (
    rmdir /s /q "electioncart_backend\.git"
    echo   - Removed .git folder
)

echo [2/3] Removing git from electioncart_frontend...
if exist "electioncart_frontend\.git" (
    rmdir /s /q "electioncart_frontend\.git"
    echo   - Removed .git folder
)

echo [3/3] Removing git from electioncart_admin...
if exist "electioncart_admin\.git" (
    rmdir /s /q "electioncart_admin\.git"
    echo   - Removed .git folder
)

echo.
echo ========================================
echo Creating new .gitignore for monorepo
echo ========================================

REM Create a comprehensive .gitignore for the monorepo
(
echo # IDE and Editor folders
echo .kiro/
echo .vscode/
echo .idea/
echo *.swp
echo *.swo
echo *~
echo.
echo # Python
echo __pycache__/
echo *.py[cod]
echo *$py.class
echo *.so
echo .Python
echo build/
echo develop-eggs/
echo dist/
echo downloads/
echo eggs/
echo .eggs/
echo lib/
echo lib64/
echo parts/
echo sdist/
echo var/
echo wheels/
echo *.egg-info/
echo .installed.cfg
echo *.egg
echo venv/
echo ENV/
echo env/
echo.
echo # Django
echo *.log
echo local_settings.py
echo db.sqlite3
echo db.sqlite3-journal
echo media/
echo staticfiles/
echo.
echo # Node
echo node_modules/
echo npm-debug.log*
echo yarn-debug.log*
echo yarn-error.log*
echo .pnpm-debug.log*
echo.
echo # Next.js
echo .next/
echo out/
echo.
echo # Production
echo /build
echo.
echo # Misc
echo .DS_Store
echo *.pem
echo.
echo # Debug
echo npm-debug.log*
echo yarn-debug.log*
echo yarn-error.log*
echo.
echo # Local env files - KEEP .env.example but ignore actual .env
echo # Note: We're keeping .env files for now as requested
echo # Uncomment these lines when ready to exclude sensitive data:
echo # .env
echo # .env.local
echo # .env.*.local
echo # electioncart_backend/.env
echo # electioncart_frontend/.env.local
echo # electioncart_admin/.env
echo.
echo # Testing
echo coverage/
echo .nyc_output/
echo.
echo # Vercel
echo .vercel
) > .gitignore

echo   - Created .gitignore
echo.

echo ========================================
echo Initializing new git repository
echo ========================================

REM Initialize new git repo
git init
echo   - Initialized git repository

REM Add all files
git add .
echo   - Added all files

echo.
echo ========================================
echo Ready for first commit!
echo ========================================
echo.
echo Next steps:
echo 1. Review the files that will be committed: git status
echo 2. Make first commit: git commit -m "Initial commit: Election Cart monorepo"
echo 3. Create new repo on GitHub/GitLab
echo 4. Add remote: git remote add origin YOUR_REPO_URL
echo 5. Push: git push -u origin main
echo.
echo WARNING: .env files are currently included!
echo Before pushing to a public repo, consider:
echo 1. Removing sensitive data from .env files
echo 2. Uncommenting the .env exclusions in .gitignore
echo 3. Using environment variables or secrets management
echo.
pause
