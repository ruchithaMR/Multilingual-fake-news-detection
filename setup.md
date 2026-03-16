# Project Setup Guide (New Laptop)

This guide helps you set up and run the Fake News Detection System from scratch.

## 1. Prerequisites

Install these first:

- Git
- Python 3.10+ (3.10 recommended)
- Node.js 18+ and npm
- Tesseract OCR

Optional (only if needed):

- MongoDB Atlas account/URI
- Gemini or OpenAI API key
- Ollama (local LLM fallback)

## 1.1 Install Ollama (Recommended for Local LLM Fallback)

If you want the project to work even when cloud LLM APIs are unavailable, install Ollama.

### Windows installation (Command Prompt / PowerShell only)

Run this command:

```powershell
winget install -e --id Ollama.Ollama
```

Then verify installation:

```powershell
ollama --version
```

### Start Ollama service

In most cases Ollama starts automatically after install.

To verify service is running:

```powershell
ollama list
```

If this command works, service is active.

### Pull the models used by this project

```powershell
ollama pull qwen2.5:3b
ollama pull gemma3:1b
```

These match current backend defaults:

- `OLLAMA_MODEL=qwen2.5:3b`
- `OLLAMA_VISION_MODEL=gemma3:1b`

### Quick test (optional)

```powershell
ollama run qwen2.5:3b "Say hello in one line"
```

If you get a response, Ollama is ready.

### Backend `.env` values for Ollama

Use these in `backend/.env`:

```env
OLLAMA_BASE_URL=http://localhost:11434
OLLAMA_MODEL=qwen2.5:3b
OLLAMA_VISION_MODEL=gemma3:1b
LLM_PROVIDER=auto
```

Notes:

- Keep `LLM_PROVIDER=auto` so backend can use Gemini/OpenAI first and fallback to Ollama.
- If you want Ollama only, set `LLM_PROVIDER=ollama`.
- If `11434` port is blocked by another service, free the port or change your local setup.

## 2. Clone Project

```powershell
git clone <your-repo-url>
cd "fake new"
```

## 3. Backend Setup

### 3.1 Go to backend folder

```powershell
cd backend
```

### 3.2 Create virtual environment

```powershell
python -m venv .venv
```

### 3.3 Install backend dependencies

```powershell
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

### 3.4 Create backend environment file

If `.env.example` exists:

```powershell
copy .env.example .env
```

If not, create `backend/.env` manually with:

```env
MONGODB_URI=your_mongodb_uri
GEMINI_API_KEY=your_gemini_key
OPENAI_API_KEY=your_openai_key
LLM_PROVIDER=auto
NEWSAPI_KEY=your_newsapi_key
TESSERACT_CMD=C:\Program Files\Tesseract-OCR\tesseract.exe
```

Notes:

- Keep `LLM_PROVIDER=auto` unless you want to force one provider.
- If Tesseract is already in PATH, `TESSERACT_CMD` is optional.

### 3.5 Start backend

```powershell
.\.venv\Scripts\python.exe app.py
```

Backend runs at:

- `http://localhost:5000`
- Health check: `http://localhost:5000/api/health`

## 4. Frontend Setup

Open a new terminal from project root:

```powershell
cd frontend
npm install
```

Create `frontend/.env` with:

```env
VITE_API_URL=http://localhost:5000/api
```

Start frontend:

```powershell
npm run dev
```

Frontend usually runs at:

- `http://localhost:3000` or Vite-assigned port

## 5. Verify Everything

### 5.1 Backend health

Open in browser:

- `http://localhost:5000/api/health`

You should get JSON with service statuses.

### 5.2 Frontend UI

Open frontend URL and test:

- Home page loads
- Login/Signup opens
- Verify Text / URL / Image pages load

## 6. Current Runtime Pipeline (Important)

Current main prediction pipeline:

- ML Layer (DistilBERT)
- LLM Layer (Gemini/OpenAI/Ollama)
- Fusion Layer

In current flow, this is active for:

- `/api/predict-text`
- `/api/predict-url`
- `/api/predict-image`

## 7. Common Issues and Fixes

### Issue: `...backend\backend` path error

You ran `cd backend` while already inside backend.

Fix: run commands directly from current backend folder.

### Issue: `ModuleNotFoundError`

Dependencies installed in wrong interpreter.

Fix:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe app.py
```

### Issue: MongoDB DNS error (`getaddrinfo failed`)

- Check internet/DNS
- Check Atlas IP allowlist
- Run:

```powershell
ipconfig /flushdns
```

### Issue: OCR not working

- Verify Tesseract installation path
- Add to PATH or set `TESSERACT_CMD` in `backend/.env`

### Issue: Port already in use

- Change frontend port (Vite option), or
- Stop process using 3000/5000 and restart.

## 8. Optional: Generate Report Diagrams

From project root:

```powershell
.\backend\venv310\Scripts\python.exe generate_report_diagrams.py
```

Outputs are generated in:

- `img/`

If you are using `.venv` instead of `venv310`, use:

```powershell
.\backend\.venv\Scripts\python.exe generate_report_diagrams.py
```

## 9. Recommended Startup Workflow

Every time you run project:

1. Start backend first
2. Start frontend in second terminal
3. Open frontend URL
4. Check backend health if API errors appear
