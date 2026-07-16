@echo off
echo ============================================
echo   DIP Diet AI Assistant - Startup
echo ============================================
echo.

cd /d "%~dp0backend"

if not exist venv (
    echo [1/3] Creating Python virtual environment...
    python -m venv venv
    echo Done!
)

echo [2/3] Activating virtual environment...
call venv\Scripts\activate.bat

if not exist ".env" (
    echo [*] Creating .env from template...
    copy .env.example .env
    echo [!] Please edit backend\.env and add your OPENAI_API_KEY
    echo [!] The app works without it using built-in DIP Diet knowledge.
)

echo [3/3] Installing dependencies...
pip install -r requirements.txt --quiet

echo.
echo ============================================
echo   Starting DIP Diet AI Server...
echo   API: http://127.0.0.1:8000
echo   Docs: http://127.0.0.1:8000/docs
echo.
echo   Open frontend\pages\dashboard.html
echo   OR use: python -m http.server 5500
echo ============================================
echo.

uvicorn main:app --reload --host 0.0.0.0 --port 8000
