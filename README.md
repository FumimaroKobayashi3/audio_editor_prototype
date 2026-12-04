# Web Audio Editor (Nightcore & Daycore Maker)

A fullstack web application for creating Nightcore, Daycore, and slowed + reverb versions of audio tracks directly in the browser. Built with a Python (FastAPI) backend and a React + Vite frontend.

## Features
- Audio Upload: Upload local audio tracks (.wav, .mp3, .m4a, etc.) via a clean drag-and-drop interface (FileUploader).
- Real-Time Parameter Tuning: Adjust playback Speed, Pitch, Reverb Room size, and Reverb Wet mix (FileProcessing).
- Server-Side Audio Processing: Powered by Python (pydub, pedalboard) and FFmpeg (audio.py).
- In-Browser Preview: Listen to the processed track immediately via the built-in HTML5 audio player.

## Tech Stack
- Backend: Python 3.13, FastAPI, Uvicorn, Pydub, Pedalboard, FFmpeg
- Frontend: React, Vite, JavaScript (ES6+), CSS3
- DevOps: Docker / Podman (multi-stage build), Docker Compose

## Project Structure
audio_editor_prototype/
├── back/                  # Python FastAPI backend & audio processing
│   ├── main.py            # API routes & static frontend serving
│   ├── audio.py           # Speed, pitch, and reverb processing pipeline
│   └── requirements.txt
├── front/                 # React + Vite frontend
│   ├── src/
│   │   ├── components/    # FileUploader, FileProcessing, themes.css
│   │   └── App.jsx
│   └── package.json
├── Dockerfile             # Multi-stage build (Node + Python 3.13 + FFmpeg)
├── docker-compose.yml     # Single-command container orchestration
└── .dockerignore
## Getting Started

### Option 1: Run with Docker / Podman (Recommended)
No manual FFmpeg or dependency installation required.

1. Clone the repository:
  
   git clone https://github.com
   cd audio_editor_prototype
   
2. Build and start the container:
  
   docker compose up --build
   # Or using Podman:
   # podman compose up --build
   
3. Open the app in your browser at **http://localhost:8000**.

### Option 2: Manual Local Setup

Prerequisites: Python 3.13+, Node.js 18+, and FFmpeg installed on your system.

1. Backend:
  
   cd back
   python -m venv venv
   venv\Scripts\activate  # Linux/macOS: source venv/bin/activate
   pip install -r requirements.txt
   uvicorn main:var_app --reload
   
2. Frontend (for development):
  
   cd front
   npm install
   npm run dev