# 🔧 TROUBLESHOOTING GUIDE

## ❌ Error: "Operation `students.findOne()` buffering timed out after 10000ms"

### **CAUSE:** MongoDB is not running

### **SOLUTION:**

#### **Option 1: Quick Fix (Recommended)**
1. **Close all terminal windows**
2. Go to: `C:\Users\Shree\Desktop\exam_guard`
3. **Double-click**: `RESTART_ALL.bat`
4. Wait 30-60 seconds
5. Try again

#### **Option 2: Fix MongoDB Only**
1. Go to: `C:\Users\Shree\Desktop\exam_guard`
2. **Double-click**: `FIX_MONGODB.bat`
3. Follow the instructions
4. Restart backend server

#### **Option 3: Manual Fix**

**If you have MongoDB installed:**
```bash
# Open Command Prompt
cd C:\Users\Shree\Desktop\exam_guard
mongod --dbpath data\db
```
Keep this window open, then restart backend.

**If you have Docker installed:**
```bash
# Open Command Prompt
docker run -d --name exam_mongo -p 27017:27017 mongo:7.0
```
Wait 10 seconds, then restart backend.

**If you have neither:**
- Install MongoDB: https://www.mongodb.com/try/download/community
- OR install Docker: https://www.docker.com/products/docker-desktop/

---

## ❌ Error: "Port 5000 already in use"

### **SOLUTION:**
```bash
# Open Command Prompt as Administrator
netstat -ano | findstr :5000
taskkill /PID <PID_NUMBER> /F
```

Or use: `RESTART_ALL.bat` (it kills old processes automatically)

---

## ❌ Error: "Cannot find module" or "npm ERR!"

### **SOLUTION:**
```bash
cd C:\Users\Shree\Desktop\exam_guard

# Reinstall backend
cd backend
rmdir /s /q node_modules
npm install

# Reinstall student portal
cd ..\frontend\sentinel-client
rmdir /s /q node_modules
npm install

# Reinstall admin dashboard
cd ..\admin-dashboard
rmdir /s /q node_modules
npm install
```

---

## ❌ Services start but browser shows "Cannot connect"

### **SOLUTION:**
**Wait longer!** React apps take 30-60 seconds to compile.

Check if services are ready:
- Backend: http://localhost:5000/api/health
- If you see `{"status":"OK"}`, backend is ready
- Wait for React apps to finish compiling

---

## ❌ MongoDB won't start

### **Check if MongoDB is installed:**
```bash
mongod --version
```

### **If not installed:**

**Option A: Install MongoDB**
1. Download: https://www.mongodb.com/try/download/community
2. Install with default settings
3. Run `RESTART_ALL.bat`

**Option B: Use Docker (Easier)**
1. Download: https://www.docker.com/products/docker-desktop/
2. Install and start Docker Desktop
3. Run `RESTART_ALL.bat`

---

## ❌ "EADDRINUSE" error

### **SOLUTION:**
Ports are already in use. Kill all processes:

```bash
# Kill all Node processes
taskkill /F /IM node.exe

# Kill MongoDB
taskkill /F /IM mongod.exe

# Then restart
RESTART_ALL.bat
```

---

## ✅ **RECOMMENDED STARTUP SEQUENCE**

### **First Time Ever:**
1. Install Node.js (if not installed)
2. Install MongoDB OR Docker
3. Run `QUICK_INSTALL.bat`
4. Wait 2-3 minutes

### **Every Time After:**
1. Run `RESTART_ALL.bat`
2. Wait 30-60 seconds
3. Use the application

### **If Problems:**
1. Close all terminal windows
2. Run `RESTART_ALL.bat`
3. Wait 60 seconds
4. Try again

---

## 🆘 **STILL NOT WORKING?**

### **Complete Clean Restart:**

```bash
# 1. Close ALL terminal windows

# 2. Kill all processes
taskkill /F /IM node.exe
taskkill /F /IM mongod.exe

# 3. Stop Docker containers (if using Docker)
docker stop exam_mongo
docker rm exam_mongo

# 4. Navigate to project
cd C:\Users\Shree\Desktop\exam_guard

# 5. Run complete restart
RESTART_ALL.bat

# 6. Wait 60 seconds

# 7. Open browser manually
start http://localhost:3000
```

---

## 📋 **CHECKLIST BEFORE RUNNING**

✅ Node.js installed? (`node --version`)
✅ npm installed? (`npm --version`)
✅ MongoDB OR Docker installed?
✅ No other apps using ports 3000, 3001, 5000, 27017?
✅ All previous terminal windows closed?

---

## 🎯 **QUICK REFERENCE**

| Problem | Solution |
|---------|----------|
| MongoDB timeout | Run `FIX_MONGODB.bat` |
| Port in use | Run `RESTART_ALL.bat` |
| Cannot connect | Wait 60 seconds |
| npm errors | Reinstall dependencies |
| Everything broken | Run `RESTART_ALL.bat` |

---

## 📞 **FILES TO USE**

- **`RESTART_ALL.bat`** ← Use this to fix most problems
- **`FIX_MONGODB.bat`** ← Use this for MongoDB issues
- **`QUICK_INSTALL.bat`** ← Use this for first-time setup
- **`start.bat`** ← Use this for normal startup

---

## ✅ **WORKING CORRECTLY WHEN:**

- Backend shows: "✅ MongoDB Connected" and "🚀 Server running on port 5000"
- Student Portal opens at http://localhost:3000
- Admin Dashboard opens at http://localhost:3001
- You can register a student without errors
- Violations appear in real-time on admin dashboard

---

**Most common issue: MongoDB not running. Solution: Run `RESTART_ALL.bat`** 🚀
