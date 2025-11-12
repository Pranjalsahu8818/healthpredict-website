# 📋 HealthPredict - Printable Checklist

**Print this page and keep it next to your computer!**

---

## ✅ DAILY STARTUP CHECKLIST

### Every Time You Want to Use the Website:

- [ ] **Step 1:** Double-click "HealthPredict" icon on desktop
- [ ] **Step 2:** Wait for two black windows to open
- [ ] **Step 3:** Wait 15 seconds
- [ ] **Step 4:** Browser opens automatically to `http://localhost:3000`
- [ ] **Step 5:** Website is ready - start using!

**✅ DONE! That's all you need to do!**

---

## 🛑 DAILY SHUTDOWN CHECKLIST

### When You're Done Using the Website:

- [ ] **Step 1:** Go to `C:\Users\DELL\OneDrive\Desktop\ddd`
- [ ] **Step 2:** Double-click `STOP_WEBSITE.bat`
- [ ] **Step 3:** Both black windows close
- [ ] **Step 4:** Website is stopped

**✅ DONE! Clean shutdown!**

---

## 🔍 VERIFICATION CHECKLIST

### How to Know Everything is Working:

- [ ] Two black windows are open (Backend & Frontend)
- [ ] Backend window shows: `Uvicorn running on http://0.0.0.0:8000`
- [ ] Frontend window shows: `Ready - started server on 0.0.0.0:3000`
- [ ] Browser opened automatically
- [ ] Website loads at `http://localhost:3000`
- [ ] No red error messages in windows
- [ ] Can click buttons and navigate

**If all checked ✅ → Perfect! Everything works!**

---

## 🆘 TROUBLESHOOTING CHECKLIST

### If Something Goes Wrong:

#### Problem: Nothing happens when I click the icon
- [ ] Right-click icon → Select "Run as Administrator"
- [ ] Try again

#### Problem: "Port already in use"
- [ ] Double-click `STOP_WEBSITE.bat`
- [ ] Wait 5 seconds
- [ ] Double-click "HealthPredict" icon again

#### Problem: Browser doesn't open
- [ ] Manually open browser
- [ ] Go to `http://localhost:3000`

#### Problem: Website shows "Model provider unreachable"
- [ ] Check both black windows are still open
- [ ] Press `Ctrl + F5` in browser (hard refresh)

#### Problem: Still not working
- [ ] Open Task Manager (`Ctrl + Shift + Esc`)
- [ ] Find and end `python.exe`
- [ ] Find and end `node.exe`
- [ ] Wait 5 seconds
- [ ] Try starting again

**If still stuck → Read `HOW_TO_RUN_WEBSITE_ALONE.md`**

---

## 🔧 MANUAL START CHECKLIST

### If Automatic Method Fails:

#### Terminal 1 - Backend:
- [ ] Open PowerShell
- [ ] Type: `cd C:\Users\DELL\OneDrive\Desktop\ddd\backend`
- [ ] Press Enter
- [ ] Type: `.\venv\Scripts\Activate.ps1`
- [ ] Press Enter
- [ ] Type: `python main.py`
- [ ] Press Enter
- [ ] Wait for: `Uvicorn running on http://0.0.0.0:8000`
- [ ] **KEEP THIS WINDOW OPEN!**

#### Terminal 2 - Frontend:
- [ ] Open ANOTHER PowerShell
- [ ] Type: `cd C:\Users\DELL\OneDrive\Desktop\ddd\frontend`
- [ ] Press Enter
- [ ] Type: `npm run dev`
- [ ] Press Enter
- [ ] Wait for: `Ready - started server on 0.0.0.0:3000`
- [ ] **KEEP THIS WINDOW OPEN!**

#### Browser:
- [ ] Open browser
- [ ] Go to: `http://localhost:3000`
- [ ] **✅ Website should work!**

---

## 📱 MOBILE ACCESS CHECKLIST

### To Access from Phone/Tablet:

#### On PC:
- [ ] Website is running
- [ ] Open PowerShell
- [ ] Type: `ipconfig`
- [ ] Find "IPv4 Address" (e.g., 192.168.1.100)
- [ ] Write it down: ___________________

#### On Phone:
- [ ] Connect to same WiFi as PC
- [ ] Open browser
- [ ] Go to: `http://YOUR_IP:3000`
- [ ] (Replace YOUR_IP with the number you wrote down)
- [ ] **✅ Website should load!**

---

## 📊 QUICK REFERENCE

### Important URLs:
```
Website:      http://localhost:3000
Backend:      http://localhost:8000
Health Check: http://localhost:8000/health
API Docs:     http://localhost:8000/docs
```

### Important Files:
```
Start:  Desktop → "HealthPredict" icon
Stop:   C:\Users\DELL\OneDrive\Desktop\ddd\STOP_WEBSITE.bat
```

### Important Commands:
```
Check Python:  python --version
Check Node:    node --version
Find IP:       ipconfig
Task Manager:  Ctrl + Shift + Esc
Hard Refresh:  Ctrl + F5
```

---

## ⏱️ TIME ESTIMATES

| Task | Time |
|------|------|
| Starting website | 15 seconds |
| Stopping website | 3 seconds |
| Manual start | 2 minutes |
| Troubleshooting | 1-5 minutes |

---

## 💡 IMPORTANT REMINDERS

### ✅ DO:
- [ ] Keep both black windows open while using
- [ ] Wait 15 seconds after starting
- [ ] Use `STOP_WEBSITE.bat` to stop properly
- [ ] Check Task Manager if something seems wrong

### ❌ DON'T:
- [ ] Close the black windows while using website
- [ ] Start multiple times without stopping first
- [ ] Panic if it takes a few seconds to load
- [ ] Forget to stop servers when done

---

## 🎯 SUCCESS CRITERIA

### You're successful if you can:
- [ ] Start website with one click
- [ ] Access website at `http://localhost:3000`
- [ ] Register/login users
- [ ] Make disease predictions
- [ ] Download PDF reports
- [ ] View prediction history
- [ ] Stop website cleanly

**All checked? ✅ Congratulations! You've mastered it!**

---

## 📞 HELP RESOURCES

### If You Need More Help:

| Document | When to Use |
|----------|-------------|
| `QUICK_START_CARD.md` | Quick reference |
| `HOW_TO_RUN_WEBSITE_ALONE.md` | Detailed instructions |
| `VISUAL_STARTUP_GUIDE.md` | Visual flowcharts |
| `PRINTABLE_CHECKLIST.md` | This checklist! |

---

## 🔄 WEEKLY MAINTENANCE CHECKLIST

### Once a Week (Optional):

- [ ] Restart the website (stop and start again)
- [ ] Check for Windows updates
- [ ] Check disk space (need 2GB free)
- [ ] Clear browser cache if website feels slow

---

## 📝 NOTES SECTION

**Write down any issues you encounter and how you fixed them:**

```
Issue 1: _________________________________________________

Solution: ________________________________________________


Issue 2: _________________________________________________

Solution: ________________________________________________


Issue 3: _________________________________________________

Solution: ________________________________________________
```

---

## 🎉 QUICK WIN CHECKLIST

### First Time Setup:
- [ ] Created desktop shortcut (run `CREATE_SHORTCUT.bat`)
- [ ] Started website successfully
- [ ] Accessed at `http://localhost:3000`
- [ ] Registered a test account
- [ ] Made a test prediction
- [ ] Downloaded a PDF report
- [ ] Stopped website properly

**All done? ✅ You're ready to use HealthPredict independently!**

---

## 🌟 CONFIDENCE BUILDER

### After 1 Week:
- [ ] Started website 5+ times successfully
- [ ] No longer need to check this guide
- [ ] Can troubleshoot basic issues alone
- [ ] Comfortable with the process

### After 1 Month:
- [ ] Starting website is second nature
- [ ] Can help others start the website
- [ ] Understand what each window does
- [ ] Ready to explore advanced features

---

## ⚡ EMERGENCY QUICK FIX

**If everything breaks and you don't know what to do:**

1. [ ] Open Task Manager (`Ctrl + Shift + Esc`)
2. [ ] End `python.exe` and `node.exe`
3. [ ] Close all browser windows
4. [ ] Wait 10 seconds
5. [ ] Double-click "HealthPredict" icon
6. [ ] Wait 15 seconds
7. [ ] **✅ Should work now!**

**This fixes 90% of all issues!**

---

## 📅 USAGE LOG (Optional)

**Track your usage to build confidence:**

| Date | Started? | Any Issues? | Fixed? | Time Taken |
|------|----------|-------------|--------|------------|
| ____ | ☐ Yes    | ☐ Yes ☐ No  | ☐ Yes  | ____ min   |
| ____ | ☐ Yes    | ☐ Yes ☐ No  | ☐ Yes  | ____ min   |
| ____ | ☐ Yes    | ☐ Yes ☐ No  | ☐ Yes  | ____ min   |
| ____ | ☐ Yes    | ☐ Yes ☐ No  | ☐ Yes  | ____ min   |
| ____ | ☐ Yes    | ☐ Yes ☐ No  | ☐ Yes  | ____ min   |

**Goal: 5 successful starts in a row with no issues!**

---

## 🎯 MASTERY CHECKLIST

### You've mastered HealthPredict when you can:

- [ ] Start website without looking at guide
- [ ] Troubleshoot common issues independently
- [ ] Explain to someone else how to start it
- [ ] Access from phone/tablet
- [ ] Know what to do when errors occur
- [ ] Feel confident using the website daily

**All checked? 🎉 You're a HealthPredict expert!**

---

**Last Updated:** October 2025  
**Version:** 1.0  
**Keep this checklist handy!** 📋

---

**Print this page and check off items as you go!** ✅

**You've got this!** 💪
