# Quick Start Guide - Local Development

Get all three Election Cart projects running in under 10 minutes!

## Prerequisites Check

Before starting, ensure you have:
- [ ] Python 3.11+ installed
- [ ] Node.js 18+ installed
- [ ] PostgreSQL 14+ installed (or use SQLite)
- [ ] Git installed

## Step-by-Step Setup

### Step 1: Setup Environment Files (1 minute)

Run the setup script to create `.env` files:

**Windows:**
```bash
setup-env-files.bat
```

**Mac/Linux:**
```bash
chmod +x setup-env-files.sh
./setup-env-files.sh
```

### Step 2: Configure Backend (2 minutes)

Edit `electioncart_backend/.env`:

```env
# Minimum required settings for local development
DJANGO_SECRET_KEY=django-insecure-local-dev-key-change-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Use SQLite (no PostgreSQL needed)
# Just comment out or remove DB_* variables

# CORS - Allow frontend and admin
CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5174

# Optional: Add Razorpay test keys later
RAZORPAY_KEY_ID=
RAZORPAY_KEY_SECRET=
```

### Step 3: Setup Backend (3 minutes)

```bash
cd electioncart_backend

# Create virtual environment
python -m venv venv

# Activate it
venv\Scripts\activate  # Windows
# source venv/bin/activate  # Mac/Linux

# Install dependencies
pip install -r requirements.txt

# Run migrations
python manage.py migrate

# Create admin user
python manage.py createsuperuser
# Username: admin
# Email: admin@example.com
# Password: admin123 (or your choice)

# Go back to root
cd ..
```

### Step 4: Setup Frontend (2 minutes)

```bash
cd electioncart_frontend

# Install dependencies
npm install

# Edit .env.local (already created by script)
# Just verify NEXT_PUBLIC_API_BASE_URL=http://localhost:8000

# Go back to root
cd ..
```

### Step 5: Setup Admin (2 minutes)

```bash
cd electioncart_admin

# Install dependencies
npm install

# Edit .env (already created by script)
# Just verify VITE_API_BASE_URL=http://localhost:8000

# Go back to root
cd ..
```

### Step 6: Start All Services

**Option A: Automatic (Recommended)**

**Windows:**
```bash
start-dev.bat
```

**Mac/Linux:**
```bash
chmod +x start-dev.sh
./start-dev.sh
```

**Option B: Manual (3 separate terminals)**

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

## Verify Everything Works

1. **Backend API**: http://localhost:8000/health/
   - Should show: `{"status": "healthy"}`

2. **Frontend**: http://localhost:3000
   - Should show the Election Cart homepage

3. **Admin Panel**: http://localhost:5174
   - Should show the admin login page

4. **Django Admin**: http://localhost:8000/admin/
   - Login with superuser credentials

## What's Running?

| Service | URL | Port | Purpose |
|---------|-----|------|---------|
| Backend API | http://localhost:8000 | 8000 | Django REST API |
| Frontend | http://localhost:3000 | 3000 | User-facing website |
| Admin Panel | http://localhost:5174 | 5174 | Admin dashboard |
| Django Admin | http://localhost:8000/admin/ | 8000 | Django admin interface |

## Next Steps

### 1. Configure External Services (Optional)

You can add these later as needed:

**Razorpay (for payments):**
1. Sign up at https://razorpay.com/
2. Get test API keys
3. Add to backend and frontend `.env` files

**Firebase (for admin authentication):**
1. Create project at https://console.firebase.google.com/
2. Enable Phone Authentication
3. Add credentials to admin `.env` file

**Cloudinary (for image uploads):**
1. Sign up at https://cloudinary.com/
2. Get API credentials
3. Add to backend `.env` file

### 2. Create Test Data

```bash
cd electioncart_backend
python manage.py shell
```

```python
# Create test products, packages, etc.
# See backend documentation for examples
```

### 3. Start Developing!

- Backend code: `electioncart_backend/`
- Frontend code: `electioncart_frontend/src/`
- Admin code: `electioncart_admin/src/`

All projects have hot-reload enabled - changes will reflect automatically!

## Common Issues

### Backend won't start

**Error: "No module named 'django'"**
```bash
# Make sure virtual environment is activated
cd electioncart_backend
venv\Scripts\activate
pip install -r requirements.txt
```

**Error: "Database connection failed"**
```bash
# Use SQLite instead - remove DB_* variables from .env
# Or install PostgreSQL and create database
```

### Frontend won't start

**Error: "Module not found"**
```bash
cd electioncart_frontend
rm -rf node_modules
npm install
```

### Admin won't start

**Error: "Module not found"**
```bash
cd electioncart_admin
rm -rf node_modules
npm install
```

### Port already in use

**Backend (port 8000):**
```bash
python manage.py runserver 8001
# Update frontend/admin .env files to use port 8001
```

**Frontend (port 3000):**
```bash
# Next.js will automatically use next available port
```

**Admin (port 5174):**
```bash
npm run dev -- --port 5175
```

## Minimal Configuration (No External Services)

You can run everything locally without external services:

**Backend `.env`:**
```env
DJANGO_SECRET_KEY=local-dev-key
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5174
# No DB settings = SQLite
# No Razorpay = payments disabled
# No Firebase = basic auth only
# No Cloudinary = local file storage
```

**Frontend `.env.local`:**
```env
NEXT_PUBLIC_API_BASE_URL=http://localhost:8000
# No Razorpay = payments disabled
```

**Admin `.env`:**
```env
VITE_API_BASE_URL=http://localhost:8000
# No Firebase = need to configure later for auth
```

## Development Workflow

1. Make changes to code
2. Save file (hot-reload will update automatically)
3. Test in browser
4. Commit changes with Git

## Useful Commands

```bash
# Backend
cd electioncart_backend
python manage.py makemigrations  # Create migrations
python manage.py migrate         # Apply migrations
python manage.py createsuperuser # Create admin user
python manage.py test           # Run tests

# Frontend
cd electioncart_frontend
npm run build    # Build for production
npm run lint     # Check code quality

# Admin
cd electioncart_admin
npm run build    # Build for production
npm run lint     # Check code quality
```

## Getting Help

1. Check [LOCAL_DEVELOPMENT_SETUP.md](./LOCAL_DEVELOPMENT_SETUP.md) for detailed guide
2. Review project-specific README files
3. Check error messages carefully
4. Search online for similar issues

## Success! 🎉

You now have all three Election Cart projects running locally!

**What you can do:**
- Browse products on frontend
- Manage orders in admin panel
- Create/edit data in Django admin
- Develop new features
- Test integrations

Happy coding! 🚀  