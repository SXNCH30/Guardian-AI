@echo off
echo.
echo ==========================================
echo    GUARDIAN Setup Script (Windows)
echo    Missing Person Alert System
echo ==========================================
echo.

:: Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found.
    echo Please install Python 3.9+ from https://python.org
    pause
    exit /b
)

echo Python found. Creating virtual environment...
python -m venv venv
call venv\Scripts\activate.bat

echo.
echo Installing packages (may take 5-10 minutes)...
pip install --upgrade pip
pip install cmake
pip install dlib
pip install face_recognition
pip install flask flask-cors opencv-python numpy Pillow

echo.
echo ==========================================
echo    Setup complete!
echo    Run: python app.py
echo    Then open: http://localhost:5000
echo ==========================================
pause
