# 🔧 HOW TO FIX - SIMPLE GUIDE

## 🚨 SOMETHING NOT WORKING? START HERE!

---

## 🎯 QUICK FIX (Try This First!)

### Option 1: Automated Fix (Easiest!)

1. **Double-click this file:**
   ```
   AUTO_FIX.bat
   ```

2. **Wait for it to complete** (5-10 minutes)

3. **Then double-click:**
   ```
   START_ALL.bat
   ```

4. **Done!** Wait 30 seconds and open:
   - Student: http://localhost:3000
   - Admin: http://localhost:3001

---

## 🔍 SPECIFIC PROBLEMS

### ❌ Problem: "npm is not recognized"

**Fix:**
1. Install Node.js from: https://nodejs.org/
2. Download the **LTS version** (left button)
3. Install it (Next → Next → Install)
4. **Restart your computer**
5. Try again

---

### ❌ Problem: Backend won't start

**Fix 1: Port is busy**
```bash
# Open Command Prompt and run:
netstat -ano | findstr :5000
taskkill /PID <NUMBER> /F

# Then start backend again
cd backend
npm start
```

**Fix 2: Missing dependencies**
```bash
cd backend
rmdir /s /q node_modules
npm install
npm start
```

**Fix 3: Missing .env file**
```bash
cd backend
copy .env.example .env
npm start
```

---

### ❌ Problem: Student interface won't start

**Fix 1: Reinstall**
```bash
cd frontend\sentinel-client
rmdir /s /q node_modules
npm install
npm start
```

**Fix 2: Port 3000 busy**
When it asks "Would you like to run on another port?", type `Y` and press Enter

**Fix 3: Create .env file**
```bash
cd frontend\sentinel-client
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env
npm start
```

---

### ❌ Problem: Admin dashboard won't start

**Fix 1: Install PDF dependencies**
```bash
cd frontend\admin-dashboard
npm install
npm install jspdf jspdf-autotable
npm start
```

**Fix 2: Create .env file**
```bash
cd frontend\admin-dashboard
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env
echo PORT=3001 >> .env
npm start
```

---

### ❌ Problem: Violations not showing

**Fix 1: Check backend is running**
Open: http://localhost:5000/api/health
Should show: `{"status":"OK"}`

**Fix 2: Check browser console**
1. Press F12 in student interface
2. Look for errors (red text)
3. If you see "WebSocket failed", restart backend

**Fix 3: Clear browser cache**
1. Press Ctrl + Shift + Delete
2. Select "Cached images and files"
3. Click "Clear data"
4. Refresh page (F5)

---

### ❌ Problem: Webcam not working

**Fix 1: Grant permissions**
1. Click camera icon in browser address bar
2. Select "Always allow"
3. Refresh page

**Fix 2: Close other apps**
- Close Zoom, Skype, Teams
- Only one app can use camera

**Fix 3: Try different browser**
- Use Chrome (recommended)
- Or Microsoft Edge

---

### ❌ Problem: PDF won't download

**Fix:**
```bash
cd frontend\admin-dashboard
npm install jspdf jspdf-autotable --save
npm start
```

---

### ❌ Problem: Trust score not changing

**Fix:**
1. Trigger a violation (press Ctrl+C in exam)
2. Go to admin dashboard
3. Click "View Report" on the student
4. Score should be updated

If still not working:
```bash
# Restart backend
cd backend
# Press Ctrl+C to stop
npm start
```

---

### ❌ Problem: Network detection not working

**Fix:**
1. Make sure you have internet connection
2. Network detection needs internet to check IP
3. If behind firewall, it might be blocked

---

### ❌ Problem: AI Proctor errors

**Fix 1: Install Python**
1. Download from: https://python.org/
2. During install, CHECK "Add Python to PATH"
3. Restart computer

**Fix 2: Install dependencies**
```bash
cd ai-proctor
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

**Fix 3: Test camera**
```bash
python face_detection.py test123
```
Press Q to quit

---

## 🔄 COMPLETE RESET (Nuclear Option)

If nothing works, do a complete reset:

### Step 1: Delete Everything
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial

# Delete all node_modules
cd backend
rmdir /s /q node_modules
cd ..\frontend\sentinel-client
rmdir /s /q node_modules
cd ..\admin-dashboard
rmdir /s /q node_modules
cd ..\..
```

### Step 2: Run Auto Fix
Double-click: `AUTO_FIX.bat`

### Step 3: Start System
Double-click: `START_ALL.bat`

---

## 📞 STILL NOT WORKING?

### Check These:

1. **Node.js installed?**
   ```bash
   node --version
   ```
   Should show: v18.x.x or higher

2. **npm installed?**
   ```bash
   npm --version
   ```
   Should show: 9.x.x or higher

3. **Internet connection?**
   - Network detection needs internet
   - npm install needs internet

4. **Antivirus/Firewall?**
   - Might be blocking localhost
   - Try disabling temporarily

5. **Correct folder?**
   ```bash
   cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial
   dir
   ```
   Should show: backend, frontend, ai-proctor folders

---

## ✅ HOW TO VERIFY IT'S WORKING

### Test 1: Backend
Open: http://localhost:5000/api/health
Should show: `{"status":"OK"}`

### Test 2: Student Interface
Open: http://localhost:3000
Should show: Login form

### Test 3: Admin Dashboard
Open: http://localhost:3001
Should show: Dashboard with "Total Students: 0"

### Test 4: Complete Flow
1. Register student at http://localhost:3000
2. Start exam
3. Press Ctrl+C (should be blocked)
4. Check admin dashboard - violation should appear
5. Trust score should decrease

**If all 4 tests pass: ✅ SYSTEM WORKING!**

---

## 🎯 COMMON ERROR MESSAGES

| Error | What It Means | Fix |
|-------|---------------|-----|
| "EADDRINUSE" | Port already in use | Kill process using that port |
| "MODULE_NOT_FOUND" | Missing dependencies | Run `npm install` |
| "CORS error" | Backend not configured | Check backend is running |
| "WebSocket failed" | Can't connect to backend | Restart backend |
| "Permission denied" | No camera access | Grant permissions |
| "Cannot read property" | Data missing | Check backend is running |
| "npm is not recognized" | Node.js not installed | Install Node.js |
| "Port 3000 in use" | Another app using port | Type Y to use different port |

---

## 📋 PRE-FLIGHT CHECKLIST

Before starting, make sure:

- [ ] Node.js 18+ installed
- [ ] npm 9+ installed
- [ ] Internet connection active
- [ ] No other apps on ports 3000, 3001, 5000
- [ ] Antivirus not blocking localhost
- [ ] In correct folder (exam_guardial)
- [ ] All 3 .env files exist
- [ ] All node_modules folders exist

---

## 🚀 RECOMMENDED STARTUP SEQUENCE

### Method 1: Automated (Easiest)
1. Double-click `AUTO_FIX.bat` (first time only)
2. Double-click `START_ALL.bat`
3. Wait 30 seconds
4. Open http://localhost:3000 and http://localhost:3001

### Method 2: Manual (More Control)

**Terminal 1:**
```bash
cd backend
npm start
```
Wait for: "🚀 Server running on port 5000"

**Terminal 2:**
```bash
cd frontend\sentinel-client
npm start
```
Wait for: "webpack compiled successfully"

**Terminal 3:**
```bash
cd frontend\admin-dashboard
npm start
```
Wait for: "webpack compiled successfully"

---

## 💡 PRO TIPS

### Tip 1: Keep Terminals Open
Don't close the terminal windows while using the system

### Tip 2: Check Logs
If something fails, read the error message in the terminal

### Tip 3: One Thing at a Time
Start backend first, then frontend, then dashboard

### Tip 4: Use Chrome
Chrome works best for webcam and fullscreen features

### Tip 5: Clear Cache
If you see old data, clear browser cache (Ctrl+Shift+Delete)

---

## 🎉 SUCCESS INDICATORS

You'll know it's working when you see:

✅ Backend terminal: "🚀 Server running on port 5000"
✅ Student terminal: "webpack compiled successfully"
✅ Admin terminal: "webpack compiled successfully"
✅ Browser opens automatically
✅ Can register a student
✅ Student appears in admin dashboard
✅ Violations are logged
✅ Trust score decreases
✅ Can download PDF reports

---

## 📞 LAST RESORT

If you've tried everything and it still doesn't work:

1. **Check the detailed guide:**
   - Open `FIXES_AND_TROUBLESHOOTING.md`
   - Search for your specific error

2. **Check documentation:**
   - `README.md` - Main guide
   - `COMPLETE_SETUP_GUIDE.md` - Setup instructions
   - `REQUIREMENTS_VERIFICATION.md` - Feature list

3. **Check logs:**
   - Backend terminal output
   - Browser console (F12)
   - Look for red error messages

4. **Try complete reset:**
   - Run `AUTO_FIX.bat`
   - Restart computer
   - Try again

---

**Remember: Most issues are fixed by running `AUTO_FIX.bat` and `START_ALL.bat`!**

**Good luck! 🚀**
