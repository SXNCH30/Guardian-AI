# 🛡 GUARDIAN — Missing Person Alert System

AI-powered real-time face recognition system to detect missing persons.

---

## 📁 Project Structure

```
missing-person-alert/
├── app.py               ← Main Flask backend
├── requirements.txt     ← Python dependencies
├── setup.sh             ← Linux/Mac auto setup
├── setup_windows.bat    ← Windows auto setup
├── database/            ← SQLite DB + face encodings (auto-created)
├── known_faces/         ← Stored face photos (auto-created)
└── templates/
    └── index.html       ← Full web UI
```

---

## ⚙️ Installation (Step-by-Step)

### Prerequisites
- Python 3.9 or higher
- Webcam (for live scanning)
- 4GB+ RAM (dlib requires it)

---

### 🐧 Linux / Ubuntu

```bash
# Step 1: Install system packages
sudo apt-get update
sudo apt-get install -y cmake build-essential python3-pip python3-venv \
    libopenblas-dev liblapack-dev libx11-dev

# Step 2: Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Step 3: Install packages
pip install --upgrade pip
pip install cmake
pip install dlib
pip install face_recognition flask flask-cors opencv-python numpy Pillow

# Step 4: Run
python app.py
```

---

### 🍎 macOS

```bash
# Step 1: Install Homebrew (if not already)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Step 2: Install cmake
brew install cmake

# Step 3: Create virtual environment
python3 -m venv venv
source venv/bin/activate

# Step 4: Install packages
pip install --upgrade pip
pip install cmake dlib face_recognition
pip install flask flask-cors opencv-python numpy Pillow

# Step 5: Run
python app.py
```

---

### 🪟 Windows

**Option A — Auto setup:**
```
Double-click setup_windows.bat
Then run: python app.py
```

**Option B — Manual:**
```cmd
:: Install Visual Studio Build Tools first from:
:: https://visualstudio.microsoft.com/visual-cpp-build-tools/

python -m venv venv
venv\Scripts\activate

pip install cmake
pip install dlib
pip install face_recognition flask flask-cors opencv-python numpy Pillow

python app.py
```

> ⚠️ Windows Tip: If dlib fails, try installing the pre-built wheel:
> `pip install https://github.com/jloh02/dlib/releases/download/v19.22/dlib-19.22.99-cp310-cp310-win_amd64.whl`
> (Choose the right Python version file)

---

## 🚀 Running the System

```bash
# Activate environment
source venv/bin/activate    # Linux/Mac
venv\Scripts\activate       # Windows

# Start server
python app.py

# Output:
# 🚨 Missing Person Alert System Started!
# 🌐 Open: http://localhost:5000
```

Open your browser at **http://localhost:5000**

---

## 🎮 How to Use

### 1. Add Missing Persons
- Go to **"Add Person"** tab
- Enter name, age, last seen location, contact
- Upload a clear front-facing photo
- Click **Register to Database**

### 2. Live Scan (Webcam)
- Go to **"Live Scan"** tab
- Click **Start Camera**
- Point camera at a face
- Click **Capture & Scan**
- System shows match/no-match instantly

### 3. Upload Image Scan
- Go to **"Live Scan"** tab
- Switch to **Upload** mode
- Upload any photo (CCTV screenshot, etc.)
- Click **Scan Image**

### 4. View Alerts
- Go to **"Alert Log"** tab
- See all detections with confidence scores and timestamps

---

## 🏆 Hackathon Demo Script

1. "This is our missing persons database — currently 3 persons registered"
2. Open webcam
3. "We're now scanning live video..."
4. Point camera at a registered person
5. 🔴 MATCH DETECTED → alert flashes, sound plays, name shows
6. "Match confirmed — 87% confidence — alert logged automatically"

---

## ⚠️ Troubleshooting

| Problem | Solution |
|---------|----------|
| `dlib install fails` | Install cmake first: `pip install cmake` |
| Camera not working | Allow browser camera permissions |
| No faces detected | Use better lighting, face the camera directly |
| Slow scanning | Normal — face_recognition loads model first time |
| Port in use | Change port in app.py: `port=5001` |

---

## 🌍 Social Impact

- Deployable in railway stations, malls, airports
- Can alert law enforcement automatically
- Works with any CCTV snapshot
- Reduces search time from hours to seconds
