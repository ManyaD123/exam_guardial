import cv2
import socketio
import time
from ultralytics import YOLO

# Socket.IO client
sio = socketio.Client()

# Configuration
BACKEND_URL = 'http://localhost:5000'
STUDENT_ID = None

# Load YOLOv8 model
print("📦 Loading YOLOv8 model...")
model = YOLO('yolov8n.pt')  # Nano model for speed
print("✅ Model loaded")

# Objects to detect
FORBIDDEN_OBJECTS = ['cell phone', 'book', 'laptop']

# Tracking
last_violation_time = {}
VIOLATION_COOLDOWN = 10  # Increased to 10 seconds

def connect_socket():
    try:
        sio.connect(BACKEND_URL)
        print(f"✅ Connected to backend: {BACKEND_URL}")
    except Exception as e:
        print(f"❌ Connection error: {e}")

def send_violation(violation_type, metadata=None):
    current_time = time.time()
    
    if violation_type in last_violation_time:
        if current_time - last_violation_time[violation_type] < VIOLATION_COOLDOWN:
            return
    
    last_violation_time[violation_type] = current_time
    
    violation_data = {
        'student_id': STUDENT_ID,
        'type': violation_type,
        'metadata': metadata or {}
    }
    
    sio.emit('webcam_violation', violation_data)
    print(f"🚨 Violation logged: {violation_type}")

def detect_objects(frame):
    """Detect forbidden objects using YOLOv8"""
    results = model(frame, verbose=False)
    
    detected_objects = []
    
    for result in results:
        boxes = result.boxes
        for box in boxes:
            cls = int(box.cls[0])
            conf = float(box.conf[0])
            label = model.names[cls]
            
            if conf > 0.4 and label in FORBIDDEN_OBJECTS:
                detected_objects.append({
                    'object': label,
                    'confidence': conf
                })
                
                # Log violation
                if label == 'cell phone':
                    send_violation('phone_detected', {'confidence': conf})
                
                # Draw bounding box
                x1, y1, x2, y2 = map(int, box.xyxy[0])
                cv2.rectangle(frame, (x1, y1), (x2, y2), (0, 0, 255), 3)
                cv2.putText(frame, f"{label} {conf:.2f}", (x1, y1-10),
                           cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 0, 255), 2)
    
    return frame, detected_objects

def main(student_id):
    global STUDENT_ID
    STUDENT_ID = student_id
    
    print("📱 Starting AI Proctor - Phone Detection")
    print(f"👤 Student ID: {STUDENT_ID}")
    print("Press 'q' to quit")
    
    connect_socket()
    
    cap = cv2.VideoCapture(0)
    
    if not cap.isOpened():
        print("❌ Cannot open webcam")
        return
    
    # Set camera properties
    cap.set(cv2.CAP_PROP_FRAME_WIDTH, 640)
    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, 480)
    
    print("✅ Webcam opened successfully")
    
    frame_count = 0
    
    while True:
        ret, frame = cap.read()
        if not ret:
            print("❌ Failed to grab frame")
            break
        
        frame_count += 1
        
        # Process every 20 frames for better performance and less duplicates
        if frame_count % 20 == 0:
            frame, detected = detect_objects(frame)
            
            if detected:
                print(f"⚠️ Detected: {detected}")
        
        # Display status
        status_text = "Monitoring..." if frame_count % 10 == 0 else "Idle"
        cv2.putText(frame, status_text, (10, 30),
                   cv2.FONT_HERSHEY_SIMPLEX, 0.7, (0, 255, 0), 2)
        
        cv2.imshow('AI Proctor - Object Detection', frame)
        
        if cv2.waitKey(1) & 0xFF == ord('q'):
            break
    
    cap.release()
    cv2.destroyAllWindows()
    sio.disconnect()
    print("👋 AI Proctor stopped")

if __name__ == "__main__":
    import sys
    
    if len(sys.argv) < 2:
        print("Usage: python phone_detection_fixed.py <student_id>")
        sys.exit(1)
    
    student_id = sys.argv[1]
    main(student_id)
