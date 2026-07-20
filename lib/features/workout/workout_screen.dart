import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import '../../core/constants/colors.dart';
import '../ble/ble_manager.dart';
import '../pose_detection/pose_detector_service.dart';
import '../pose_detection/pose_analyzer.dart';
import 'set_summary_screen.dart';
import 'models/workout_goal.dart';


class WorkoutScreen extends ConsumerStatefulWidget {
  final WorkoutGoal goal;
  const WorkoutScreen({super.key, required this.goal});

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  CameraController? _cameraController;
  final PoseDetectorService _poseDetectorService = PoseDetectorService();
  bool _isProcessing = false;
  bool _setCompleteScheduled = false;
  
  late ExerciseDetector _detector;
  Map<int, PoseLandmark> _currentLandmarks = {};
  String _feedback = "Position yourself";
  int _reps = 0;
  int _currentSet = 1;
  double _currentAccuracy = 100.0;

  StreamSubscription<Map<String, dynamic>>? _sensorSubscription;
  final Map<String, dynamic> _latestSensorData = {};
  final Map<String, int> _setFeedbackCounts = {};
  
  @override
  void initState() {
    super.initState();

    _sensorSubscription = ref.read(bleManagerProvider).sensorDataStream.listen((data) {
    final device = data["device"] as String?;

    if (device == null) return;

    if (mounted) {
      setState(() {
        _latestSensorData[device] = data;
      });
    }
  });

    _initializeDetector();
    _initializeCamera();
  }

  void _initializeDetector() {
    final exerciseName = widget.goal.exerciseName.trim();

    debugPrint("현재 운동 이름: $exerciseName");

    if (exerciseName.contains("데드") ||
        exerciseName.toLowerCase().contains("dead")) {
      _detector = DeadliftDetector(
        calibrationTargetReps: widget.goal.calibrationReps,
        sensorBypassMode: widget.goal.sensorBypassMode,
      );
    debugPrint("DeadliftDetector 선택됨");
    } else if (exerciseName.contains("스쿼트") ||
        exerciseName.toLowerCase().contains("squat")) {
      _detector = SquatDetector();
      debugPrint("SquatDetector 선택됨");
    } else if (exerciseName.contains("숄더") ||
        exerciseName.contains("프레스") ||
        exerciseName.toLowerCase().contains("press")) {
      _detector = ShoulderPressDetector();
      debugPrint("ShoulderPressDetector 선택됨");
    } else {
      _detector = SquatDetector();
      debugPrint("기본값으로 SquatDetector 선택됨");
    }
  }

  bool get _isDeadliftExercise {
    final name = widget.goal.exerciseName;
    return name.contains("데드") || name.toLowerCase().contains("dead");
  }

  void _recordSetFeedback(String message) {
    final text = message.trim();

    if (text.isEmpty) return;

    // 세트 요약에 필요 없는 진행 안내 문구는 제외
    if (text.contains("좋은 데드리프트")) return;
    if (text.contains("데드리프트 수행 중")) return;
    if (text.contains("충분히 내려갔습니다")) return;
    if (text.contains("기준 동작")) return;
    if (text.contains("하단 자세")) return;
    if (text.contains("시작하세요")) return;

    _setFeedbackCounts.update(
      text,
      (count) => count + 1,
      ifAbsent: () => 1,
    );
  }

  String _buildSetSummaryFeedback() {
    if (_setFeedbackCounts.isEmpty) {
      return "이번 세트에서는 큰 안정도 문제가 감지되지 않았습니다. 현재 리듬을 유지하세요.";
    }

    return _setFeedbackCounts.entries.map((entry) {
      final countText = entry.value > 1 ? " (${entry.value}회)" : "";
      return "• ${entry.key}$countText";
    }).join("\n");
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;
    
    // Use front camera for fitness
    final frontCamera = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _cameraController = CameraController(
      frontCamera,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.nv21 : ImageFormatGroup.bgra8888,
    );

    try {
      await _cameraController!.initialize();
      if (!mounted) return;

      _cameraController!.startImageStream((image) {
        if (!_isProcessing) {
          _processImage(image, frontCamera);
        }
      });
    } catch (e) {
      debugPrint("Camera initialization error: $e");
    }

    setState(() {});
  }

  Future<void> _processImage(CameraImage image, CameraDescription camera) async {
    _isProcessing = true;
    
    try {
      final landmarks = await _poseDetectorService.processImage(image, camera);
      
      if (mounted) {
        setState(() {
          _currentLandmarks = landmarks;

          final previousReps = _reps;

          _detector.analyze(landmarks, _latestSensorData);
          _feedback = _detector.feedback;
          _reps = _detector.repCount;
          _currentAccuracy = _detector.accuracy;

          if (_isDeadliftExercise && _reps > previousReps) {
            _recordSetFeedback(_feedback);
          }

          // Auto-finish set if goal reached
          if (_reps >= widget.goal.repsPerSet && !_setCompleteScheduled) {
            _setCompleteScheduled = true;

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              _onSetComplete();
            });
          }
        });
      }
    } catch (e) {
      debugPrint("Image processing error: $e");
    }
    
    _isProcessing = false;
  }

  void _onSetComplete() {
    if (!mounted) return;

    _cameraController?.stopImageStream();
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SetSummaryScreen(
          exerciseName: widget.goal.exerciseName,
          reps: _reps,
          accuracy: _currentAccuracy,
          currentSet: _currentSet,
          totalSets: widget.goal.sets,
          feedback: _buildSetSummaryFeedback(),
        ),
      ),
    ).then((_) {
      // Logic after returning from summary (e.g., start next set or stay finished)
      if (_currentSet < widget.goal.sets) {
        setState(() {
          _currentSet++;
          _reps = 0;
          _setFeedbackCounts.clear();
          _setCompleteScheduled = false;
          _detector.resetForNextSet();
        });
        _cameraController?.startImageStream((image) {
          if (!_isProcessing) {
            _processImage(image, _cameraController!.description);
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _sensorSubscription?.cancel();
    _cameraController?.dispose();
    _poseDetectorService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final kneeAngle = _detector.angles["knee"];
    final torsoLean = _detector.angles["torsoLean"];
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera Preview
          CameraPreview(_cameraController!),
          
          // Skeleton Overlay (CustomPainter)
          CustomPaint(
            painter: PosePainter(_currentLandmarks, _cameraController!.value.previewSize!, MediaQuery.of(context).size),
          ),
          
          // Top Overlay: Exercise Info
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.goal.exerciseName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                          Text("세트 $_currentSet/${widget.goal.sets}", style: TextStyle(color: Colors.white.withOpacity(0.7))),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white, size: 30),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildBigStat("00:20", "시간"), // Timer logic can be added later
                      _buildBigStat("$_reps/${widget.goal.repsPerSet}", "횟수"),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Overlay: Real-time Feedback
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.primary.withValues(alpha: 0.5)),
                    ),
                    child: Text(
                      _feedback,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSmallStat("정확도", "${_currentAccuracy.toInt()}%"),
                      _buildSmallStat("상태", _currentLandmarks.isEmpty ? "감지 중..." : "정상"),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSmallStat(
                        "무릎각도",
                        kneeAngle == null ? "-" : "${kneeAngle.toStringAsFixed(0)}°",
                      ),
                      _buildSmallStat(
                        "상체각도",
                        torsoLean == null ? "-" : "${torsoLean.toStringAsFixed(0)}°",
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildSensorText("waist", "허리"),
                  const SizedBox(height: 4),
                  _buildSensorText("leftWrist", "왼손"),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _setCompleteScheduled
                        ? null
                        : () {
                            _setCompleteScheduled = true;
                            _onSetComplete();
                          },
                    child: const Text("세트 종료"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBigStat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: AppColors.primary)),
        Text(label, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }

  Widget _buildSmallStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }
  Widget _buildSensorText(String sensorId, String sensorName) {
    final data = _latestSensorData[sensorId] as Map<String, dynamic>?;

    if (data == null || data.isEmpty) {
      return Text(
        "$sensorName 센서 대기 중",
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 12,
        ),
      );
    }

    final ax = (data["ax"] as num?)?.toDouble() ?? 0;
    final ay = (data["ay"] as num?)?.toDouble() ?? 0;
    final az = (data["az"] as num?)?.toDouble() ?? 0;

    return Text(
      "$sensorName 센서 X: ${ax.toStringAsFixed(2)}  "
      "Y: ${ay.toStringAsFixed(2)}  "
      "Z: ${az.toStringAsFixed(2)}",
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 12,
      ),
    );
  }
}

class PosePainter extends CustomPainter {
  final Map<int, PoseLandmark> landmarks;
  final Size previewSize;
  final Size screenSize;

  PosePainter(this.landmarks, this.previewSize, this.screenSize);

  @override
  void paint(Canvas canvas, Size size) {
    if (landmarks.isEmpty) return;

    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 4.0
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = AppColors.secondary
      ..style = PaintingStyle.fill;

    // ML Kit uses preview coordinates. We need to scale them to screen coordinates.
    // Assuming front camera and portrait mode (90 degree rotation usually applied in service)
    // The previewSize width/height might be swapped depending on orientation.
    
    final double scaleX = screenSize.width / (Platform.isAndroid ? previewSize.height : previewSize.width);
    final double scaleY = screenSize.height / (Platform.isAndroid ? previewSize.width : previewSize.height);

    Offset scaleOffset(PoseLandmark landmark) {
      // Mirroring fix for front camera:
      // ML Kit coordinates for front camera are already mirrored relative to the real world
      // but when we display them on top of a mirrored CameraPreview, they look swapped.
      // We flip the X coordinate back.
      final double mirroredX = (Platform.isAndroid ? previewSize.height : previewSize.width) - landmark.x;
      return Offset(mirroredX * scaleX, landmark.y * scaleY);
    }

    // Draw lines between key landmarks
    void drawLine(int start, int end) {
      if (landmarks.containsKey(start) && landmarks.containsKey(end)) {
        canvas.drawLine(
          scaleOffset(landmarks[start]!),
          scaleOffset(landmarks[end]!),
          paint,
        );
      }
    }

    // Body connections
    drawLine(11, 12); // Shoulders
    drawLine(11, 13); // Left arm
    drawLine(13, 15);
    drawLine(12, 14); // Right arm
    drawLine(14, 16);
    drawLine(11, 23); // Torso left
    drawLine(12, 24); // Torso right
    drawLine(23, 24); // Hips
    drawLine(23, 25); // Left leg
    drawLine(25, 27);
    drawLine(24, 26); // Right leg
    drawLine(26, 28);
    
    // Draw joints
    landmarks.forEach((index, landmark) {
      if (landmark.visibility > 0.5) {
        canvas.drawCircle(scaleOffset(landmark), 4, dotPaint);
      }
    });
  }

  @override
  bool shouldRepaint(covariant PosePainter oldDelegate) => true;
}
