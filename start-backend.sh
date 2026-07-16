#!/bin/bash
echo "============================================"
echo "   DIP Diet AI Assistant - Startup"
echo "============================================"
echo ""

cd "$(dirname "$0")/backend"

if [ ! -d "venv" ]; then
    echo "[1/3] Creating Python virtual environment..."
    python3 -m venv venv
fi

echo "[2/3] Activating virtual environment..."
source venv/bin/activate

if [ ! -f ".env" ]; then
    echo "[*] Creating .env from template..."
    cp .env.example .env
    echo "[!] Please edit backend/.env and add your OPENAI_API_KEY"
fi

echo "[3/3] Installing dependencies..."
pip install -r requirements.txt --quiet

echo ""
echo "============================================"
echo "   Starting DIP Diet AI Server..."
echo "   API: http://127.0.0.1:8000"
echo "   Docs: http://127.0.0.1:8000/docs"
echo "============================================"
echo ""

uvicorn main:app --reload --host 0.0.0.0 --port 8000
