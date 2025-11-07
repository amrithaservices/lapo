#!/bin/bash

# Script to create .env files from examples for all projects

echo "========================================"
echo "Creating .env files from examples"
echo "========================================"
echo ""

# Backend
if [ -f "electioncart_backend/.env.example" ]; then
    if [ ! -f "electioncart_backend/.env" ]; then
        cp "electioncart_backend/.env.example" "electioncart_backend/.env"
        echo "[✓] Created electioncart_backend/.env"
    else
        echo "[!] electioncart_backend/.env already exists - skipping"
    fi
else
    echo "[X] electioncart_backend/.env.example not found"
fi

# Frontend
if [ -f "electioncart_frontend/.env.example" ]; then
    if [ ! -f "electioncart_frontend/.env.local" ]; then
        cp "electioncart_frontend/.env.example" "electioncart_frontend/.env.local"
        echo "[✓] Created electioncart_frontend/.env.local"
    else
        echo "[!] electioncart_frontend/.env.local already exists - skipping"
    fi
else
    echo "[X] electioncart_frontend/.env.example not found"
fi

# Admin
if [ -f "electioncart_admin/.env.example" ]; then
    if [ ! -f "electioncart_admin/.env" ]; then
        cp "electioncart_admin/.env.example" "electioncart_admin/.env"
        echo "[✓] Created electioncart_admin/.env"
    else
        echo "[!] electioncart_admin/.env already exists - skipping"
    fi
else
    echo "[X] electioncart_admin/.env.example not found"
fi

echo ""
echo "========================================"
echo "Done!"
echo "========================================"
echo ""
echo "IMPORTANT: Edit the .env files with your actual credentials:"
echo "- Backend:  electioncart_backend/.env"
echo "- Frontend: electioncart_frontend/.env.local"
echo "- Admin:    electioncart_admin/.env"
echo ""
echo "See LOCAL_DEVELOPMENT_SETUP.md for configuration details."
echo ""
