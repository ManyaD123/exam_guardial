# Database Schema Documentation

## Collections

### 1. Students Collection

Stores information about students taking exams.

```javascript
{
  _id: ObjectId,
  name: String (required),
  email: String (required, unique),
  exam_id: String (required),
  trust_score: Number (default: 100),
  session_id: String,
  location: {
    latitude: Number,
    longitude: Number
  },
  ip_address: String,
  created_at: Date (default: now),
  exam_started_at: Date,
  exam_ended_at: Date,
  status: String (enum: ['active', 'completed', 'flagged'], default: 'active')
}
```

**Indexes:**
- email + exam_id (unique compound index)

---

### 2. Violations Collection

Stores all detected violations during exams.

```javascript
{
  _id: ObjectId,
  student_id: ObjectId (ref: 'Student', required),
  type: String (required, enum: [
    'tab_switch',
    'window_resize',
    'copy_attempt',
    'paste_attempt',
    'cut_attempt',
    'view_source_attempt',
    'f12_attempt',
    'print_screen_attempt',
    'right_click_attempt',
    'idle_detected',
    'fullscreen_exit',
    'devtools_opened',
    'multiple_faces',
    'face_not_detected',
    'looking_away',
    'phone_detected',
    'location_changed',
    'network_changed'
  ]),
  timestamp: Date (default: now),
  duration: Number (default: 0), // in seconds
  severity: String (enum: ['low', 'medium', 'high', 'critical'], required),
  metadata: Mixed (default: {})
}
```

**Indexes:**
- student_id + timestamp (compound index, descending on timestamp)

---

### 3. Exams Collection

Stores exam configurations and settings.

```javascript
{
  _id: ObjectId,
  title: String (required),
  description: String,
  duration: Number (required), // in minutes
  start_time: Date,
  end_time: Date,
  created_by: String,
  settings: {
    fullscreen_required: Boolean (default: true),
    webcam_required: Boolean (default: true),
    tab_switch_allowed: Boolean (default: false),
    max_violations: Number (default: 10)
  },
  created_at: Date (default: now)
}
```

---

## Violation Types & Severity Mapping

| Violation Type | Severity | Penalty | Description |
|---------------|----------|---------|-------------|
| tab_switch | medium | -10 | Student switched to another tab |
| window_resize | low | -5 | Browser window resized below 80% |
| copy_attempt | high | -15 | Ctrl+C pressed |
| paste_attempt | high | -15 | Ctrl+V pressed |
| cut_attempt | high | -15 | Ctrl+X pressed |
| view_source_attempt | high | -20 | Ctrl+U pressed |
| f12_attempt | high | -20 | F12 key pressed |
| print_screen_attempt | medium | -10 | Print Screen pressed |
| right_click_attempt | low | -5 | Right-click attempted |
| idle_detected | low | -5 | No activity for 60+ seconds |
| fullscreen_exit | high | -15 | Exited fullscreen mode |
| devtools_opened | critical | -20 | Developer tools detected |
| multiple_faces | critical | -25 | Multiple faces in webcam |
| face_not_detected | high | -20 | No face detected in webcam |
| looking_away | medium | -10 | Student looking away from screen |
| phone_detected | critical | -30 | Phone detected in webcam |
| location_changed | critical | -25 | GPS location changed significantly |
| network_changed | high | -20 | IP address changed |

---

## Sample Queries

### Get all high-risk students
```javascript
db.students.aggregate([
  {
    $lookup: {
      from: 'violations',
      localField: '_id',
      foreignField: 'student_id',
      as: 'violations'
    }
  },
  {
    $match: {
      trust_score: { $lt: 70 }
    }
  }
])
```

### Get violation statistics
```javascript
db.violations.aggregate([
  {
    $group: {
      _id: '$type',
      count: { $sum: 1 },
      avgDuration: { $avg: '$duration' }
    }
  },
  { $sort: { count: -1 } }
])
```

### Get students with most violations
```javascript
db.violations.aggregate([
  {
    $group: {
      _id: '$student_id',
      violationCount: { $sum: 1 }
    }
  },
  { $sort: { violationCount: -1 } },
  { $limit: 10 },
  {
    $lookup: {
      from: 'students',
      localField: '_id',
      foreignField: '_id',
      as: 'student'
    }
  }
])
```

---

## Trust Score Calculation

```javascript
function calculateTrustScore(violations) {
  let score = 100;
  
  const penalties = {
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
  
  violations.forEach(violation => {
    const penalty = penalties[violation.type] || 5;
    
    // Extra penalty for long duration violations
    if (violation.duration > 5) {
      score -= penalty * 1.5;
    } else {
      score -= penalty;
    }
  });
  
  return Math.max(0, Math.round(score));
}
```

---

## Data Retention Policy

- **Active Exams**: Retained indefinitely
- **Completed Exams**: Retained for 1 year
- **Violations**: Retained for 1 year after exam completion
- **Student Data**: Retained according to institutional policy

---

## Backup Strategy

1. Daily automated backups of MongoDB
2. Weekly full system backups
3. Real-time replication for high availability
4. Point-in-time recovery capability

```bash
# Backup command
mongodump --db exam_guardrail --out /backup/$(date +%Y%m%d)

# Restore command
mongorestore --db exam_guardrail /backup/20240101/exam_guardrail
```
