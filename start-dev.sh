#!/bin/bash

# Mac/Linux shell script to start all three projects for local development

echo "========================================"
echo "Election Cart - Local Development Setup"
echo "========================================"
echo ""

# Check if projects exist
if [ ! -d "electioncart_backend" ]; then
    echo "ERROR: electioncart_backend folder not found!"
    exit 1
fi

if [ ! -d "electioncart_frontend" ]; then
    echo "ERROR: electioncart_frontend folder not found!"
    exit 1
fi

if [ ! -d "electioncart_admin" ]; then
    echo "ERROR: electioncart_admin folder not found!"
    exit 1
fi

echo "Starting all services..."
echo ""

# Function to start services in background
start_service() {
    local name=$1
    local dir=$2
    local command=$3
    
    echo "Starting $name..."
    cd "$dir"
    $command &
    cd ..
}

# Start Backend (Django)
echo "[1/3] Starting Backend (Django) on port 8000..."
cd electioncart_backend
source venv/bin/activate
python manage.py runserver &
BACKEND_PID=$!
cd ..
sleep 3

# Start Frontend (Next.js)
echo "[2/3] Starting Frontend (Next.js) on port 3000..."
cd electioncart_frontend
npm run dev &
FRONTEND_PID=$!
cd ..
sleep 3

# Start Admin (React + Vite)
echo "[3/3] Starting Admin (React + Vite) on port 5174..."
cd electioncart_admin
npm run dev &
ADMIN_PID=$!
cd ..

echo ""
echo "========================================"
echo "All services started!"
echo "========================================"
echo ""
echo "Backend:  http://localhost:8000"
echo "Frontend: http://localhost:3000"
echo "Admin:    http://localhost:5174"
echo ""
echo "Process IDs:"
echo "Backend:  $BACKEND_PID"
echo "Frontend: $FRONTEND_PID"
echo "Admin:    $ADMIN_PID"
echo ""
echo "Press Ctrl+C to stop all services..."

# Trap Ctrl+C and kill all processes
trap "echo ''; echo 'Stopping all services...'; kill $BACKEND_PID $FRONTEND_PID $ADMIN_PID 2>/dev/null; exit" INT

# Wait for all processes
wait
