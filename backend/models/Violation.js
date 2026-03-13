const mongoose = require('mongoose');

const violationSchema = new mongoose.Schema({
  student_id: { type: mongoose.Schema.Types.ObjectId, ref: 'Student', required: true },
  type: { 
    type: String, 
    required: true,
    enum: [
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
    ]
  },
  timestamp: { type: Date, default: Date.now },
  duration: { type: Number, default: 0 }, // in seconds
  severity: { 
    type: String, 
    enum: ['low', 'medium', 'high', 'critical'],
    required: true 
  },
  metadata: {
    type: mongoose.Schema.Types.Mixed,
    default: {}
  }
});

violationSchema.index({ student_id: 1, timestamp: -1 });

module.exports = mongoose.model('Violation', violationSchema);
