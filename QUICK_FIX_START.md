# ⚡ QUICK FIX - START THE SYSTEM

## 🚨 IF START_ALL.bat GIVES ERROR

---

## ✅ SOLUTION: Use This Instead

### Method 1: Simple Start (Try This First!)

**Double-click:**
```
START_SIMPLE.bat
```

Wait 30 seconds, then open:
- http://localhost:3000
- http://localhost:3001

---

### Method 2: Individual Start Files

**Double-click these 3 files in order:**

1. `START_BACKEND.bat` (wait for "Server running")
2. `START_STUDENT.bat` (wait for browser to open)
3. `START_ADMIN.bat` (wait for browser to open)

---

### Method 3: Manual Commands (Most Reliable!)

**Open Command Prompt and copy-paste these:**

```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\backend
start cmd /k npm start
```

Wait 5 seconds, then:

```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\sentinel-client
start cmd /k npm start
```

Wait 5 seconds, then:

```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
start cmd /k npm start
```

---

## ✅ HOW TO VERIFY IT'S WORKING

1. **Check Backend:**
   - Open: http://localhost:5000/api/health
   - Should show: `{"status":"OK"}`

2. **Check Student:**
   - Open: http://localhost:3000
   - Should show: Login page

3. **Check Admin:**
   - Open: http://localhost:3001
   - Should show: Dashboard

**If all 3 work: ✅ SUCCESS!**

---

## 🔧 IF STILL NOT WORKING

### Check 1: Is Node.js installed?
```bash
node --version
```
If error: Install from https://nodejs.org/

### Check 2: Are dependencies installed?
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial
dir backend\node_modules
```
If folder doesn't exist: Run `AUTO_FIX.bat`

### Check 3: Are ports free?
```bash
netstat -ano | findstr :5000
netstat -ano | findstr :3000
netstat -ano | findstr :3001
```
If you see output: Kill those processes

---

## 💡 EASIEST METHOD

**Just open 3 Command Prompt windows manually:**

**Window 1:**
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\backend
npm start
```

**Window 2:**
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\sentinel-client
npm start
```

**Window 3:**
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
npm start
```

**Done!**

---

## 📞 NEED MORE HELP?

Read these files:
1. `FIX_START_ERROR.md` - Detailed error fixes
2. `HOW_TO_FIX.md` - General troubleshooting
3. `MASTER_GUIDE.md` - Complete guide

---

## ✅ SUMMARY

**If batch files don't work, use manual commands!**

**It's simple:**
1. Open 3 Command Prompts
2. Run npm start in each folder
3. Wait for success messages
4. Open browser

**That's it!** 🚀
