# 🚀 HealthPredict - Quick Start Card

## ⚡ START THE WEBSITE (3 Steps)

### 1️⃣ Double-Click This File:
```
Desktop → "HealthPredict" icon
```
**OR**
```
C:\Users\DELL\OneDrive\Desktop\ddd\START_WEBSITE.bat
```

### 2️⃣ Wait 15 Seconds
- Two black windows will open (DON'T CLOSE THEM!)
- Browser opens automatically

### 3️⃣ Use the Website
```
http://localhost:3000
```

---

## 🛑 STOP THE WEBSITE

### Double-Click This File:
```
C:\Users\DELL\OneDrive\Desktop\ddd\STOP_WEBSITE.bat
```

---

## 🆘 IF SOMETHING GOES WRONG

### Quick Fix (Works 90% of the time):
1. Double-click `STOP_WEBSITE.bat`
2. Wait 5 seconds
3. Double-click "HealthPredict" icon again

### If Still Not Working:
1. Open Task Manager (`Ctrl + Shift + Esc`)
2. End these processes:
   - `python.exe`
   - `node.exe`
3. Try starting again

---

## ✅ HOW TO KNOW IT'S WORKING

### You Should See:
- ✅ Two black windows open
- ✅ Browser opens to `http://localhost:3000`
- ✅ Website homepage loads

### Test URLs:
- **Website**: http://localhost:3000
- **Backend Health**: http://localhost:8000/health
- **API Docs**: http://localhost:8000/docs

---

## 📱 ACCESS FROM PHONE

### 1. Find Your PC's IP:
```powershell
ipconfig
```
Look for "IPv4 Address" (e.g., 192.168.1.100)

### 2. On Your Phone:
```
http://192.168.1.100:3000
```
(Replace with YOUR IP address)

---

## 💡 IMPORTANT RULES

### ✅ DO:
- Keep the two black windows open
- Wait 15 seconds after starting
- Use `STOP_WEBSITE.bat` to stop

### ❌ DON'T:
- Close the black windows while using
- Start multiple times without stopping first
- Panic if it takes a few seconds to load

---

## 🔧 MANUAL START (If Automatic Fails)

### Terminal 1 (Backend):
```powershell
cd C:\Users\DELL\OneDrive\Desktop\ddd\backend
.\venv\Scripts\Activate.ps1
python main.py
```
**Keep this window open!**

### Terminal 2 (Frontend):
```powershell
cd C:\Users\DELL\OneDrive\Desktop\ddd\frontend
npm run dev
```
**Keep this window open!**

### Browser:
```
http://localhost:3000
```

---

## 📞 TROUBLESHOOTING CHEAT SHEET

| Problem | Solution |
|---------|----------|
| Port already in use | Run `STOP_WEBSITE.bat`, wait 5s, try again |
| Browser doesn't open | Manually go to `http://localhost:3000` |
| "Model provider unreachable" | Press `Ctrl+F5` in browser to hard refresh |
| Nothing happens | Right-click icon → "Run as Administrator" |
| Can't activate venv | Run PowerShell as Admin, then: `Set-ExecutionPolicy RemoteSigned` |

---

## 🎯 DAILY WORKFLOW

```
Morning:
1. Double-click "HealthPredict" icon
2. Wait 15 seconds
3. Start working

Evening:
1. Double-click "STOP_WEBSITE.bat"
2. Done!
```

---

## 📋 FILE LOCATIONS

```
Project Folder:
C:\Users\DELL\OneDrive\Desktop\ddd

Important Files:
├── START_WEBSITE.bat     ← Start website
├── STOP_WEBSITE.bat      ← Stop website
├── CREATE_SHORTCUT.bat   ← Create desktop icon
├── backend/              ← Backend code
└── frontend/             ← Frontend code
```

---

## 🌐 IMPORTANT URLS

```
Main Website:     http://localhost:3000
Backend API:      http://localhost:8000
API Docs:         http://localhost:8000/docs
Health Check:     http://localhost:8000/health
```

---

## ⚡ KEYBOARD SHORTCUTS

```
Ctrl + Shift + Esc    → Open Task Manager
Ctrl + C              → Stop server in terminal
Ctrl + F5             → Hard refresh browser
F12                   → Open browser console
Win + R               → Run dialog
```

---

## 🎉 THAT'S IT!

### Remember:
- **START**: Double-click icon
- **STOP**: Double-click `STOP_WEBSITE.bat`
- **HELP**: Read `HOW_TO_RUN_WEBSITE_ALONE.md`

---

**Print this card and keep it handy! 📄**
