# Quick Start

## 1. Start Backend

From project root:

```powershell
Set-Location backend
.\venv310\Scripts\python.exe -m pip install -r requirements.txt
.\venv310\Scripts\python.exe app.py
```

Backend:

- `http://localhost:5000`
- `http://localhost:5000/api/health`

## 2. Start Frontend

Open a second terminal from project root:

```powershell
Set-Location frontend
npm install
npm run dev
```

Frontend:

- `http://localhost:3000` (or Vite-provided port)

## 3. Required Frontend `.env`

Create `frontend/.env`:

```env
VITE_API_URL=http://localhost:5000/api
```

## 4. Required Backend `.env`

Create `backend/.env` from template:

```powershell
Set-Location backend
copy .env.example .env
```

## 5. Common Fixes

### `...backend\\backend` path error

If terminal already shows `...\backend>`, do not run `Set-Location backend` again.

### `ModuleNotFoundError` in backend

Use the same interpreter for install and run:

```powershell
.\venv310\Scripts\python.exe -m pip install -r requirements.txt
.\venv310\Scripts\python.exe app.py
```

### MongoDB DNS (`getaddrinfo failed`)

- Check internet/DNS
- Verify MongoDB Atlas IP allowlist
- Run `ipconfig /flushdns`

### Tesseract OCR issue

- Install Tesseract
- Add to PATH or set `TESSERACT_CMD` in `backend/.env`
