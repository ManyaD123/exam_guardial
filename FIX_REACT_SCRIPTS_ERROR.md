# 🔧 FIX: "react-scripts is not recognized" ERROR

## ❌ THE PROBLEM

You're seeing this error:
```
'react-scripts' is not recognized as an internal or external command
```

This means the admin-dashboard dependencies aren't installed properly.

---

## ✅ SOLUTION 1: Quick Fix (Easiest!)

**Double-click this file:**
```
FIX_ADMIN_DASHBOARD.bat
```

Wait 3-5 minutes for it to complete, then try starting again.

---

## ✅ SOLUTION 2: Fix All Components

**Double-click this file:**
```
FIX_ALL_COMPONENTS.bat
```

This will fix backend, student interface, AND admin dashboard.
Wait 10-15 minutes for it to complete.

---

## ✅ SOLUTION 3: Manual Fix (Most Reliable!)

### Step 1: Open Command Prompt

Press `Windows + R`, type `cmd`, press Enter

### Step 2: Navigate to Admin Dashboard

```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
```

### Step 3: Clean Old Installation

```bash
rmdir /s /q node_modules
del package-lock.json
```

### Step 4: Install Dependencies

```bash
npm install
```

Wait 3-5 minutes...

### Step 5: Install PDF Dependencies

```bash
npm install jspdf jspdf-autotable
```

### Step 6: Verify Installation

```bash
dir node_modules
```

You should see many folders including `react-scripts`

### Step 7: Try Starting Again

```bash
npm start
```

---

## ✅ SOLUTION 4: Complete Reset

If nothing works, do a complete reset:

### Step 1: Close All Terminals

Close all Command Prompt windows

### Step 2: Run Complete Fix

**Double-click:**
```
AUTO_FIX.bat
```

Wait 10-15 minutes

### Step 3: Start System

**Double-click:**
```
START_SIMPLE.bat
```

---

## 🔍 WHY THIS HAPPENS

This error occurs when:

1. **Dependencies not installed** - npm install wasn't run
2. **Incomplete installation** - Installation was interrupted
3. **Corrupted node_modules** - Files got corrupted
4. **Network issues** - Download failed during installation

---

## ✅ VERIFICATION

After fixing, verify the installation:

```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
dir node_modules\react-scripts
```

If you see files, it's installed correctly!

---

## 🎯 RECOMMENDED APPROACH

**For fastest fix:**

1. **Close all terminals**

2. **Double-click:** `FIX_ALL_COMPONENTS.bat`

3. **Wait 10-15 minutes**

4. **Double-click:** `START_SIMPLE.bat`

This will ensure ALL components are properly installed.

---

## 📋 STEP-BY-STEP MANUAL FIX

If you prefer to do it manually:

### Terminal 1 - Fix Backend:
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\backend
rmdir /s /q node_modules
npm install
```

### Terminal 2 - Fix Sentinel Client:
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\sentinel-client
rmdir /s /q node_modules
npm install
```

### Terminal 3 - Fix Admin Dashboard:
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
rmdir /s /q node_modules
npm install
npm install jspdf jspdf-autotable
```

---

## 🐛 TROUBLESHOOTING

### Error: "npm is not recognized"
**Fix:** Install Node.js from https://nodejs.org/

### Error: "EACCES permission denied"
**Fix:** Run Command Prompt as Administrator

### Error: "Network timeout"
**Fix:** Check internet connection, try again

### Error: "ENOENT no such file"
**Fix:** Make sure you're in the correct folder

---

## ✅ AFTER FIXING

Once fixed, start the system:

**Method 1:**
```
Double-click: START_ADMIN.bat
```

**Method 2:**
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial\frontend\admin-dashboard
npm start
```

Browser should open at http://localhost:3001

---

## 🎯 QUICK REFERENCE

| Problem | Solution |
|---------|----------|
| react-scripts error | Run FIX_ADMIN_DASHBOARD.bat |
| All components broken | Run FIX_ALL_COMPONENTS.bat |
| Still not working | Run AUTO_FIX.bat |
| Manual fix needed | Follow Step-by-Step Manual Fix |

---

## 💡 PRO TIP

**Always run AUTO_FIX.bat first!**

It installs everything properly and prevents these errors.

---

## ✅ SUCCESS INDICATORS

You'll know it's fixed when:

✅ `npm start` runs without errors
✅ Terminal shows "webpack compiled successfully"
✅ Browser opens automatically
✅ Dashboard appears at http://localhost:3001

---

## 📞 STILL HAVING ISSUES?

### Try This:

1. **Close all terminals**
2. **Restart computer**
3. **Run:** `FIX_ALL_COMPONENTS.bat`
4. **Wait for completion**
5. **Run:** `START_SIMPLE.bat`

This should fix everything!

---

## 🎉 SUMMARY

**To fix "react-scripts is not recognized" error:**

```
EASIEST:
Double-click: FIX_ADMIN_DASHBOARD.bat

COMPLETE FIX:
Double-click: FIX_ALL_COMPONENTS.bat

MANUAL:
cd frontend\admin-dashboard
rmdir /s /q node_modules
npm install
npm install jspdf jspdf-autotable
```

**Pick one method and follow it!**

**You got this! 🚀**
