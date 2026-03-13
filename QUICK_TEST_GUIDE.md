# 🧪 QUICK TEST GUIDE

## ✅ TEST ALL FIXES

### Test 1: F12 Key
```
1. Start exam at http://localhost:3000
2. Press F12
3. ✅ Should see "Blocked: F12 key"
4. ✅ DevTools should NOT open
```

### Test 2: PrintScreen Key
```
1. In exam, press PrintScreen
2. ✅ Should see "Blocked: Print Screen"
```

### Test 3: No Duplicate Violations
```
1. Press Ctrl+C 5 times rapidly
2. ✅ Should only log once
3. Wait 3 seconds
4. Press Ctrl+C again
5. ✅ Should log again
```

### Test 4: Multiple Faces (AI)
```
1. Run: python ai-proctor/face_detection_fixed.py student123
2. Have 2 people in camera
3. ✅ Should show "MULTIPLE FACES: 2" in red
4. ✅ Check admin dashboard for violation
```

### Test 5: Looking Away (AI)
```
1. Run: python ai-proctor/face_detection_fixed.py student123
2. Look left for 3+ seconds
3. ✅ Should show "LOOKING AWAY!" in orange
4. ✅ Check admin dashboard for violation
```

### Test 6: Phone Detection (AI)
```
1. Run: python ai-proctor/phone_detection_fixed.py student123
2. Hold phone in front of camera
3. ✅ Should draw red box around phone
4. ✅ Should show "cell phone 0.XX"
5. ✅ Check admin dashboard for violation
```

### Test 7: External Audio
```
1. Start exam
2. Play music or talk loudly
3. Wait 2 seconds
4. ✅ Should see "External audio detected"
```

---

## 🎯 QUICK COMMANDS

### Start System:
```bash
# Terminal 1
cd backend && npm start

# Terminal 2
cd frontend\sentinel-client && npm start

# Terminal 3
cd frontend\admin-dashboard && npm start
```

### Test AI:
```bash
# Terminal 4
cd ai-proctor
python face_detection_fixed.py student123

# Terminal 5
cd ai-proctor
python phone_detection_fixed.py student123
```

---

## ✅ SUCCESS INDICATORS

You'll know it's working when:

✅ F12 blocked
✅ PrintScreen blocked
✅ No duplicate violations
✅ Multiple faces detected
✅ Looking away detected
✅ Phone detected
✅ Audio detected
✅ All violations in admin dashboard

---

**All 19 violations should now work perfectly!** 🎉
