# 🚀 Complete Setup Guide - Exam Guardrail System

## ✅ All Requirements Verified

This project implements **ALL** required features:

### ✅ Browser Monitoring
- [x] Tab switch detection with duration tracking
- [x] Window resize detection (< 80% screen)
- [x] Keyboard hijacking (Ctrl+C/V/X/U, F12, PrintScreen, Right-click)
- [x] Idle detection (60+ seconds)
- [x] Fullscreen enforcement
- [x] Developer tools detection

### ✅ Real-time Features
- [x] WebSocket violation logging
- [x] Live admin dashboard
- [x] Real-time violation feed
- [x] Trust score calculation

### ✅ AI Proctoring
- [x] Multiple face detection (MediaPipe)
- [x] Face absence detection
- [x] Gaze tracking (looking away)
- [x] Phone detection (YOLOv8)
- [x] Screen recording (MediaRecorder API)

### ✅ Advanced Features
- [x] Location verification (Geolocation API)
- [x] **Network change detection (IP monitoring)** ⭐ NEW
- [x] Credibility report generation
- [x] **PDF report export** ⭐ NEW
- [x] JSON report export
- [x] Violation statistics & charts

---

## 📦 Installation Steps

### Prerequisites
```bash
Node.js 18+
Python 3.9+
npm or yarn
```

### 1️⃣ Backend Setup

```bash
cd backend

# Install dependencies
npm install

# Create environment file
echo PORT=5000 > .env
echo FRONTEND_URL=http://localhost:3000 >> .env

# Start server
npm start
```

**Backend runs on:** `http://localhost:5000`

---

### 2️⃣ Sentinel Client (Student Interface)

```bash
cd frontend/sentinel-client

# Install dependencies
npm install

# Create environment file
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env

# Start application
npm start
```

**Sentinel Client runs on:** `http://localhost:3000`

---

### 3️⃣ Admin Dashboard

```bash
cd frontend/admin-dashboard

# Install dependencies (includes jsPDF for PDF generation)
npm install

# Create environment file
echo REACT_APP_BACKEND_URL=http://localhost:5000 > .env
echo PORT=3001 >> .env

# Start dashboard
npm start
```

**Admin Dashboard runs on:** `http://localhost:3001`

---

### 4️⃣ AI Proctor (Optional)

```bash
cd ai-proctor

# Create virtual environment
python -m venv venv

# Activate (Windows)
venv\Scripts\activate

# Activate (Linux/Mac)
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run face detection
python face_detection.py <student_id>

# Run phone detection (separate terminal)
python phone_detection.py <student_id>
```

---

## 🎯 Usage Guide

### For Students

1. Open `http://localhost:3000`
2. Enter:
   - Name
   - Email
   - Exam ID
3. Click "Start Exam"
4. Grant webcam permission
5. Exam enters fullscreen automatically
6. Complete exam (all violations logged)
7. Click "End Exam"

### For Administrators

1. Open `http://localhost:3001`
2. View live student list with trust scores
3. Monitor real-time violations
4. Click "View Report" for detailed analysis
5. Download reports as:
   - **PDF** (formatted, professional)
   - **JSON** (raw data)

---

## 🔥 New Features Added

### 1. PDF Report Generation

**Location:** Admin Dashboard → Student List → View Report → Download PDF

**Features:**
- Professional formatting
- Trust score with color coding
- Violation summary tables
- Timeline with timestamps
- Auto-generated footer with page numbers

**Implementation:**
- Uses `jspdf` and `jspdf-autotable`
- Generates multi-page reports
- Color-coded trust levels
- Comprehensive violation breakdown

### 2. Network Change Detection

**How it works:**
1. Captures initial IP address when exam starts
2. Checks IP every 2 minutes using `api.ipify.org`
3. Logs violation if IP changes
4. Sends real-time alert to admin dashboard

**Penalty:** -20 points (High severity)

**Use case:** Detects if student switches networks (e.g., using VPN, mobile hotspot)

---

## 📊 Trust Score Algorithm

Starting Score: **100**

| Violation | Penalty | Severity |
|-----------|---------|----------|
| Tab Switch (>5s) | -10 | Medium |
| Window Resize | -5 | Low |
| Copy/Paste/Cut | -15 | High |
| F12/DevTools | -20 | Critical |
| Fullscreen Exit | -15 | High |
| Multiple Faces | -25 | Critical |
| Phone Detected | -30 | Critical |
| **Network Changed** | **-20** | **High** ⭐ |
| Location Changed | -25 | Critical |
| Idle (>60s) | -5 | Low |

**Trust Levels:**
- 90-100: ✅ Safe
- 70-89: ⚠️ Suspicious
- <70: 🚨 High Risk

---

## 🧪 Testing the System

### Test 1: Tab Switch
1. Start exam
2. Press `Alt+Tab` to switch tabs
3. Wait 8 seconds
4. Return to exam
5. Check violation log: "Tab Switch – Away for 8 seconds"

### Test 2: Copy/Paste Block
1. Try `Ctrl+C` on exam text
2. Violation logged: "copy_attempt"
3. Action blocked

### Test 3: Network Change
1. Start exam on WiFi
2. Switch to mobile hotspot
3. Wait 2 minutes
4. Violation logged: "network_changed"

### Test 4: PDF Report
1. Complete exam with violations
2. Admin opens dashboard
3. Click "View Report" on student
4. Click "📄 Download Report (PDF)"
5. PDF opens with formatted report

---

## 🗂️ Project Structure

```
exam_guardial/
├── backend/
│   ├── controllers/
│   │   ├── studentController.js (Trust score calculation)
│   │   └── violationController.js
│   ├── websocket/
│   │   └── socketHandler.js (Network & location monitoring)
│   └── server.js
│
├── frontend/
│   ├── sentinel-client/
│   │   └── src/components/
│   │       └── ExamPage.jsx (Network monitoring added)
│   │
│   └── admin-dashboard/
│       └── src/components/
│           ├── Dashboard.jsx
│           ├── StudentList.jsx (PDF generation added)
│           ├── TrustScoreChart.jsx
│           └── ViolationTimeline.jsx
│
└── ai-proctor/
    ├── face_detection.py
    └── phone_detection.py
```

---

## 🔌 API Endpoints

### Students
- `POST /api/students/register` - Register student
- `GET /api/students` - Get all students
- `GET /api/students/:id` - Get student by ID
- `GET /api/students/:id/report` - Get credibility report
- `POST /api/students/:id/end` - End exam

### Violations
- `POST /api/violations` - Log violation
- `GET /api/violations` - Get all violations
- `GET /api/violations/student/:id` - Get student violations
- `GET /api/violations/stats/all` - Get statistics

### WebSocket Events
- `violation` - Real-time violation logging
- `location_update` - Location tracking
- `network_update` - IP address monitoring ⭐ NEW
- `webcam_violation` - AI-detected violations

---

## 🐛 Troubleshooting

### PDF Not Generating
```bash
cd frontend/admin-dashboard
npm install jspdf jspdf-autotable
npm start
```

### Network Detection Not Working
- Check internet connection
- Verify `api.ipify.org` is accessible
- Check browser console for errors

### WebSocket Connection Failed
```bash
# Restart backend
cd backend
npm start

# Check if port 5000 is available
netstat -ano | findstr :5000
```

---

## 🎉 Hackathon Ready!

This project is **100% complete** with all requirements:

✅ Frontend (React + Tailwind)  
✅ Backend (Node.js + Express + Socket.IO)  
✅ Database (File-based JSON - no MongoDB setup needed)  
✅ AI Monitoring (Python + OpenCV + YOLOv8)  
✅ Real-time Monitoring  
✅ Trust Score Algorithm  
✅ PDF Report Generation ⭐  
✅ Network Change Detection ⭐  
✅ Docker Support  
✅ Complete Documentation  

---

## 📝 Quick Start Commands

```bash
# Terminal 1 - Backend
cd backend && npm install && npm start

# Terminal 2 - Student Interface
cd frontend/sentinel-client && npm install && npm start

# Terminal 3 - Admin Dashboard
cd frontend/admin-dashboard && npm install && npm start

# Terminal 4 - AI Proctor (Optional)
cd ai-proctor && pip install -r requirements.txt
python face_detection.py student123
```

---

## 🏆 Demo Flow

1. **Admin** opens dashboard at `localhost:3001`
2. **Student** opens exam at `localhost:3000`
3. **Student** registers with name/email/exam ID
4. **Student** starts exam (fullscreen + webcam)
5. **Admin** sees student appear in live list
6. **Student** triggers violations (tab switch, copy attempt)
7. **Admin** sees real-time violations appear
8. **Student** ends exam
9. **Admin** clicks "View Report"
10. **Admin** downloads PDF report with all violations

---

**Built with ❤️ for academic integrity**
