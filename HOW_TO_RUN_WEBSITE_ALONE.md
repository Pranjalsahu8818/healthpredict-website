# 🚀 How to Run This Website by Yourself

## 📋 Table of Contents
1. [One-Time Setup (First Time Only)](#one-time-setup)
2. [Daily Usage (Every Time You Want to Use the Website)](#daily-usage)
3. [Manual Method (If Automatic Method Fails)](#manual-method)
4. [Troubleshooting Common Issues](#troubleshooting)
5. [How to Stop the Website](#how-to-stop)
6. [Accessing from Phone/Tablet](#mobile-access)

---

## 🎯 One-Time Setup (First Time Only)

### Prerequisites Check
Before starting, make sure you have:
- ✅ Python installed (check: open PowerShell and type `python --version`)
- ✅ Node.js installed (check: open PowerShell and type `node --version`)
- ✅ All dependencies installed

### Step 1: Create Desktop Shortcut (Recommended)
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
2. Find the file: `CREATE_SHORTCUT.bat`
3. **Double-click** it
4. A "HealthPredict" icon will appear on your desktop
5. ✅ Done! You only need to do this once.

---

## 🌟 Daily Usage (Every Time You Want to Use the Website)

### Method 1: Using Desktop Shortcut (EASIEST) ⭐

#### Step 1: Start the Website
1. **Double-click** the "HealthPredict" icon on your desktop
2. Two black windows will open (DO NOT CLOSE THEM):
   - Window 1: Backend Server
   - Window 2: Frontend Server
3. Wait 10-15 seconds
4. Your browser will automatically open to `http://localhost:3000`
5. ✅ Website is ready to use!

#### Step 2: Use the Website
- Register a new account or login
- Make disease predictions
- Download PDF reports
- View your prediction history

#### Step 3: When You're Done
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
2. **Double-click**: `STOP_WEBSITE.bat`
3. Both server windows will close
4. ✅ Done!

---

### Method 2: Using Batch File Directly

If you don't have the desktop shortcut:

#### To Start:
1. Open File Explorer
2. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
3. **Double-click**: `START_WEBSITE.bat`
4. Wait 10-15 seconds
5. Browser opens automatically
6. ✅ Ready!

#### To Stop:
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
2. **Double-click**: `STOP_WEBSITE.bat`
3. ✅ Done!

---

## 🔧 Manual Method (If Automatic Method Fails)

### Step 1: Start Backend Server

1. **Open PowerShell** (Press Windows Key, type "PowerShell", press Enter)
2. **Copy and paste these commands ONE BY ONE**:
   ```powershell
   cd C:\Users\DELL\OneDrive\Desktop\ddd\backend
   .\venv\Scripts\Activate.ps1
   python main.py
   ```
3. Wait until you see: `Uvicorn running on http://0.0.0.0:8000`
4. ✅ Backend is running!
5. **KEEP THIS WINDOW OPEN!**

### Step 2: Start Frontend Server

1. **Open ANOTHER PowerShell window** (Press Windows Key, type "PowerShell", press Enter)
2. **Copy and paste these commands ONE BY ONE**:
   ```powershell
   cd C:\Users\DELL\OneDrive\Desktop\ddd\frontend
   npm run dev
   ```
3. Wait until you see: `Ready - started server on 0.0.0.0:3000`
4. ✅ Frontend is running!
5. **KEEP THIS WINDOW OPEN!**

### Step 3: Open Website

1. Open your web browser (Chrome, Edge, Firefox, etc.)
2. Go to: `http://localhost:3000`
3. ✅ Website is ready!

### Step 4: Verify Everything Works

**Test Backend:**
- Open: `http://127.0.0.1:8000/health`
- Should show: `{"status":"healthy","message":"API is running"}`

**Test Frontend:**
- Open: `http://localhost:3000`
- Should show the website homepage

**Test API Documentation:**
- Open: `http://127.0.0.1:8000/docs`
- Should show interactive API documentation

---

## 🆘 Troubleshooting Common Issues

### Issue 1: "Port already in use" Error

**Solution:**
1. Open Task Manager (Press `Ctrl + Shift + Esc`)
2. Find and end these processes:
   - `python.exe`
   - `node.exe`
3. Wait 5 seconds
4. Try starting again

**OR use the stop script:**
1. Double-click `STOP_WEBSITE.bat`
2. Wait 5 seconds
3. Try starting again

---

### Issue 2: "Cannot activate virtual environment"

**Solution:**
1. Open PowerShell **as Administrator**
2. Run this command:
   ```powershell
   Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```
3. Type `Y` and press Enter
4. Try starting again

---

### Issue 3: "Module not found" or "Package not installed"

**Solution - Install Backend Dependencies:**
```powershell
cd C:\Users\DELL\OneDrive\Desktop\ddd\backend
.\venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

**Solution - Install Frontend Dependencies:**
```powershell
cd C:\Users\DELL\OneDrive\Desktop\ddd\frontend
npm install
```

---

### Issue 4: "Model provider unreachable"

**Solution:**
1. Make sure BOTH PowerShell windows are still open
2. Check backend window shows: `Uvicorn running on http://0.0.0.0:8000`
3. Clear browser cache:
   - Press `Ctrl + Shift + Delete`
   - Select "Cached images and files"
   - Click "Clear data"
4. Hard refresh the page: Press `Ctrl + F5`

---

### Issue 5: Browser Doesn't Open Automatically

**Solution:**
- Manually open your browser
- Go to: `http://localhost:3000`

---

### Issue 6: "Nothing happens when I click the icon"

**Solution:**
1. Right-click the desktop icon
2. Select "Run as Administrator"

**OR:**
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
2. Right-click `START_WEBSITE.bat`
3. Select "Run as Administrator"

---

## 🛑 How to Stop the Website

### Method 1: Using Stop Script (EASIEST)
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd`
2. **Double-click**: `STOP_WEBSITE.bat`
3. ✅ All servers stopped!

### Method 2: Close Windows Manually
1. Go to the Backend window (black window with Python running)
2. Press `Ctrl + C`
3. Go to the Frontend window (black window with Node running)
4. Press `Ctrl + C`
5. Close both windows
6. ✅ Done!

### Method 3: Using Task Manager
1. Press `Ctrl + Shift + Esc` to open Task Manager
2. Find `python.exe` → Right-click → End Task
3. Find `node.exe` → Right-click → End Task
4. ✅ Done!

---

## 📱 Mobile Access (Accessing from Phone/Tablet)

### Requirements:
- Your phone/tablet must be on the **same WiFi network** as your PC
- Website must be running on your PC

### Step 1: Find Your PC's IP Address
1. Open PowerShell on your PC
2. Type: `ipconfig`
3. Look for "IPv4 Address" (e.g., `192.168.1.100`)
4. Write it down

### Step 2: Update Backend CORS Settings
1. Navigate to: `C:\Users\DELL\OneDrive\Desktop\ddd\backend`
2. Open `main.py` in a text editor
3. Find the CORS section (around line 20-30)
4. Add your IP address:
   ```python
   allow_origins=[
       "http://localhost:3000",
       "http://192.168.1.100:3000",  # Replace with YOUR IP
   ]
   ```
5. Save the file
6. Restart the website

### Step 3: Access from Phone
1. Open browser on your phone
2. Go to: `http://192.168.1.100:3000` (replace with YOUR IP)
3. ✅ Website should load!

---

## 📊 Quick Reference

### Important URLs:
| Service | URL | Purpose |
|---------|-----|---------|
| **Website** | http://localhost:3000 | Main website |
| **Backend API** | http://localhost:8000 | API server |
| **API Docs** | http://localhost:8000/docs | Interactive API documentation |
| **Health Check** | http://localhost:8000/health | Check if backend is running |

### Important Files:
| File | Location | Purpose |
|------|----------|---------|
| **HealthPredict Icon** | Desktop | Start website (one-click) |
| **START_WEBSITE.bat** | `C:\Users\DELL\OneDrive\Desktop\ddd` | Start website |
| **STOP_WEBSITE.bat** | `C:\Users\DELL\OneDrive\Desktop\ddd` | Stop website |
| **CREATE_SHORTCUT.bat** | `C:\Users\DELL\OneDrive\Desktop\ddd` | Create desktop shortcut |

### Important Commands:
```powershell
# Check if Python is installed
python --version

# Check if Node.js is installed
node --version

# Find your IP address
ipconfig

# Check running processes
tasklist | findstr "python node"
```

---

## 💡 Pro Tips

### Tip 1: Keep Windows Open
- The two black windows (Backend & Frontend) MUST stay open
- Minimizing is OK, but don't close them
- Closing them will stop the website

### Tip 2: Check Server Status
1. Open Task Manager (`Ctrl + Shift + Esc`)
2. Look for:
   - `python.exe` = Backend running ✅
   - `node.exe` = Frontend running ✅

### Tip 3: Quick Restart
If something goes wrong:
1. Run `STOP_WEBSITE.bat`
2. Wait 5 seconds
3. Run `START_WEBSITE.bat`
4. ✅ Fresh start!

### Tip 4: Auto-Start on PC Boot (Optional)
1. Press `Win + R`
2. Type: `shell:startup`
3. Press Enter
4. Copy `START_WEBSITE.bat` to this folder
5. ✅ Website will start automatically when PC boots

### Tip 5: View Server Logs
- Keep the terminal windows visible to see:
  - API requests
  - Errors
  - User activities
  - System messages

---

## ✅ Success Checklist

After starting the website, verify:
- [ ] Two black windows are open (Backend & Frontend)
- [ ] Backend window shows: `Uvicorn running on http://0.0.0.0:8000`
- [ ] Frontend window shows: `Ready - started server on 0.0.0.0:3000`
- [ ] Browser opens to `http://localhost:3000`
- [ ] Website homepage loads correctly
- [ ] Can register/login
- [ ] Can make predictions
- [ ] Can download PDF reports

---

## 🎯 Common Workflows

### Daily Usage Workflow:
```
1. Double-click "HealthPredict" icon
2. Wait 15 seconds
3. Use website
4. When done: Double-click "STOP_WEBSITE.bat"
```

### First Time Setup Workflow:
```
1. Double-click "CREATE_SHORTCUT.bat" (one time only)
2. Follow "Daily Usage Workflow" above
```

### Troubleshooting Workflow:
```
1. Double-click "STOP_WEBSITE.bat"
2. Wait 5 seconds
3. Double-click "HealthPredict" icon
4. If still not working, check "Troubleshooting" section
```

---

## 🚀 System Requirements

### Minimum:
- Windows 10 or 11
- 4GB RAM
- 2GB free disk space
- Internet connection (for first setup)

### Recommended:
- Windows 11
- 8GB RAM
- 5GB free disk space
- Stable internet connection

---

## 📞 Need Help?

### Self-Help Resources:
1. **Check this guide** - Most issues are covered here
2. **Check error messages** - They usually tell you what's wrong
3. **Restart everything** - Fixes 90% of issues

### Error Messages to Look For:
- In Backend window: Look for red text with "ERROR"
- In Frontend window: Look for "Error" or "Failed"
- In Browser console: Press `F12` → Console tab

---

## 🎉 You're Ready!

### Remember:
1. **To Start**: Double-click "HealthPredict" icon
2. **To Use**: Open `http://localhost:3000`
3. **To Stop**: Double-click "STOP_WEBSITE.bat"

### That's it! You can now run this website completely on your own! 🚀

---

## 📝 Additional Notes

### What Happens When You Start:
1. Backend server starts on port 8000
2. Frontend server starts on port 3000
3. Database connection is established
4. Machine learning models are loaded
5. Browser opens automatically
6. Website is ready to use!

### What Happens When You Stop:
1. Frontend server shuts down
2. Backend server shuts down
3. All connections are closed
4. Ports are freed up
5. ✅ Clean shutdown!

### Data Persistence:
- Your data is saved in the database
- Stopping the website does NOT delete your data
- User accounts, predictions, and history are all preserved
- Next time you start, everything will be there!

---

**Last Updated:** October 2025  
**Version:** 1.0  
**For:** HealthPredict Disease Prediction Website

---

**Happy Predicting! 🏥💙**
