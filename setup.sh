#!/bin/bash
# GUARDIAN Setup Script — Missing Person Alert System
# Run: bash setup.sh

echo ""
echo "██████████████████████████████████████████"
echo "    GUARDIAN — Setup Script"
echo "    Missing Person Alert System"
echo "██████████████████████████████████████████"
echo ""

# ── Python check ──
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found. Please install Python 3.9+"
    exit 1
fi
echo "✅ Python found: $(python3 --version)"

# ── Install system deps (Ubuntu/Debian) ──
echo ""
echo "📦 Installing system dependencies (requires sudo)..."
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    sudo apt-get update -q
    sudo apt-get install -y cmake build-essential libopenblas-dev liblapack-dev \
        libx11-dev libgtk-3-dev python3-dev python3-pip python3-venv \
        libboost-python-dev libboost-thread-dev
elif [[ "$OSTYPE" == "darwin"* ]]; then
    echo "macOS detected. Make sure Xcode command line tools are installed."
    echo "If not, run: xcode-select --install"
fi

# ── Virtual environment ──
echo ""
echo "🐍 Creating virtual environment..."
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip -q

# ── Install Python packages ──
echo ""
echo "📥 Installing Python packages (this may take 5-10 mins for dlib/face_recognition)..."
pip install cmake
pip install dlib
pip install face_recognition
pip install flask flask-cors opencv-python numpy Pillow

echo ""
echo "✅ All dependencies installed!"
echo ""
echo "🚀 To run the system:"
echo "   source venv/bin/activate"
echo "   python app.py"
echo ""
echo "🌐 Then open: http://localhost:5000"
