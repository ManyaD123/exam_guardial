# 🌐 USE CLOUD MONGODB (NO INSTALLATION NEEDED)

## **If you don't want to install MongoDB or Docker:**

### **Step 1: Create Free MongoDB Atlas Account**

1. Go to: https://www.mongodb.com/cloud/atlas/register
2. Sign up with your email (it's FREE)
3. Choose **"Free Shared"** tier
4. Click **"Create"**

### **Step 2: Create a Cluster**

1. Choose **AWS** as provider
2. Choose closest region to you
3. Cluster Name: `exam-guardrail`
4. Click **"Create Cluster"** (takes 3-5 minutes)

### **Step 3: Create Database User**

1. Click **"Database Access"** (left sidebar)
2. Click **"Add New Database User"**
3. Username: `examuser`
4. Password: `exampass123` (or choose your own)
5. Click **"Add User"**

### **Step 4: Allow Network Access**

1. Click **"Network Access"** (left sidebar)
2. Click **"Add IP Address"**
3. Click **"Allow Access from Anywhere"** (for testing)
4. Click **"Confirm"**

### **Step 5: Get Connection String**

1. Click **"Database"** (left sidebar)
2. Click **"Connect"** on your cluster
3. Choose **"Connect your application"**
4. Copy the connection string (looks like):
   ```
   mongodb+srv://examuser:<password>@cluster0.xxxxx.mongodb.net/?retryWrites=true&w=majority
   ```
5. Replace `<password>` with your actual password

### **Step 6: Update Your Project**

1. Open: `C:\Users\Shree\Desktop\exam_guard\backend\.env`
2. Find the line: `MONGODB_URI=mongodb://localhost:27017/exam_guardrail`
3. Replace it with your connection string:
   ```
   MONGODB_URI=mongodb+srv://examuser:exampass123@cluster0.xxxxx.mongodb.net/exam_guardrail?retryWrites=true&w=majority
   ```
4. Save the file

### **Step 7: Run Your Project**

Now you can run without MongoDB installed:

```bash
# Just start backend and frontend (no MongoDB needed)
cd C:\Users\Shree\Desktop\exam_guard\backend
npm start

# In another terminal
cd C:\Users\Shree\Desktop\exam_guard\frontend\sentinel-client
npm start

# In another terminal
cd C:\Users\Shree\Desktop\exam_guard\frontend\admin-dashboard
set PORT=3001
npm start
```

---

## ✅ **BENEFITS OF CLOUD MONGODB:**

- ✅ No installation needed
- ✅ Works from anywhere
- ✅ Free forever (512 MB storage)
- ✅ Automatic backups
- ✅ No local resources used

---

## 🎯 **WHICH OPTION IS BEST?**

| Option | Time | Difficulty | Best For |
|--------|------|------------|----------|
| **Install MongoDB** | 5 min | Easy | Local development |
| **Install Docker** | 10 min | Medium | Multiple projects |
| **Use Cloud (Atlas)** | 10 min | Easy | No installation |

**Choose based on your preference!**
