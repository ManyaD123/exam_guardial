# 🚀 ONE-CLICK SETUP - START HERE!

## ⚡ FASTEST WAY TO RUN THE PROJECT

### **Option 1: Fully Automated (Recommended)**

1. Go to: `C:\Users\Shree\Desktop\exam_guard`
2. **Double-click**: `INSTALL_AND_RUN.bat`
3. Wait 30-60 seconds
4. Browser will open automatically!

**That's it!** Everything installs and runs automatically.

---

### **Option 2: Detailed Setup with Checks**

1. Go to: `C:\Users\Shree\Desktop\exam_guard`
2. **Double-click**: `SETUP_AND_RUN.bat`
3. Follow the on-screen instructions
4. Browser opens automatically

This version shows detailed progress and checks.

---

## 🎯 WHAT HAPPENS AUTOMATICALLY

✅ Checks if Node.js is installed
✅ Checks if MongoDB is installed
✅ Creates all configuration files (.env)
✅ Installs all dependencies (npm install)
✅ Creates database directories
✅ Starts MongoDB
✅ Starts Backend Server
✅ Starts Student Portal
✅ Starts Admin Dashboard
✅ Opens browsers automatically

---

## 📍 AFTER SETUP

Your applications will be available at:

- **Student Portal**: http://localhost:3000
- **Admin Dashboard**: http://localhost:3001
- **Backend API**: http://localhost:5000

---

## 🧪 QUICK TEST

### 1. Register a Student
- Open: http://localhost:3000
- Enter:
  - Name: John Doe
  - Email: john@test.com
  - Exam ID: TEST-001
- Click "Start Exam"

### 2. View Admin Dashboard
- Open: http://localhost:3001
- See John Doe in the list
- Watch violations in real-time

### 3. Trigger Violations
On student page:
- Press `Ctrl+C` (copy attempt)
- Switch to another tab
- Resize window
- Right-click

### 4. View Report
On admin dashboard:
- Click "View Report" on John Doe
- See trust score and violations

---

## ⚠️ PREREQUISITES

Before running the automated scripts, make sure you have:

### Required:
- ✅ **Node.js 18+** - [Download](https://nodejs.org/)
- ✅ **npm** (comes with Node.js)

### Optional (one of these):
- ✅ **MongoDB 7.0+** - [Download](https://www.mongodb.com/try/download/community)
- OR
- ✅ **Docker** - [Download](https://www.docker.com/products/docker-desktop/)

### For AI Proctor (Optional):
- ✅ **Python 3.9+** - [Download](https://www.python.org/downloads/)

---

## 🔧 MANUAL COMMANDS (If Automated Scripts Don't Work)

### Check Prerequisites:
```bash
node --version
npm --version
mongod --version
python --version
```

### Install Dependencies Manually:
```bash
# Backend
cd backend
npm install

# Student Portal
cd frontend\sentinel-client
npm install

# Admin Dashboard
cd frontend\admin-dashboard
npm install
```

### Start Services Manually:
```bash
# Terminal 1 - MongoDB
mongod --dbpath data\db

# Terminal 2 - Backend
cd backend
npm start

# Terminal 3 - Student Portal
cd frontend\sentinel-client
npm start

# Terminal 4 - Admin Dashboard
cd frontend\admin-dashboard
set PORT=3001
npm start
```

---

## 🆘 TROUBLESHOOTING

### "Node.js not found"
- Install Node.js from: https://nodejs.org/
- Restart your computer
- Run the script again

### "MongoDB not found"
- Install MongoDB from: https://www.mongodb.com/try/download/community
- OR install Docker and the script will use Docker automatically

### "Port already in use"
```bash
# Kill process on port 5000
netstat -ano | findstr :5000
taskkill /PID <PID_NUMBER> /F
```

### Services not starting
- Close all terminal windows
- Restart your computer
- Run `INSTALL_AND_RUN.bat` again

---

## 🎉 YOU'RE READY!

Just **double-click** one of these files:

1. **`INSTALL_AND_RUN.bat`** ← Start here (simplest)
2. **`SETUP_AND_RUN.bat`** ← Detailed version
3. **`start.bat`** ← Quick start (if already installed)

The system will:
- Install everything
- Start all services
- Open your browser
- Be ready to use!

**No coding required. No terminal commands. Just double-click!** 🚀
