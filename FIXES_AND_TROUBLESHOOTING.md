# 🔧 COMPLETE FIXES & TROUBLESHOOTING GUIDE

## 🎯 COMMON ISSUES AND SOLUTIONS

---

## ❌ ISSUE 1: Backend Won't Start

### Symptoms:
- Error: "Cannot find module"
- Error: "Port already in use"
- Backend crashes immediately

### Solutions:

#### Fix 1.1: Missing Dependencies
```bash
cd backend
rmdir /s /q node_modules
del package-lock.json
npm cache clean --force
npm install
npm start
```

#### Fix 1.2: Port Already in Use
```bash
# Find process using port 5000
netstat -ano | findstr :5000

# Kill the process (replace XXXX with PID)
taskkill /PID XXXX /F

# Or use a different port
# Edit backend/.env
PORT=5001
```

#### Fix 1.3: Missing .env File
```bash
cd backend
copy .env.example .env
```

Then edit `.env`:
```env
PORT=5000
FRONTEND_URL=http://localhost:3000
JWT_SECRET=your_secret_key_change_this
NODE_ENV=development
```

---

## ❌ ISSUE 2: Frontend Won't Start

### Symptoms:
- "npm start" fails
- Blank white screen
- "Module not found" errors

### Solutions:

#### Fix 2.1: Reinstall Dependencies
```bash
cd frontend/sentinel-client
rmdir /s /q node_modules
del package-lock.json
npm cache clean --force
npm install
npm start
```

#### Fix 2.2: Port Conflict
If port 3000 is in use:
```bash
# When prompted, type Y to use different port
# Or kill the process
netstat -ano | findstr :3000
taskkill /PID XXXX /F
```

#### Fix 2.3: Missing Environment Variables
Create `frontend/sentinel-client/.env`:
```env
REACT_APP_BACKEND_URL=http://localhost:5000
```

#### Fix 2.4: Tailwind CSS Not Working
```bash
cd frontend/sentinel-client
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p
```

---

## ❌ ISSUE 3: Admin Dashboard Won't Start

### Symptoms:
- Dashboard shows errors
- Can't access localhost:3001
- PDF generation fails

### Solutions:

#### Fix 3.1: Reinstall with PDF Dependencies
```bash
cd frontend/admin-dashboard
rmdir /s /q node_modules
del package-lock.json
npm install
npm install jspdf jspdf-autotable
npm start
```

#### Fix 3.2: Port Configuration
Create `frontend/admin-dashboard/.env`:
```env
REACT_APP_BACKEND_URL=http://localhost:5000
PORT=3001
```

---

## ❌ ISSUE 4: WebSocket Connection Failed

### Symptoms:
- Violations not appearing in real-time
- "WebSocket connection failed" in console
- Students not showing in admin dashboard

### Solutions:

#### Fix 4.1: Check Backend is Running
```bash
# Test backend health
curl http://localhost:5000/api/health

# Should return: {"status":"OK"}
```

#### Fix 4.2: CORS Configuration
Edit `backend/server.js` - ensure CORS is configured:
```javascript
const cors = require('cors');

app.use(cors({
  origin: ['http://localhost:3000', 'http://localhost:3001'],
  credentials: true
}));

const io = socketIO(server, {
  cors: {
    origin: ['http://localhost:3000', 'http://localhost:3001'],
    methods: ['GET', 'POST'],
    credentials: true
  }
});
```

#### Fix 4.3: Check Socket.IO Versions Match
Backend and frontend should use compatible versions:
```bash
# Backend
cd backend
npm list socket.io

# Frontend
cd frontend/sentinel-client
npm list socket.io-client

# Both should be 4.x.x
```

---

## ❌ ISSUE 5: Violations Not Being Logged

### Symptoms:
- Tab switches not detected
- Keyboard blocks not working
- No violations in admin dashboard

### Solutions:

#### Fix 5.1: Check Browser Console
Press F12 in student interface and check for errors

#### Fix 5.2: Verify ViolationLogger Connection
Add debug logging to `frontend/sentinel-client/src/utils/ViolationLogger.js`:
```javascript
constructor(studentId, serverUrl) {
  this.studentId = studentId;
  this.socket = io(serverUrl);
  this.violations = [];

  this.socket.on('connect', () => {
    console.log('✅ Connected to server:', this.socket.id);
    this.socket.emit('join_exam', { student_id: this.studentId });
  });

  this.socket.on('connect_error', (error) => {
    console.error('❌ Connection error:', error);
  });

  this.socket.on('violation_logged', (data) => {
    console.log('✅ Violation logged:', data);
  });
}
```

#### Fix 5.3: Check Backend Socket Handler
Verify `backend/websocket/socketHandler.js` is properly handling events

---

## ❌ ISSUE 6: Webcam Not Working

### Symptoms:
- Black screen instead of webcam
- "Permission denied" error
- Recording not starting

### Solutions:

#### Fix 6.1: Grant Browser Permissions
1. Click the camera icon in browser address bar
2. Select "Always allow"
3. Refresh the page

#### Fix 6.2: Check Camera Access
```javascript
// Test camera access
navigator.mediaDevices.getUserMedia({ video: true })
  .then(stream => {
    console.log('✅ Camera access granted');
    stream.getTracks().forEach(track => track.stop());
  })
  .catch(error => {
    console.error('❌ Camera error:', error);
  });
```

#### Fix 6.3: Close Other Apps Using Camera
- Close Zoom, Skype, Teams, etc.
- Only one app can use camera at a time

#### Fix 6.4: Use HTTPS (for production)
Webcam requires HTTPS in production. For local testing, localhost is fine.

---

## ❌ ISSUE 7: Fullscreen Not Working

### Symptoms:
- Exam doesn't enter fullscreen
- Fullscreen exits immediately
- Fullscreen violations not logged

### Solutions:

#### Fix 7.1: Browser Compatibility
Some browsers block automatic fullscreen. Add user interaction:
```javascript
// In ExamPage.jsx
const handleStartExam = async () => {
  // User clicked button, now we can request fullscreen
  const success = await fullscreenManagerRef.current.enter();
  if (!success) {
    alert('Please allow fullscreen mode for the exam');
  }
};
```

#### Fix 7.2: Check Browser Support
```javascript
if (!document.fullscreenEnabled) {
  console.error('Fullscreen not supported in this browser');
  // Show warning to user
}
```

---

## ❌ ISSUE 8: Trust Score Not Updating

### Symptoms:
- Score stays at 100
- Score doesn't decrease with violations
- Wrong score calculation

### Solutions:

#### Fix 8.1: Verify Penalty Configuration
Check `backend/controllers/studentController.js`:
```javascript
const PENALTIES = {
  tab_switch: 10,
  window_resize: 5,
  copy_attempt: 15,
  paste_attempt: 15,
  cut_attempt: 15,
  view_source_attempt: 20,
  f12_attempt: 20,
  print_screen_attempt: 10,
  right_click_attempt: 5,
  idle_detected: 5,
  fullscreen_exit: 15,
  devtools_opened: 20,
  multiple_faces: 25,
  face_not_detected: 20,
  looking_away: 10,
  phone_detected: 30,
  location_changed: 25,
  network_changed: 20
};
```

#### Fix 8.2: Force Score Recalculation
```javascript
// In admin dashboard, add refresh button
const refreshScores = async () => {
  await fetchStudents(); // This recalculates scores
};
```

---

## ❌ ISSUE 9: PDF Generation Fails

### Symptoms:
- "jsPDF is not defined"
- PDF downloads but is blank
- Download doesn't start

### Solutions:

#### Fix 9.1: Install PDF Dependencies
```bash
cd frontend/admin-dashboard
npm install jspdf jspdf-autotable --save
```

#### Fix 9.2: Verify Import
Check `frontend/admin-dashboard/src/components/StudentList.jsx`:
```javascript
import jsPDF from 'jspdf';
import 'jspdf-autotable';
```

#### Fix 9.3: Test PDF Generation
```javascript
const testPDF = () => {
  const doc = new jsPDF();
  doc.text('Test PDF', 10, 10);
  doc.save('test.pdf');
};
```

---

## ❌ ISSUE 10: Network Detection Not Working

### Symptoms:
- IP changes not detected
- Network violations not logged
- "Failed to fetch IP" error

### Solutions:

#### Fix 10.1: Check Internet Connection
Network detection requires internet to access api.ipify.org

#### Fix 10.2: Alternative IP Detection Service
If ipify.org is blocked, use alternative:
```javascript
const fetchIPAddress = async () => {
  try {
    // Try primary service
    const response = await fetch('https://api.ipify.org?format=json');
    const data = await response.json();
    return data.ip;
  } catch (error) {
    // Fallback to alternative
    try {
      const response = await fetch('https://api.my-ip.io/ip.json');
      const data = await response.json();
      return data.ip;
    } catch (err) {
      console.error('Failed to fetch IP:', err);
      return null;
    }
  }
};
```

---

## ❌ ISSUE 11: AI Proctor Errors

### Symptoms:
- "No module named cv2"
- "No module named mediapipe"
- Camera not opening in Python

### Solutions:

#### Fix 11.1: Reinstall Python Dependencies
```bash
cd ai-proctor
python -m venv venv
venv\Scripts\activate
pip install --upgrade pip
pip install -r requirements.txt
```

#### Fix 11.2: Install Visual C++ Redistributable
Some Python packages need Visual C++:
- Download from: https://aka.ms/vs/17/release/vc_redist.x64.exe
- Install and restart

#### Fix 11.3: Test OpenCV
```python
import cv2
print(cv2.__version__)

cap = cv2.VideoCapture(0)
if cap.isOpened():
    print("✅ Camera works")
else:
    print("❌ Camera failed")
cap.release()
```

#### Fix 11.4: YOLOv8 Model Download
```bash
cd ai-proctor
python -c "from ultralytics import YOLO; YOLO('yolov8n.pt')"
```

---

## ❌ ISSUE 12: Database Errors

### Symptoms:
- "Cannot read property of undefined"
- Students not saving
- Violations not persisting

### Solutions:

#### Fix 12.1: Check Database Folders Exist
```bash
cd backend
mkdir database\data
```

#### Fix 12.2: Verify File Permissions
Make sure the backend can write to `database/data/` folder

#### Fix 12.3: Reset Database
```bash
cd backend\database\data
del students.json
del violations.json
```

Files will be recreated automatically.

---

## 🔧 COMPLETE RESET PROCEDURE

If nothing works, do a complete reset:

### Step 1: Stop All Services
Close all terminals running the project

### Step 2: Clean Everything
```bash
cd c:\Users\Lenovo\OneDrive\Desktop\final2\exam_guardial

# Clean backend
cd backend
rmdir /s /q node_modules
del package-lock.json

# Clean sentinel-client
cd ..\frontend\sentinel-client
rmdir /s /q node_modules
del package-lock.json

# Clean admin-dashboard
cd ..\admin-dashboard
rmdir /s /q node_modules
del package-lock.json

cd ..\..
```

### Step 3: Reinstall Everything
```bash
# Backend
cd backend
npm install
copy .env.example .env

# Sentinel Client
cd ..\frontend\sentinel-client
npm install
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env

# Admin Dashboard
cd ..\admin-dashboard
npm install
npm install jspdf jspdf-autotable
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env
echo PORT=3001 >> .env

cd ..\..
```

### Step 4: Start Fresh
```bash
# Terminal 1
cd backend
npm start

# Terminal 2
cd frontend\sentinel-client
npm start

# Terminal 3
cd frontend\admin-dashboard
npm start
```

---

## 🧪 VERIFICATION TESTS

### Test 1: Backend Health
```bash
curl http://localhost:5000/api/health
```
Expected: `{"status":"OK"}`

### Test 2: WebSocket Connection
Open browser console on http://localhost:3000
Expected: "Connected to server"

### Test 3: Violation Logging
1. Start exam
2. Press Ctrl+C
3. Check browser console: "🚨 Violation: copy_attempt"
4. Check admin dashboard: violation appears

### Test 4: Trust Score
1. Trigger 3 violations
2. Check admin dashboard
3. Trust score should be < 100

### Test 5: PDF Generation
1. View student report
2. Click "Download PDF"
3. PDF should download and open

---

## 📞 GETTING HELP

### Check Logs

**Backend logs:**
- Look at Terminal 1 output
- Check for red error messages

**Frontend logs:**
- Press F12 in browser
- Check Console tab
- Look for red errors

**Network logs:**
- Press F12 → Network tab
- Check for failed requests (red)

### Common Error Messages

| Error | Solution |
|-------|----------|
| "EADDRINUSE" | Port already in use - kill process |
| "MODULE_NOT_FOUND" | Run npm install |
| "CORS error" | Check backend CORS config |
| "WebSocket failed" | Check backend is running |
| "Permission denied" | Grant camera/location permissions |
| "Cannot read property" | Check data exists |

---

## 🎯 PERFORMANCE OPTIMIZATION

### Issue: Slow Performance

#### Fix: Reduce Monitoring Frequency
```javascript
// In ExamPage.jsx

// Change from:
setInterval(checkDevTools, 5000);

// To:
setInterval(checkDevTools, 10000); // Check every 10s instead of 5s

// Change from:
setInterval(checkIdle, 30000);

// To:
setInterval(checkIdle, 60000); // Check every 60s instead of 30s
```

#### Fix: Optimize WebSocket Messages
```javascript
// Batch violations instead of sending individually
let violationQueue = [];

const queueViolation = (violation) => {
  violationQueue.push(violation);
};

setInterval(() => {
  if (violationQueue.length > 0) {
    socket.emit('violations_batch', violationQueue);
    violationQueue = [];
  }
}, 5000); // Send batch every 5 seconds
```

---

## 🔒 SECURITY FIXES

### Issue: Exposed Secrets

#### Fix: Use Environment Variables
Never commit `.env` files. Always use `.env.example` as template.

```bash
# .gitignore should include:
.env
.env.local
.env.production
```

### Issue: No Authentication

#### Fix: Add JWT Authentication
Already implemented in backend. To enable:

1. Generate strong JWT secret:
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

2. Add to backend/.env:
```env
JWT_SECRET=<generated_secret>
```

3. Implement login endpoint (optional enhancement)

---

## 📊 MONITORING & DEBUGGING

### Enable Debug Mode

#### Backend Debug:
```javascript
// In server.js
const DEBUG = true;

if (DEBUG) {
  app.use((req, res, next) => {
    console.log(`${req.method} ${req.path}`);
    next();
  });
}
```

#### Frontend Debug:
```javascript
// In ViolationLogger.js
const DEBUG = true;

log(type, duration = 0, metadata = {}) {
  if (DEBUG) {
    console.log('🔍 Logging violation:', { type, duration, metadata });
  }
  // ... rest of code
}
```

---

## ✅ FINAL CHECKLIST

Before reporting an issue, verify:

- [ ] Node.js version 18+ installed
- [ ] npm version 9+ installed
- [ ] All dependencies installed (npm install in all 3 folders)
- [ ] .env files created in all folders
- [ ] Backend running on port 5000
- [ ] Sentinel client running on port 3000
- [ ] Admin dashboard running on port 3001
- [ ] No port conflicts
- [ ] Internet connection active (for network detection)
- [ ] Camera permissions granted (for webcam)
- [ ] Browser is Chrome/Edge (recommended)
- [ ] No firewall blocking localhost
- [ ] All terminals show "compiled successfully" or "server running"

---

## 🎉 SUCCESS INDICATORS

You'll know everything is working when:

✅ Backend shows: "🚀 Server running on port 5000"
✅ Student interface shows login page
✅ Admin dashboard shows empty student list
✅ Can register a student
✅ Student appears in admin dashboard
✅ Violations are logged in real-time
✅ Trust score decreases with violations
✅ Can view and download PDF reports
✅ Webcam feed appears in exam interface
✅ All monitoring features work (tab switch, keyboard, etc.)

---

**If you've followed all fixes and still have issues, check the specific error message in the terminal/console and search for it in this document.**
