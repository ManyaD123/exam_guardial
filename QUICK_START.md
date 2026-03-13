# ⚡ Quick Setup Guide

## 🚀 Get Started in 5 Minutes

### Prerequisites Check
```bash
node --version    # Should be 18+
npm --version     # Should be 9+
mongod --version  # Should be 7.0+
python --version  # Should be 3.9+ (for AI proctor)
```

---

## Option 1: Docker (Easiest) 🐳

```bash
# 1. Navigate to project
cd exam_guard

# 2. Start everything
docker-compose up -d

# 3. Access the applications
# Sentinel Client: http://localhost:3000
# Admin Dashboard: http://localhost:3001
# Backend API: http://localhost:5000
```

**That's it! Everything is running.**

---

## Option 2: Manual Setup (Full Control) 🛠️

### Step 1: Start MongoDB
```bash
# Create data directory
mkdir data\db

# Start MongoDB
mongod --dbpath data\db
```

### Step 2: Start Backend
```bash
cd backend
npm install
copy .env.example .env
npm start
```
✅ Backend running on http://localhost:5000

### Step 3: Start Sentinel Client
```bash
cd frontend\sentinel-client
npm install
npm start
```
✅ Sentinel Client running on http://localhost:3000

### Step 4: Start Admin Dashboard
```bash
cd frontend\admin-dashboard
npm install
set PORT=3001
npm start
```
✅ Admin Dashboard running on http://localhost:3001

### Step 5: Start AI Proctor (Optional)
```bash
cd ai-proctor
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

# Run after a student registers
python face_detection.py <student_id>
python phone_detection.py <student_id>
```

---

## Option 3: Windows Quick Start 🪟

```bash
# Just double-click
start.bat
```

This will automatically:
- Start MongoDB
- Install dependencies
- Start all services
- Open in separate windows

---

## 🧪 Test the System

### 1. Register a Student
```bash
curl -X POST http://localhost:5000/api/students/register ^
  -H "Content-Type: application/json" ^
  -d "{\"name\":\"John Doe\",\"email\":\"john@test.com\",\"exam_id\":\"TEST-001\"}"
```

### 2. Open Student Portal
- Go to http://localhost:3000
- Enter: John Doe, john@test.com, TEST-001
- Click "Start Exam"

### 3. Trigger Violations
- Press Ctrl+C (copy attempt)
- Switch to another tab
- Try to resize window
- Right-click anywhere
- Press F12

### 4. View Admin Dashboard
- Go to http://localhost:3001
- See real-time violations
- View trust score updates
- Click "View Report" on student

---

## 📋 Verification Checklist

After setup, verify:

- [ ] Backend responds at http://localhost:5000/api/health
- [ ] Sentinel Client loads at http://localhost:3000
- [ ] Admin Dashboard loads at http://localhost:3001
- [ ] MongoDB is running (check with `mongo` command)
- [ ] Can register a student
- [ ] Violations are logged in real-time
- [ ] Admin dashboard shows live updates
- [ ] Can generate credibility report

---

## 🐛 Common Issues

### Port Already in Use
```bash
# Kill process on port 5000
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Or change port in .env files
```

### MongoDB Connection Failed
```bash
# Make sure MongoDB is running
mongod --dbpath data\db

# Or use Docker
docker run -d -p 27017:27017 mongo:7.0
```

### npm install fails
```bash
# Clear cache and retry
npm cache clean --force
npm install
```

### Python dependencies fail
```bash
# Upgrade pip first
python -m pip install --upgrade pip
pip install -r requirements.txt
```

---

## 🎯 Demo Scenario

Perfect for hackathon presentations:

1. **Start System** (1 min)
   ```bash
   docker-compose up -d
   ```

2. **Register Student** (30 sec)
   - Open http://localhost:3000
   - Fill form and start exam

3. **Show Monitoring** (2 min)
   - Open http://localhost:3001 (admin dashboard)
   - Trigger violations on student screen
   - Show real-time updates on admin screen

4. **Show AI Proctor** (1 min)
   ```bash
   python ai-proctor/face_detection.py <student_id>
   ```
   - Show face detection
   - Trigger "multiple faces" by showing photo
   - Show "phone detected" by holding phone

5. **Generate Report** (30 sec)
   - Click "View Report" on admin dashboard
   - Show trust score calculation
   - Download JSON report

**Total Demo Time: 5 minutes**

---

## 📚 Next Steps

1. **Customize**: Edit violation penalties in `backend/controllers/studentController.js`
2. **Add Questions**: Modify exam questions in `frontend/sentinel-client/src/components/ExamPage.jsx`
3. **Styling**: Update Tailwind classes for custom branding
4. **Deploy**: Use Docker Compose on cloud (AWS, Azure, GCP)
5. **Scale**: Add load balancer for multiple backend instances

---

## 🎓 For Hackathon Judges

**Key Features to Highlight:**
- ✅ Real-time violation detection (18 types)
- ✅ AI-powered proctoring (face + object detection)
- ✅ Trust score algorithm (objective credibility)
- ✅ Live admin dashboard with charts
- ✅ Complete audit trail
- ✅ Docker-ready deployment
- ✅ No specialized hardware needed

**Tech Stack:**
- Frontend: React + Tailwind + Socket.IO
- Backend: Node.js + Express + MongoDB
- AI: Python + OpenCV + MediaPipe + YOLOv8
- DevOps: Docker + Docker Compose

**Innovation:**
- Lightweight browser-based monitoring
- No plugins or extensions required
- Works on any device with webcam
- Scalable to 100+ concurrent students

---

## 📞 Support

Check documentation:
- `README.md` - Full documentation
- `API_DOCUMENTATION.md` - API reference
- `FEATURES.md` - Complete feature list
- `database/SCHEMA.md` - Database schema

---

**🎉 You're all set! Start building integrity into online exams.**
