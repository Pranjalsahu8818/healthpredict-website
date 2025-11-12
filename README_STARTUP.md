# 🚀 HealthPredict - Quick Start Guide

## ✅ Easy Startup (Recommended)

### Option 1: Use the Startup Script
1. **Double-click** `START_WEBSITE.bat`
2. Wait for both servers to start (about 15 seconds)
3. Website will open automatically at `http://localhost:3000`

### Option 2: Manual Startup

**Start Backend:**
```bash
cd backend
venv\Scripts\activate
python main.py
```

**Start Frontend (in a new terminal):**
```bash
cd frontend
npm run dev
```

## 🛑 Stopping the Website

### Option 1: Use the Stop Script
- **Double-click** `STOP_WEBSITE.bat`

### Option 2: Manual Stop
- Close both terminal windows
- Or press `Ctrl+C` in each terminal

## 🔧 Troubleshooting "Model provider unreachable"

This error means the frontend cannot connect to the backend. Here's how to fix it:

### Quick Fix:
1. Run `STOP_WEBSITE.bat` to stop all servers
2. Run `START_WEBSITE.bat` to start fresh

### Manual Fix:
1. **Check Backend is Running:**
   ```bash
   curl http://127.0.0.1:8000/health
   ```
   Should return: `{"status":"healthy","message":"API is running"}`

2. **Check Frontend Configuration:**
   - File: `frontend/.env.local`
   - Should contain: `NEXT_PUBLIC_API_URL=http://127.0.0.1:8000`

3. **Kill Multiple Instances:**
   ```bash
   # Stop all Python processes
   taskkill /F /IM python.exe
   
   # Stop all Node processes
   taskkill /F /IM node.exe
   ```

4. **Restart Both Servers:**
   - Use `START_WEBSITE.bat` or start manually

## 📍 Access Points

- **Frontend (Website):** http://localhost:3000
- **Backend API:** http://127.0.0.1:8000
- **API Docs:** http://127.0.0.1:8000/docs
- **Health Check:** http://127.0.0.1:8000/health

## 🎯 Features

- **User Authentication:** Sign up and login
- **Disease Prediction:** AI-powered health predictions (97%+ accuracy)
- **History Page:** View your past predictions
- **Analytics:** Track your health trends
- **Admin Panel:** Manage users and view all predictions (admin only)

## 🔐 Default Admin Account

If you need admin access, create an admin user through the API or database.

## 💾 Database

- **Type:** SQLite (local file)
- **Location:** `backend/healthpredict.db`
- **Backup:** Copy this file to backup your data

## 🤖 ML Models

- **Location:** `backend/ml_models/`
- **Accuracy:** 97%+
- **Diseases:** 18 different conditions
- **Symptoms:** 30 different symptoms

## 📞 Need Help?

1. Check if both servers are running
2. Clear browser cache and reload
3. Check terminal for error messages
4. Verify `.env.local` file exists in frontend folder

---

**Enjoy using HealthPredict! 🏥💙**
