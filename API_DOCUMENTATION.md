# API Documentation

Base URL: `http://localhost:5000/api`

---

## Authentication

Currently, the API does not require authentication for development. In production, implement JWT-based authentication.

---

## Students API

### Register Student

Register a new student for an exam.

**Endpoint:** `POST /students/register`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "exam_id": "EXAM-2024-001"
}
```

**Response:**
```json
{
  "success": true,
  "student": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "exam_id": "EXAM-2024-001",
    "trust_score": 100,
    "status": "active",
    "exam_started_at": "2024-01-15T10:30:00.000Z"
  }
}
```

---

### Get All Students

Retrieve all registered students with their trust scores.

**Endpoint:** `GET /students`

**Response:**
```json
{
  "success": true,
  "students": [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "John Doe",
      "email": "john@example.com",
      "exam_id": "EXAM-2024-001",
      "trust_score": 85,
      "trust_level": "Suspicious",
      "status": "active"
    }
  ]
}
```

---

### Get Student by ID

Retrieve a specific student's information.

**Endpoint:** `GET /students/:id`

**Response:**
```json
{
  "success": true,
  "student": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "John Doe",
    "email": "john@example.com",
    "exam_id": "EXAM-2024-001",
    "trust_score": 85,
    "status": "active"
  },
  "trust_level": "Suspicious"
}
```

---

### End Exam

Mark an exam as completed for a student.

**Endpoint:** `POST /students/:id/end`

**Response:**
```json
{
  "success": true,
  "student": {
    "_id": "507f1f77bcf86cd799439011",
    "status": "completed",
    "exam_ended_at": "2024-01-15T12:30:00.000Z",
    "trust_score": 85
  }
}
```

---

### Get Credibility Report

Generate a comprehensive credibility report for a student.

**Endpoint:** `GET /students/:id/report`

**Response:**
```json
{
  "success": true,
  "report": {
    "student_name": "John Doe",
    "student_email": "john@example.com",
    "exam_id": "EXAM-2024-001",
    "exam_started_at": "2024-01-15T10:30:00.000Z",
    "exam_ended_at": "2024-01-15T12:30:00.000Z",
    "total_violations": 12,
    "violation_types": {
      "tab_switch": 5,
      "copy_attempt": 3,
      "idle_detected": 2,
      "window_resize": 2
    },
    "total_tab_switches": 5,
    "idle_events": 2,
    "final_trust_score": 85,
    "risk_classification": "Suspicious",
    "violations_timeline": [
      {
        "type": "tab_switch",
        "timestamp": "2024-01-15T10:35:00.000Z",
        "duration": 8,
        "severity": "medium"
      }
    ]
  }
}
```

---

## Violations API

### Log Violation

Log a new violation for a student.

**Endpoint:** `POST /violations`

**Request Body:**
```json
{
  "student_id": "507f1f77bcf86cd799439011",
  "type": "tab_switch",
  "duration": 8,
  "metadata": {
    "additional_info": "value"
  }
}
```

**Response:**
```json
{
  "success": true,
  "violation": {
    "_id": "507f1f77bcf86cd799439012",
    "student_id": "507f1f77bcf86cd799439011",
    "type": "tab_switch",
    "duration": 8,
    "severity": "medium",
    "timestamp": "2024-01-15T10:35:00.000Z"
  }
}
```

---

### Get Violations by Student

Retrieve all violations for a specific student.

**Endpoint:** `GET /violations/student/:student_id`

**Response:**
```json
{
  "success": true,
  "violations": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "student_id": "507f1f77bcf86cd799439011",
      "type": "tab_switch",
      "duration": 8,
      "severity": "medium",
      "timestamp": "2024-01-15T10:35:00.000Z"
    }
  ]
}
```

---

### Get All Violations

Retrieve all violations across all students (limited to 100 most recent).

**Endpoint:** `GET /violations`

**Response:**
```json
{
  "success": true,
  "violations": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "student_id": {
        "_id": "507f1f77bcf86cd799439011",
        "name": "John Doe",
        "email": "john@example.com"
      },
      "type": "tab_switch",
      "duration": 8,
      "severity": "medium",
      "timestamp": "2024-01-15T10:35:00.000Z"
    }
  ]
}
```

---

### Get Violation Statistics

Get aggregated statistics about violations.

**Endpoint:** `GET /violations/stats/all`

**Response:**
```json
{
  "success": true,
  "stats": [
    {
      "_id": "tab_switch",
      "count": 45,
      "avgDuration": 6.5
    },
    {
      "_id": "copy_attempt",
      "count": 23,
      "avgDuration": 0
    }
  ]
}
```

---

## WebSocket Events

Connect to WebSocket server at `http://localhost:5000`

### Client → Server Events

#### join_exam
Join an exam room for real-time updates.

```javascript
socket.emit('join_exam', {
  student_id: '507f1f77bcf86cd799439011'
});
```

#### violation
Log a violation in real-time.

```javascript
socket.emit('violation', {
  student_id: '507f1f77bcf86cd799439011',
  type: 'tab_switch',
  duration: 8,
  metadata: {}
});
```

#### webcam_violation
Log an AI-detected violation.

```javascript
socket.emit('webcam_violation', {
  student_id: '507f1f77bcf86cd799439011',
  type: 'phone_detected',
  metadata: {
    confidence: 0.95
  }
});
```

#### location_update
Update student's location.

```javascript
socket.emit('location_update', {
  student_id: '507f1f77bcf86cd799439011',
  latitude: 40.7128,
  longitude: -74.0060
});
```

---

### Server → Client Events

#### new_violation
Broadcast when a new violation is detected.

```javascript
socket.on('new_violation', (data) => {
  console.log('New violation:', data);
  // data = {
  //   violation: { ... },
  //   student: { ... }
  // }
});
```

#### violation_logged
Confirmation that violation was logged.

```javascript
socket.on('violation_logged', (data) => {
  console.log('Violation logged:', data);
});
```

#### error
Error message from server.

```javascript
socket.on('error', (error) => {
  console.error('Error:', error.message);
});
```

---

## Error Responses

All endpoints return errors in the following format:

```json
{
  "success": false,
  "error": "Error message description"
}
```

### Common HTTP Status Codes

- `200` - Success
- `400` - Bad Request (invalid input)
- `404` - Not Found (resource doesn't exist)
- `500` - Internal Server Error

---

## Rate Limiting

Currently no rate limiting is implemented. In production, consider:
- 100 requests per minute per IP
- 1000 WebSocket messages per minute per connection

---

## CORS Configuration

The API accepts requests from:
- `http://localhost:3000` (Sentinel Client)
- `http://localhost:3001` (Admin Dashboard)

Configure additional origins in `.env`:
```
FRONTEND_URL=http://localhost:3000,http://localhost:3001
```

---

## Example Usage

### JavaScript (Fetch API)

```javascript
// Register student
const response = await fetch('http://localhost:5000/api/students/register', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    name: 'John Doe',
    email: 'john@example.com',
    exam_id: 'EXAM-2024-001'
  })
});

const data = await response.json();
console.log(data);
```

### cURL

```bash
# Register student
curl -X POST http://localhost:5000/api/students/register \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com","exam_id":"EXAM-2024-001"}'

# Get all students
curl http://localhost:5000/api/students

# Get credibility report
curl http://localhost:5000/api/students/507f1f77bcf86cd799439011/report
```

### Python (Requests)

```python
import requests

# Register student
response = requests.post(
    'http://localhost:5000/api/students/register',
    json={
        'name': 'John Doe',
        'email': 'john@example.com',
        'exam_id': 'EXAM-2024-001'
    }
)

data = response.json()
print(data)
```

---

## Testing with Postman

Import this collection to test all endpoints:

1. Create new collection "Exam Guardrail API"
2. Add requests for each endpoint above
3. Set base URL variable: `{{baseUrl}} = http://localhost:5000/api`
4. Test each endpoint with sample data

---

## Health Check

**Endpoint:** `GET /api/health`

**Response:**
```json
{
  "status": "OK",
  "timestamp": "2024-01-15T10:30:00.000Z"
}
```
