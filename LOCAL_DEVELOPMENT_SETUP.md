# Local Development Setup Guide

Complete guide to set up all three Election Cart projects for local development.

## Overview

The Election Cart platform consists of three projects:
1. **Backend** (Django REST API) - Port 8000
2. **Frontend** (Next.js) - Port 3000
3. **Admin** (React + Vite) - Port 5174

## Prerequisites

Install the following on your system:

- **Python 3.11+** - [Download](https://www.python.org/downloads/)
- **Node.js 18+** - [Download](https://nodejs.org/)
- **PostgreSQL 14+** - [Download](https://www.postgresql.org/download/)
- **Git** - [Download](https://git-scm.com/downloads/)

Optional but recommended:
- **Redis** (for Celery tasks) - [Download](https://redis.io/download)

## Quick Start

### 1. Backend Setup (Django)

```bash
# Navigate to backend
cd electioncart_backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
copy .env.example .env

# Edit .env with your settings (see Backend Configuration below)

# Create database
# Open PostgreSQL and run:
# CREATE DATABASE election_cart;

# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Run development server
python manage.py runserver
```

Backend will be available at: http://localhost:8000

### 2. Frontend Setup (Next.js)

```bash
# Navigate to frontend
cd electioncart_frontend

# Install dependencies
npm install

# Create .env.local file
copy .env.example .env.local

# Edit .env.local with your settings (see Frontend Configuration below)

# Run development server
npm run dev
```

Frontend will be available at: http://localhost:3000

### 3. Admin Setup (React + Vite)

```bash
# Navigate to admin
cd electioncart_admin

# Install dependencies
npm install

# Create .env file
copy .env.example .env

# Edit .env with your settings (see Admin Configuration below)

# Run development server
npm run dev
```

Admin panel will be available at: http://localhost:5174

## Backend Configuration

Edit `electioncart_backend/.env`:

```env
# Django Settings
DJANGO_SECRET_KEY=your-secret-key-here-generate-new-one
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
DJANGO_ENVIRONMENT=development

# Database (PostgreSQL)
DB_NAME=election_cart
DB_USER=postgres
DB_PASSWORD=your_postgres_password
DB_HOST=localhost
DB_PORT=5432

# CORS (Allow frontend and admin)
CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5173,http://localhost:5174

# Firebase (Optional for now - can configure later)
FIREBASE_CREDENTIALS_PATH=

# Razorpay (Use test keys)
RAZORPAY_KEY_ID=rzp_test_YOUR_KEY_HERE
RAZORPAY_KEY_SECRET=YOUR_SECRET_HERE

# Cloudinary (Optional - for image uploads)
CLOUDINARY_CLOUD_NAME=
CLOUDINARY_API_KEY=
CLOUDINARY_API_SECRET=

# Sentry (Optional - for error tracking)
# SENTRY_DSN=
```

### Generate Django Secret Key

```bash
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

## Frontend Configuration

Edit `electioncart_frontend/.env.local`:

```env
# Backend API URL
NEXT_PUBLIC_API_BASE_URL=http://localhost:8000

# Razorpay Test Key (same as backend)
NEXT_PUBLIC_RAZORPAY_KEY_ID=rzp_test_YOUR_KEY_HERE
```

## Admin Configuration

Edit `electioncart_admin/.env`:

```env
# Backend API URL
VITE_API_BASE_URL=http://localhost:8000

# Firebase Configuration (for admin authentication)
VITE_FIREBASE_API_KEY=your_firebase_api_key_here
VITE_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
VITE_FIREBASE_PROJECT_ID=your-project-id
VITE_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
VITE_FIREBASE_MESSAGING_SENDER_ID=123456789012
VITE_FIREBASE_APP_ID=1:123456789012:web:abcdef123456789
```

## Database Setup

### Create PostgreSQL Database

```sql
-- Connect to PostgreSQL
psql -U postgres

-- Create database
CREATE DATABASE election_cart;

-- Create user (optional)
CREATE USER election_user WITH PASSWORD 'your_password';

-- Grant privileges
GRANT ALL PRIVILEGES ON DATABASE election_cart TO election_user;

-- Exit
\q
```

### Alternative: Use SQLite (No PostgreSQL needed)

If you don't want to install PostgreSQL, the backend will automatically use SQLite for local development. Just comment out or remove the database settings from `.env`:

```env
# Comment out these lines to use SQLite
# DB_NAME=election_cart
# DB_USER=postgres
# DB_PASSWORD=your_password
# DB_HOST=localhost
# DB_PORT=5432
```

## External Services Setup

### 1. Razorpay (Payment Gateway)

1. Sign up at https://razorpay.com/
2. Go to Settings → API Keys
3. Generate Test Keys
4. Copy Key ID and Secret to `.env` files

### 2. Firebase (Authentication)

1. Go to https://console.firebase.google.com/
2. Create a new project
3. Enable Phone Authentication
4. Get Web App credentials from Project Settings
5. Copy to admin `.env` file

For backend Firebase Admin SDK:
1. Go to Project Settings → Service Accounts
2. Generate new private key
3. Save as `firebase-credentials.json` in backend root
4. Update `FIREBASE_CREDENTIALS_PATH` in backend `.env`

### 3. Cloudinary (Image Storage - Optional)

1. Sign up at https://cloudinary.com/
2. Get credentials from Dashboard
3. Copy to backend `.env` file

## Running All Projects

### Option 1: Manual (3 terminals)

Terminal 1 - Backend:
```bash
cd electioncart_backend
venv\Scripts\activate
python manage.py runserver
```

Terminal 2 - Frontend:
```bash
cd electioncart_frontend
npm run dev
```

Terminal 3 - Admin:
```bash
cd electioncart_admin
npm run dev
```

### Option 2: Using Start Script (Recommended)

See `start-dev.bat` (Windows) or `start-dev.sh` (Mac/Linux)

## Testing the Setup

### 1. Test Backend API

Open http://localhost:8000/health/

You should see:
```json
{
  "status": "healthy",
  "timestamp": "2024-11-07T..."
}
```

### 2. Test Frontend

Open http://localhost:3000

You should see the Election Cart homepage.

### 3. Test Admin Panel

Open http://localhost:5174

You should see the admin login page.

### 4. Create Test Data

```bash
cd electioncart_backend
python manage.py createsuperuser

# Create test products (optional)
python manage.py shell
```

## Common Issues & Solutions

### Backend Issues

**Issue: ModuleNotFoundError**
```bash
# Make sure virtual environment is activated
venv\Scripts\activate
pip install -r requirements.txt
```

**Issue: Database connection error**
```bash
# Check PostgreSQL is running
# Or use SQLite by removing DB settings from .env
```

**Issue: Port 8000 already in use**
```bash
# Use different port
python manage.py runserver 8001
# Update frontend/admin .env files accordingly
```

### Frontend Issues

**Issue: Module not found**
```bash
# Delete node_modules and reinstall
rmdir /s /q node_modules
npm install
```

**Issue: Port 3000 already in use**
```bash
# Next.js will automatically use next available port
# Or specify port:
npm run dev -- -p 3001
```

### Admin Issues

**Issue: Firebase authentication error**
- Check Firebase credentials in `.env`
- Ensure Firebase project has Phone Auth enabled
- Check authorized domains in Firebase Console

**Issue: API connection error**
- Ensure backend is running on port 8000
- Check `VITE_API_BASE_URL` in `.env`
- Check CORS settings in backend

## Development Workflow

1. **Start Backend First** - Other apps depend on it
2. **Start Frontend/Admin** - Can run simultaneously
3. **Make Changes** - Hot reload is enabled for all projects
4. **Test Changes** - Use browser dev tools
5. **Commit Changes** - Use Git for version control

## Useful Commands

### Backend
```bash
# Create migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Run tests
python manage.py test

# Check deployment readiness
python manage.py check --deploy
```

### Frontend
```bash
# Build for production
npm run build

# Start production server
npm start

# Run linter
npm run lint
```

### Admin
```bash
# Build for production
npm run build

# Preview production build
npm run preview

# Run linter
npm run lint
```

## Next Steps

1. ✅ Set up all three projects
2. ✅ Configure external services (Razorpay, Firebase, Cloudinary)
3. ✅ Create test data
4. ✅ Test all features
5. 📚 Read project documentation
6. 🚀 Start development!

## Additional Resources

- [Backend README](./electioncart_backend/README.md)
- [Frontend README](./electioncart_frontend/README.md)
- [Admin README](./electioncart_admin/README.md)
- [Backend API Documentation](./electioncart_backend/docs/)
- [Deployment Guides](./DEPLOYMENT.md)

## Support

If you encounter issues:
1. Check this guide thoroughly
2. Review project-specific README files
3. Check error messages carefully
4. Search for similar issues online
5. Ask for help from the team

Happy coding! 🚀
