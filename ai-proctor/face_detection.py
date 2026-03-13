import cv2
import mediapipe as mp
import socketio
import time
import sys

# Socket.IO client
sio = socketio.Client()

# Backend configuration
BACKEND_URL = "http://localhost:5000"
STUDENT_ID = None

# MediaPipe setup
mp_face_detection = mp.solutions.face_detection
mp_face_mesh = mp.solutions.face_mesh
mp_drawing = mp.solutions.drawing_utils

face_detection = mp_face_detection.FaceDetection(
    model_selection=0,
    min_detection_confidence=0.6
)

face_mesh = mp_face_mesh.FaceMesh(
    max_num_faces=2,
    min_detection_confidence=0.6,
    min_tracking_confidence=0.6
)

# Cooldown tracking
last_violation_time = {}
VIOLATION_COOLDOWN = 5


def connect_socket():
    try:
        sio.connect(BACKEND_URL)
        print(f"✅ Connected to backend: {BACKEND_URL}")
    except Exception as e:
        print(f"❌ Socket connection failed: {e}")


def send_violation(violation_type, metadata=None):

    current_time = time.time()

    if violation_type in last_violation_time:
        if current_time - last_violation_time[violation_type] < VIOLATION_COOLDOWN:
            return

    last_violation_time[violation_type] = current_time

    data = {
        "student_id": STUDENT_ID,
        "type": violation_type,
        "metadata": metadata or {}
    }

    sio.emit("webcam_violation", data)
    print(f"🚨 Violation: {violation_type}")


def detect_faces(frame):

    rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
    results = face_detection.process(rgb)

    face_count = 0

    if results.detections:

        face_count = len(results.detections)

        for detection in results.detections:
            bbox = detection.location_data.relative_bounding_box
            h, w, _ = frame.shape

            x = int(bbox.xmin * w)
            y = int(bbox.ymin * h)
            width = int(bbox.width * w)
            height = int(bbox.height * h)

            cv2.rectangle(frame, (x, y), (x + width, y + height), (0,255,0), 2)

    # Violation logic
    if face_count == 0:
        send_violation("face_not_detected")

    elif face_count > 1:
        send_violation("multiple_faces", {"faces": face_count})

    return face_count


def detect_gaze(frame):

    rgb = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
    results = face_mesh.process(rgb)

    if not results.multi_face_landmarks:
        return

    for landmarks in results.multi_face_landmarks:

        left_eye = landmarks.landmark[33]
        right_eye = landmarks.landmark[263]
        nose = landmarks.landmark[1]

        eye_center = (left_eye.x + right_eye.x) / 2
        deviation = abs(eye_center - nose.x)

        if deviation > 0.06:
            send_violation("looking_away", {"deviation": float(deviation)})


def main(student_id):

    global STUDENT_ID
    STUDENT_ID = student_id

    print("🎥 AI Proctor Started")
    print(f"👤 Student: {STUDENT_ID}")

    connect_socket()

    cap = cv2.VideoCapture(0)

    if not cap.isOpened():
        print("❌ Cannot access webcam")
        return

    frame_count = 0

    while True:

        ret, frame = cap.read()
        if not ret:
            break

        frame_count += 1

        if frame_count % 20 == 0:

            face_count = detect_faces(frame)

            if face_count == 1:
                detect_gaze(frame)

        cv2.imshow("AI Proctor", frame)

        if cv2.waitKey(1) & 0xFF == ord("q"):
            break

    cap.release()
    cv2.destroyAllWindows()
    sio.disconnect()

    print("👋 AI Proctor Stopped")


if __name__ == "__main__":

    if len(sys.argv) < 2:
        print("Usage: python face_detection.py <student_id>")
        sys.exit(1)

    main(sys.argv[1])