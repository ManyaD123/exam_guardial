import io from 'socket.io-client';

class ViolationLogger {
  constructor(studentId, serverUrl) {
    this.studentId = studentId;
    this.socket = io(serverUrl);
    this.violations = [];

    this.socket.on('connect', () => {
      console.log('Connected to server');
      this.socket.emit('join_exam', { student_id: this.studentId });
    });

    this.socket.on('violation_logged', (data) => {
      console.log('Violation logged:', data);
    });

    this.socket.on('error', (error) => {
      console.error('Socket error:', error);
    });
  }

  log(type, duration = 0, metadata = {}) {
    const violation = {
      student_id: this.studentId,
      type,
      duration,
      metadata,
      timestamp: new Date()
    };

    this.violations.push(violation);
    this.socket.emit('violation', violation);

    console.log(`🚨 Violation: ${type}`, duration ? `(${duration}s)` : '');
  }

  getViolations() {
    return this.violations;
  }

  disconnect() {
    this.socket.disconnect();
  }
}

export default ViolationLogger;
