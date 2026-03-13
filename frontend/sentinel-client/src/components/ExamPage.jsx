import React, { useEffect, useState, useRef } from 'react';
import ViolationLogger from '../utils/ViolationLogger';
import FullscreenManager from '../utils/FullscreenManager';

const ExamPage = ({ studentId, examId, onExamEnd }) => {
  const [violations, setViolations] = useState([]);
  const [isRecording, setIsRecording] = useState(false);
  const [webcamStream, setWebcamStream] = useState(null);
  
  const violationLoggerRef = useRef(null);
  const fullscreenManagerRef = useRef(null);
  const tabSwitchTimeRef = useRef(null);
  const idleTimerRef = useRef(null);
  const lastActivityRef = useRef(Date.now());
  const mediaRecorderRef = useRef(null);
  const videoRef = useRef(null);

  useEffect(() => {
    // Initialize violation logger
    violationLoggerRef.current = new ViolationLogger(
      studentId,
      process.env.REACT_APP_BACKEND_URL || 'http://localhost:5000'
    );

    // Initialize fullscreen manager
    fullscreenManagerRef.current = new FullscreenManager(() => {
      violationLoggerRef.current.log('fullscreen_exit');
      addViolation('Fullscreen Exit');
    });
    fullscreenManagerRef.current.init();

    // Start exam in fullscreen
    fullscreenManagerRef.current.enter();

    // Initialize webcam
    initWebcam();

    // Setup all monitors
    setupTabSwitchMonitor();
    setupWindowResizeMonitor();
    setupKeyboardMonitor();
    setupIdleMonitor();
    setupDevToolsMonitor();
    setupLocationMonitor();

    return () => {
      cleanup();
    };
  }, [studentId]);

  const initWebcam = async () => {
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ 
        video: true, 
        audio: false 
      });
      setWebcamStream(stream);
      if (videoRef.current) {
        videoRef.current.srcObject = stream;
      }
      startRecording(stream);
    } catch (error) {
      console.error('Webcam error:', error);
      violationLoggerRef.current.log('webcam_denied', 0, { error: error.message });
    }
  };

  const startRecording = (stream) => {
    try {
      const mediaRecorder = new MediaRecorder(stream);
      const chunks = [];

      mediaRecorder.ondataavailable = (e) => {
        if (e.data.size > 0) {
          chunks.push(e.data);
        }
      };

      mediaRecorder.onstop = () => {
        const blob = new Blob(chunks, { type: 'video/webm' });
        // Send to backend or save locally
        console.log('Recording saved:', blob.size, 'bytes');
      };

      mediaRecorder.start();
      mediaRecorderRef.current = mediaRecorder;
      setIsRecording(true);
    } catch (error) {
      console.error('Recording error:', error);
    }
  };

  const setupTabSwitchMonitor = () => {
    const handleVisibilityChange = () => {
      if (document.hidden) {
        tabSwitchTimeRef.current = Date.now();
      } else {
        if (tabSwitchTimeRef.current) {
          const duration = Math.round((Date.now() - tabSwitchTimeRef.current) / 1000);
          violationLoggerRef.current.log('tab_switch', duration);
          addViolation(`Tab Switch – Away for ${duration} seconds`);
          tabSwitchTimeRef.current = null;
        }
      }
    };

    document.addEventListener('visibilitychange', handleVisibilityChange);
  };

  const setupWindowResizeMonitor = () => {
    const checkWindowSize = () => {
      const screenArea = window.screen.width * window.screen.height;
      const windowArea = window.innerWidth * window.innerHeight;
      const percentage = (windowArea / screenArea) * 100;

      if (percentage < 80) {
        violationLoggerRef.current.log('window_resize', 0, {
          percentage: percentage.toFixed(2),
          width: window.innerWidth,
          height: window.innerHeight
        });
        addViolation('Window resized to suspicious size');
      }
    };

    window.addEventListener('resize', checkWindowSize);
  };

  const setupKeyboardMonitor = () => {
    const handleKeyDown = (e) => {
      const forbidden = [
        { key: 'c', ctrl: true, type: 'copy_attempt' },
        { key: 'v', ctrl: true, type: 'paste_attempt' },
        { key: 'x', ctrl: true, type: 'cut_attempt' },
        { key: 'u', ctrl: true, type: 'view_source_attempt' },
        { key: 'F12', ctrl: false, type: 'f12_attempt' },
        { key: 'PrintScreen', ctrl: false, type: 'print_screen_attempt' }
      ];

      for (const rule of forbidden) {
        if (e.key === rule.key && (rule.ctrl ? e.ctrlKey : true)) {
          e.preventDefault();
          violationLoggerRef.current.log(rule.type);
          addViolation(`Blocked: ${rule.type.replace('_', ' ')}`);
          return;
        }
      }

      // Update last activity
      lastActivityRef.current = Date.now();
    };

    const handleContextMenu = (e) => {
      e.preventDefault();
      violationLoggerRef.current.log('right_click_attempt');
      addViolation('Right-click blocked');
    };

    document.addEventListener('keydown', handleKeyDown);
    document.addEventListener('contextmenu', handleContextMenu);
  };

  const setupIdleMonitor = () => {
    const checkIdle = () => {
      const idleTime = Math.round((Date.now() - lastActivityRef.current) / 1000);
      if (idleTime > 60) {
        violationLoggerRef.current.log('idle_detected', idleTime);
        addViolation(`User idle for ${idleTime} seconds`);
        lastActivityRef.current = Date.now(); // Reset to avoid spam
      }
    };

    const updateActivity = () => {
      lastActivityRef.current = Date.now();
    };

    document.addEventListener('mousemove', updateActivity);
    document.addEventListener('keypress', updateActivity);
    
    idleTimerRef.current = setInterval(checkIdle, 30000); // Check every 30s
  };

  const setupDevToolsMonitor = () => {
    const checkDevTools = () => {
      const widthThreshold = window.outerWidth - window.innerWidth > 160;
      const heightThreshold = window.outerHeight - window.innerHeight > 160;

      if (widthThreshold || heightThreshold) {
        violationLoggerRef.current.log('devtools_opened');
        addViolation('Developer tools detected');
      }
    };

    setInterval(checkDevTools, 5000);
  };

  const setupLocationMonitor = () => {
    if ('geolocation' in navigator) {
      navigator.geolocation.getCurrentPosition(
        (position) => {
          violationLoggerRef.current.socket.emit('location_update', {
            student_id: studentId,
            latitude: position.coords.latitude,
            longitude: position.coords.longitude
          });
        },
        (error) => console.error('Location error:', error)
      );

      // Check location every 5 minutes
      setInterval(() => {
        navigator.geolocation.getCurrentPosition(
          (position) => {
            violationLoggerRef.current.socket.emit('location_update', {
              student_id: studentId,
              latitude: position.coords.latitude,
              longitude: position.coords.longitude
            });
          }
        );
      }, 300000);
    }
  };

  const addViolation = (message) => {
    setViolations(prev => [...prev, { message, time: new Date().toLocaleTimeString() }]);
  };

  const cleanup = () => {
    if (violationLoggerRef.current) {
      violationLoggerRef.current.disconnect();
    }
    if (fullscreenManagerRef.current) {
      fullscreenManagerRef.current.cleanup();
    }
    if (idleTimerRef.current) {
      clearInterval(idleTimerRef.current);
    }
    if (webcamStream) {
      webcamStream.getTracks().forEach(track => track.stop());
    }
    if (mediaRecorderRef.current && isRecording) {
      mediaRecorderRef.current.stop();
    }
  };

  const handleEndExam = () => {
    cleanup();
    onExamEnd();
  };

  return (
    <div className="min-h-screen bg-gray-900 text-white p-8">
      <div className="max-w-6xl mx-auto">
        {/* Header */}
        <div className="bg-gray-800 rounded-lg p-6 mb-6 flex justify-between items-center">
          <div>
            <h1 className="text-3xl font-bold mb-2">Exam in Progress</h1>
            <p className="text-gray-400">Student ID: {studentId} | Exam ID: {examId}</p>
          </div>
          <div className="flex items-center gap-4">
            <div className="flex items-center gap-2">
              <div className={`w-3 h-3 rounded-full ${isRecording ? 'bg-red-500 animate-pulse' : 'bg-gray-500'}`}></div>
              <span className="text-sm">Recording</span>
            </div>
            <button
              onClick={handleEndExam}
              className="bg-red-600 hover:bg-red-700 px-6 py-2 rounded-lg font-semibold"
            >
              End Exam
            </button>
          </div>
        </div>

        {/* Main Content */}
        <div className="grid grid-cols-3 gap-6">
          {/* Exam Area */}
          <div className="col-span-2 bg-gray-800 rounded-lg p-6">
            <h2 className="text-xl font-bold mb-4">Exam Questions</h2>
            <div className="space-y-4">
              <div className="bg-gray-700 p-4 rounded">
                <p className="font-semibold mb-2">Question 1:</p>
                <p className="text-gray-300">What is the capital of France?</p>
                <textarea 
                  className="w-full mt-3 p-3 bg-gray-600 rounded text-white"
                  rows="3"
                  placeholder="Type your answer here..."
                ></textarea>
              </div>
              <div className="bg-gray-700 p-4 rounded">
                <p className="font-semibold mb-2">Question 2:</p>
                <p className="text-gray-300">Explain the concept of recursion.</p>
                <textarea 
                  className="w-full mt-3 p-3 bg-gray-600 rounded text-white"
                  rows="3"
                  placeholder="Type your answer here..."
                ></textarea>
              </div>
            </div>
          </div>

          {/* Sidebar */}
          <div className="space-y-6">
            {/* Webcam */}
            <div className="bg-gray-800 rounded-lg p-4">
              <h3 className="font-bold mb-3">Webcam Monitor</h3>
              <video
                ref={videoRef}
                autoPlay
                muted
                className="w-full rounded bg-black"
              />
            </div>

            {/* Violations */}
            <div className="bg-gray-800 rounded-lg p-4">
              <h3 className="font-bold mb-3">Violations Log</h3>
              <div className="space-y-2 max-h-64 overflow-y-auto">
                {violations.length === 0 ? (
                  <p className="text-gray-400 text-sm">No violations detected</p>
                ) : (
                  violations.map((v, i) => (
                    <div key={i} className="bg-red-900/30 border border-red-500 rounded p-2 text-sm">
                      <p className="text-red-300">{v.message}</p>
                      <p className="text-gray-400 text-xs">{v.time}</p>
                    </div>
                  ))
                )}
              </div>
            </div>
          </div>
        </div>

        {/* Warning Banner */}
        <div className="mt-6 bg-yellow-900/30 border border-yellow-500 rounded-lg p-4">
          <p className="text-yellow-300 text-center">
            ⚠️ This exam is being monitored. Any suspicious activity will be logged and may affect your credibility score.
          </p>
        </div>
      </div>
    </div>
  );
};

export default ExamPage;
