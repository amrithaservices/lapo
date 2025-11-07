# Push to New Repository - Step by Step Guide

## ⚠️ Important Security Warning

Your `.env` files contain sensitive information:
- Database credentials
- API keys (Cloudinary, Razorpay)
- Secret keys

**Before pushing to a public repository:**
1. Remove sensitive values from `.env` files
2. Use environment variables or secrets management
3. Or make the repository private

## 📋 Steps to Push to New Repo

### 1. Check Current Status
```bash
# Run this to see what will be included
check-files.bat
```

### 2. Prepare Repository
```bash
# This will:
# - Remove .git folders from subfolders
# - Create new .gitignore
# - Initialize new git repo
# - Stage all files
prepare-new-repo.bat
```

### 3. Review Staged Files
```bash
# Check what will be committed
git status

# See the actual files
git ls-files
```

### 4. Make First Commit
```bash
git commit -m "Initial commit: Election Cart monorepo with backend, frontend, and admin"
```

### 5. Create New Repository on GitHub

1. Go to https://github.com/new
2. Create a new repository (e.g., `election-cart`)
3. **Choose Private** if you're including .env files
4. Don't initialize with README (we already have one)

### 6. Add Remote and Push
```bash
# Add your new repository as remote
git remote add origin https://github.com/YOUR_USERNAME/election-cart.git

# Push to main branch
git branch -M main
git push -u origin main
```

## 🔒 Securing Your Repository (Recommended)

### Option 1: Remove Sensitive Data Before Push

1. **Edit .env files** to remove sensitive values:
   ```env
   # Instead of actual values, use placeholders
   DJANGO_SECRET_KEY=your-secret-key-here
   CLOUDINARY_API_KEY=your-api-key-here
   RAZORPAY_KEY_ID=your-razorpay-key-here
   ```

2. **Uncomment .env exclusions** in `.gitignore`:
   ```gitignore
   # Uncomment these lines:
   .env
   .env.local
   .env.*.local
   electioncart_backend/.env
   electioncart_frontend/.env.local
   electioncart_admin/.env
   ```

3. **Commit the changes**:
   ```bash
   git add .gitignore
   git add electioncart_backend/.env
   git add electioncart_frontend/.env.local
   git add electioncart_admin/.env
   git commit -m "Secure: Remove sensitive data from .env files"
   ```

### Option 2: Use GitHub Secrets (for CI/CD)

If you're using GitHub Actions:
1. Go to repository Settings → Secrets and variables → Actions
2. Add secrets for each environment variable
3. Reference them in your workflows

### Option 3: Make Repository Private

1. Go to repository Settings
2. Scroll to "Danger Zone"
3. Click "Change visibility" → "Make private"

## 📝 After Pushing

### Update Documentation

1. Update README.md with your actual repository URL
2. Update any deployment guides with your repo URL
3. Add any team-specific instructions

### Setup Branch Protection (Optional)

1. Go to Settings → Branches
2. Add rule for `main` branch
3. Enable:
   - Require pull request reviews
   - Require status checks to pass
   - Require branches to be up to date

### Clone on Other Machines

```bash
git clone https://github.com/YOUR_USERNAME/election-cart.git
cd election-cart

# Follow QUICK_START.md for setup
```

## 🆘 Troubleshooting

### If you accidentally pushed sensitive data:

1. **Immediately rotate all secrets**:
   - Generate new Django secret key
   - Regenerate API keys (Cloudinary, Razorpay)
   - Update database passwords

2. **Remove from git history**:
   ```bash
   # Use git filter-branch or BFG Repo-Cleaner
   # See: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/removing-sensitive-data-from-a-repository
   ```

3. **Force push cleaned history**:
   ```bash
   git push --force origin main
   ```

### If you need to start over:

```bash
# Remove git folder
rmdir /s /q .git

# Run prepare script again
prepare-new-repo.bat
```

## ✅ Verification Checklist

- [ ] Checked files with `check-files.bat`
- [ ] Reviewed `.gitignore` excludes `.kiro` and `.vscode`
- [ ] Removed or secured sensitive data in `.env` files
- [ ] Created new GitHub repository
- [ ] Pushed code successfully
- [ ] Verified repository visibility (public/private)
- [ ] Updated README with correct repository URL
- [ ] Tested cloning on another machine (optional)

## 🎉 Success!

Your monorepo is now ready! Team members can clone and follow the QUICK_START.md guide to get started.
