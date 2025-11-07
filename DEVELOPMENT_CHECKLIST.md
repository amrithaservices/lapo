# Development Setup Checklist

Use this checklist to ensure everything is properly configured for local development.

## Initial Setup

### Prerequisites
- [ ] Python 3.11+ installed
  ```bash
  python --version
  ```
- [ ] Node.js 18+ installed
  ```bash
  node --version
  ```
- [ ] npm installed
  ```bash
  npm --version
  ```
- [ ] Git installed
  ```bash
  git --version
  ```
- [ ] PostgreSQL installed (optional - can use SQLite)
  ```bash
  psql --version
  ```

### Project Structure
- [ ] All three project folders exist:
  - [ ] `electioncart_backend/`
  - [ ] `electioncart_frontend/`
  - [ ] `electioncart_admin/`

## Backend Setup (Django)

### Environment
- [ ] Virtual environment created
  ```bash
  cd electioncart_backend
  python -m venv venv
  ```
- [ ] Virtual environment activated
  ```bash
  venv\Scripts\activate  # Windows
  source venv/bin/activate  # Mac/Linux
  ```
- [ ] Dependencies installed
  ```bash
  pip install -r requirements.txt
  ```

### Configuration
- [ ] `.env` file created from `.env.example`
- [ ] `DJANGO_SECRET_KEY` set (generate new one)
- [ ] `DEBUG=True` for development
- [ ] `ALLOWED_HOSTS` includes `localhost,127.0.0.1`
- [ ] `CORS_ALLOWED_ORIGINS` includes frontend and admin URLs
- [ ] Database configured (PostgreSQL or SQLite)

### Database
- [ ] PostgreSQL database created (if using PostgreSQL)
  ```sql
  CREATE DATABASE election_cart;
  ```
- [ ] Migrations run
  ```bash
  python manage.py migrate
  ```
- [ ] Superuser created
  ```bash
  python manage.py createsuperuser
  ```

### Testing
- [ ] Development server starts without errors
  ```bash
  python manage.py runserver
  ```
- [ ] Health check endpoint works
  - Visit: http://localhost:8000/health/
  - Should return: `{"status": "healthy"}`
- [ ] Django admin accessible
  - Visit: http://localhost:8000/admin/
  - Can login with superuser credentials

## Frontend Setup (Next.js)

### Environment
- [ ] Dependencies installed
  ```bash
  cd electioncart_frontend
  npm install
  ```

### Configuration
- [ ] `.env.local` file created from `.env.example`
- [ ] `NEXT_PUBLIC_API_BASE_URL=http://localhost:8000`
- [ ] Razorpay key configured (optional)

### Testing
- [ ] Development server starts without errors
  ```bash
  npm run dev
  ```
- [ ] Homepage loads
  - Visit: http://localhost:3000
  - Should show Election Cart homepage
- [ ] No console errors in browser
- [ ] API connection works (check Network tab)

## Admin Setup (React + Vite)

### Environment
- [ ] Dependencies installed
  ```bash
  cd electioncart_admin
  npm install
  ```

### Configuration
- [ ] `.env` file created from `.env.example`
- [ ] `VITE_API_BASE_URL=http://localhost:8000`
- [ ] Firebase credentials configured (optional)

### Testing
- [ ] Development server starts without errors
  ```bash
  npm run dev
  ```
- [ ] Login page loads
  - Visit: http://localhost:5174
  - Should show admin login page
- [ ] No console errors in browser
- [ ] API connection works (check Network tab)

## External Services (Optional)

### Razorpay (Payment Gateway)
- [ ] Account created at https://razorpay.com/
- [ ] Test API keys obtained
- [ ] Keys added to backend `.env`
  - [ ] `RAZORPAY_KEY_ID`
  - [ ] `RAZORPAY_KEY_SECRET`
- [ ] Key added to frontend `.env.local`
  - [ ] `NEXT_PUBLIC_RAZORPAY_KEY_ID`

### Firebase (Authentication)
- [ ] Project created at https://console.firebase.google.com/
- [ ] Phone Authentication enabled
- [ ] Web app credentials obtained
- [ ] Credentials added to admin `.env`
  - [ ] `VITE_FIREBASE_API_KEY`
  - [ ] `VITE_FIREBASE_AUTH_DOMAIN`
  - [ ] `VITE_FIREBASE_PROJECT_ID`
  - [ ] `VITE_FIREBASE_STORAGE_BUCKET`
  - [ ] `VITE_FIREBASE_MESSAGING_SENDER_ID`
  - [ ] `VITE_FIREBASE_APP_ID`
- [ ] Service account key downloaded (for backend)
- [ ] Service account key saved as `firebase-credentials.json`
- [ ] Path added to backend `.env`
  - [ ] `FIREBASE_CREDENTIALS_PATH`

### Cloudinary (Image Storage)
- [ ] Account created at https://cloudinary.com/
- [ ] API credentials obtained
- [ ] Credentials added to backend `.env`
  - [ ] `CLOUDINARY_CLOUD_NAME`
  - [ ] `CLOUDINARY_API_KEY`
  - [ ] `CLOUDINARY_API_SECRET`

### Sentry (Error Tracking)
- [ ] Project created at https://sentry.io/ (optional)
- [ ] DSN obtained
- [ ] DSN added to backend `.env`
  - [ ] `SENTRY_DSN`

## Integration Testing

### Backend ↔ Frontend
- [ ] Frontend can fetch data from backend
- [ ] CORS is properly configured
- [ ] Authentication works
- [ ] API endpoints respond correctly

### Backend ↔ Admin
- [ ] Admin can fetch data from backend
- [ ] CORS is properly configured
- [ ] Authentication works
- [ ] Admin operations work (create, update, delete)

### Payment Flow (if Razorpay configured)
- [ ] Can initiate payment from frontend
- [ ] Payment gateway opens correctly
- [ ] Test payment succeeds
- [ ] Order status updates correctly

## Development Tools

### Code Quality
- [ ] Backend linting works
  ```bash
  cd electioncart_backend
  # Django doesn't have built-in linting, but you can add flake8
  ```
- [ ] Frontend linting works
  ```bash
  cd electioncart_frontend
  npm run lint
  ```
- [ ] Admin linting works
  ```bash
  cd electioncart_admin
  npm run lint
  ```

### Testing
- [ ] Backend tests run
  ```bash
  cd electioncart_backend
  python manage.py test
  ```
- [ ] Frontend builds successfully
  ```bash
  cd electioncart_frontend
  npm run build
  ```
- [ ] Admin builds successfully
  ```bash
  cd electioncart_admin
  npm run build
  ```

## Git Setup

### Repository
- [ ] Git initialized in each project
- [ ] `.gitignore` files present
- [ ] `.env` files are in `.gitignore`
- [ ] Initial commit made

### Branches
- [ ] Main/master branch exists
- [ ] Development branch created (optional)
- [ ] Feature branch workflow understood

## Documentation

### Project Understanding
- [ ] Read [LOCAL_DEVELOPMENT_SETUP.md](./LOCAL_DEVELOPMENT_SETUP.md)
- [ ] Read [QUICK_START.md](./QUICK_START.md)
- [ ] Read backend README
- [ ] Read frontend README
- [ ] Read admin README

### API Documentation
- [ ] Backend API endpoints documented
- [ ] Authentication flow understood
- [ ] Data models understood

## Startup Scripts

### Automated Startup
- [ ] `setup-env-files.bat` or `.sh` works
- [ ] `start-dev.bat` or `.sh` works
- [ ] All services start correctly

### Manual Startup
- [ ] Can start backend manually
- [ ] Can start frontend manually
- [ ] Can start admin manually

## Common Issues Resolved

- [ ] No "Module not found" errors
- [ ] No database connection errors
- [ ] No CORS errors
- [ ] No port conflict errors
- [ ] All services accessible via browser

## Ready for Development! ✅

Once all items are checked, you're ready to start developing!

### Next Steps:
1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Commit and push
5. Create pull request

## Quick Reference

### Start All Services
```bash
# Windows
start-dev.bat

# Mac/Linux
./start-dev.sh
```

### Access Points
- Backend API: http://localhost:8000
- Frontend: http://localhost:3000
- Admin: http://localhost:5174
- Django Admin: http://localhost:8000/admin/

### Stop Services
- Press `Ctrl+C` in each terminal
- Or close the terminal windows

## Need Help?

If any checklist item fails:
1. Review the error message
2. Check [LOCAL_DEVELOPMENT_SETUP.md](./LOCAL_DEVELOPMENT_SETUP.md)
3. Check project-specific README
4. Search for the error online
5. Ask team for help

---

**Last Updated:** November 7, 2024
**Version:** 1.0
