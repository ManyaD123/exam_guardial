const mongoose = require('mongoose');

const examSchema = new mongoose.Schema({
  title: { type: String, required: true },
  description: String,
  duration: { type: Number, required: true }, // in minutes
  start_time: Date,
  end_time: Date,
  created_by: String,
  settings: {
    fullscreen_required: { type: Boolean, default: true },
    webcam_required: { type: Boolean, default: true },
    tab_switch_allowed: { type: Boolean, default: false },
    max_violations: { type: Number, default: 10 }
  },
  created_at: { type: Date, default: Date.now }
});

module.exports = mongoose.model('Exam', examSchema);
