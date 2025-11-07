# Troubleshooting Guide

Common issues and solutions for local development setup.

## Table of Contents

- [Backend Issues](#backend-issues)
- [Frontend Issues](#frontend-issues)
- [Admin Issues](#admin-issues)
- [Database Issues](#database-issues)
- [CORS Issues](#cors-issues)
- [Port Conflicts](#port-conflicts)
- [External Services](#external-services)
- [General Issues](#general-issues)

---

## Backend Issues

### Issue: ModuleNotFoundError

**Error:**
```
ModuleNotFoundError: No module named 'django'
```

**Solution:**
```bash
cd electioncart_backend

# Make sure virtual environment is activated
venv\Scripts\activate  # Windows
source venv/bin/activate  # Mac/Linux

# Reinstall dependencies
pip install -r requirements.txt
```

### Issue: Django Secret Key Error

**Error:**
```
django.core.exceptions.ImproperlyConfigured: The SECRET_KEY setting must not be empty.
```

**Solution:**
```bash
# Generate a new secret key
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"

# Add to electioncart_backend/.env
DJANGO_SECRET_KEY=your-generated-key-here
```

### Issue: Migration Errors

**Error:**
```
django.db.migrations.exceptions.InconsistentMigrationHistory
```

**Solution:**
```bash
# Delete database and start fresh
# For SQLite:
del db.sqlite3

# For PostgreSQL:
# DROP DATABASE election_cart;
# CREATE DATABASE election_cart;

# Run migrations again
python manage.py migrate
python manage.py createsuperuser
```

### Issue: Port 8000 Already in Use

**Error:**
```
Error: That port is already in use.
```

**Solution:**
```bash
# Option 1: Use different port
python manage.py runserver 8001

# Update frontend and admin .env files:
# NEXT_PUBLIC_API_BASE_URL=http://localhost:8001
# VITE_API_BASE_URL=http://localhost:8001

# Option 2: Kill process using port 8000
# Windows:
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Mac/Linux:
lsof -ti:8000 | xargs kill -9
```

### Issue: Static Files Not Loading

**Error:**
```
GET /static/... 404 (Not Found)
```

**Solution:**
```bash
# Collect static files
python manage.py collectstatic --noinput

# Make sure DEBUG=True in development
# Or configure WhiteNoise properly
```

---

## Frontend Issues

### Issue: Module Not Found

**Error:**
```
Module not found: Can't resolve 'react'
```

**Solution:**
```bash
cd electioncart_frontend

# Delete node_modules and package-lock.json
rmdir /s /q node_modules  # Windows
rm -rf node_modules  # Mac/Linux
del package-lock.json  # Windows
rm package-lock.json  # Mac/Linux

# Reinstall
npm install
```

### Issue: API Connection Failed

**Error:**
```
Network Error / Failed to fetch
```

**Solution:**
1. Check backend is running on port 8000
2. Verify `.env.local`:
   ```env
   NEXT_PUBLIC_API_BASE_URL=http://localhost:8000
   ```
3. Check CORS settings in backend `.env`:
   ```env
   CORS_ALLOWED_ORIGINS=http://localhost:3000
   ```
4. Check browser console for CORS errors

### Issue: Build Errors

**Error:**
```
Error: Build failed
```

**Solution:**
```bash
# Clear Next.js cache
rmdir /s /q .next  # Windows
rm -rf .next  # Mac/Linux

# Rebuild
npm run build
```

### Issue: Environment Variables Not Working

**Error:**
```
process.env.NEXT_PUBLIC_API_BASE_URL is undefined
```

**Solution:**
1. Make sure file is named `.env.local` (not `.env`)
2. Restart development server after changing .env
3. Variables must start with `NEXT_PUBLIC_`
4. Don't use quotes around values

---

## Admin Issues

### Issue: Module Not Found

**Error:**
```
Module not found: Can't resolve 'react'
```

**Solution:**
```bash
cd electioncart_admin

# Delete node_modules
rmdir /s /q node_modules  # Windows
rm -rf node_modules  # Mac/Linux

# Reinstall
npm install
```

### Issue: Firebase Authentication Error

**Error:**
```
Firebase: Error (auth/invalid-api-key)
```

**Solution:**
1. Check Firebase credentials in `.env`
2. Verify Firebase project is created
3. Enable Phone Authentication in Firebase Console
4. Add localhost to authorized domains

### Issue: Vite Environment Variables Not Working

**Error:**
```
import.meta.env.VITE_API_BASE_URL is undefined
```

**Solution:**
1. Make sure file is named `.env` (not `.env.local`)
2. Restart development server after changing .env
3. Variables must start with `VITE_`
4. Don't use quotes around values

---

## Database Issues

### Issue: PostgreSQL Connection Failed

**Error:**
```
django.db.utils.OperationalError: could not connect to server
```

**Solution:**
```bash
# Check PostgreSQL is running
# Windows:
services.msc  # Look for PostgreSQL service

# Mac:
brew services list

# Linux:
sudo systemctl status postgresql

# Or use SQLite instead:
# Remove DB_* variables from backend .env
```

### Issue: Database Does Not Exist

**Error:**
```
django.db.utils.OperationalError: database "election_cart" does not exist
```

**Solution:**
```sql
-- Connect to PostgreSQL
psql -U postgres

-- Create database
CREATE DATABASE election_cart;

-- Exit
\q
```

### Issue: Authentication Failed

**Error:**
```
django.db.utils.OperationalError: FATAL: password authentication failed
```

**Solution:**
1. Check PostgreSQL password is correct
2. Update backend `.env`:
   ```env
   DB_PASSWORD=your_correct_password
   ```
3. Or reset PostgreSQL password

---

## CORS Issues

### Issue: CORS Policy Error

**Error:**
```
Access to fetch at 'http://localhost:8000/api/...' from origin 'http://localhost:3000' 
has been blocked by CORS policy
```

**Solution:**
1. Check backend `.env`:
   ```env
   CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5174
   ```
2. Make sure no trailing slashes
3. Restart backend server
4. Clear browser cache

### Issue: Credentials Not Allowed

**Error:**
```
The value of the 'Access-Control-Allow-Credentials' header in the response is '' 
which must be 'true' when the request's credentials mode is 'include'
```

**Solution:**
Backend `.env` should have:
```env
CORS_ALLOW_CREDENTIALS=True
```

---

## Port Conflicts

### Backend (Port 8000)

```bash
# Windows
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:8000 | xargs kill -9

# Or use different port
python manage.py runserver 8001
```

### Frontend (Port 3000)

```bash
# Next.js will automatically use next available port
# Or specify port:
npm run dev -- -p 3001
```

### Admin (Port 5174)

```bash
# Windows
netstat -ano | findstr :5174
taskkill /PID <PID> /F

# Mac/Linux
lsof -ti:5174 | xargs kill -9

# Or use different port
npm run dev -- --port 5175
```

---

## External Services

### Razorpay Issues

**Issue: Invalid API Key**

**Solution:**
1. Check you're using test keys (rzp_test_*)
2. Verify keys are correct in both backend and frontend
3. No spaces or quotes around keys

### Firebase Issues

**Issue: Invalid API Key**

**Solution:**
1. Check Firebase project exists
2. Verify all credentials are correct
3. Enable Phone Authentication
4. Add localhost to authorized domains

### Cloudinary Issues

**Issue: Upload Failed**

**Solution:**
1. Check credentials are correct
2. Verify account is active
3. Check upload preset settings
4. Or use local storage (remove Cloudinary credentials)

---

## General Issues

### Issue: Virtual Environment Not Activating

**Windows:**
```bash
# If you get execution policy error:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Then activate:
venv\Scripts\activate
```

**Mac/Linux:**
```bash
# Make sure script is executable
chmod +x venv/bin/activate

# Then activate:
source venv/bin/activate
```

### Issue: npm Install Fails

**Solution:**
```bash
# Clear npm cache
npm cache clean --force

# Delete package-lock.json
del package-lock.json  # Windows
rm package-lock.json  # Mac/Linux

# Try again
npm install
```

### Issue: Permission Denied

**Mac/Linux:**
```bash
# Use sudo for global packages
sudo npm install -g <package>

# Or fix npm permissions:
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH
```

### Issue: Python Version Mismatch

**Solution:**
```bash
# Check Python version
python --version

# Should be 3.11 or higher
# If not, install correct version and use:
python3.11 -m venv venv
```

### Issue: Node Version Mismatch

**Solution:**
```bash
# Check Node version
node --version

# Should be 18 or higher
# If not, install correct version or use nvm:
nvm install 18
nvm use 18
```

---

## Still Having Issues?

### Debug Checklist

1. [ ] All prerequisites installed (Python, Node, PostgreSQL)
2. [ ] Virtual environment activated (backend)
3. [ ] Dependencies installed (all projects)
4. [ ] .env files created and configured
5. [ ] Database created and migrated
6. [ ] No port conflicts
7. [ ] Backend running before frontend/admin
8. [ ] CORS properly configured
9. [ ] No typos in environment variables
10. [ ] Browser cache cleared

### Get Help

1. Check error message carefully
2. Search error message online
3. Review [LOCAL_DEVELOPMENT_SETUP.md](./LOCAL_DEVELOPMENT_SETUP.md)
4. Check project-specific README files
5. Review [DEVELOPMENT_CHECKLIST.md](./DEVELOPMENT_CHECKLIST.md)
6. Ask team for help

### Useful Commands

```bash
# Check what's running on a port
# Windows:
netstat -ano | findstr :<PORT>

# Mac/Linux:
lsof -i :<PORT>

# Check Python packages
pip list

# Check Node packages
npm list

# Check environment variables
# Windows:
set

# Mac/Linux:
printenv
```

---

**Last Updated:** November 7, 2024
