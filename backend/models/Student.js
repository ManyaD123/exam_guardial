const mongoose = require('mongoose');

const studentSchema = new mongoose.Schema({
  name: { type: String, required: true },
  email: { type: String, required: true, unique: true },
  exam_id: { type: String, required: true },
  trust_score: { type: Number, default: 100 },
  session_id: { type: String },
  location: {
    latitude: Number,
    longitude: Number
  },
  ip_address: String,
  created_at: { type: Date, default: Date.now },
  exam_started_at: Date,
  exam_ended_at: Date,
  status: { type: String, enum: ['active', 'completed', 'flagged'], default: 'active' }
});

module.exports = mongoose.model('Student', studentSchema);
