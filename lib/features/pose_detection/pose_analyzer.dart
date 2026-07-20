import 'dart:math' as math;

class PoseLandmark {
  final double x;
  final double y;
  final double z;
  final double visibility;

  PoseLandmark({
    required this.x,
    required this.y,
    required this.z,
    required this.visibility,
  });
}

class PoseAnalyzer {
  static double calculateAngle(
    PoseLandmark a,
    PoseLandmark b,
    PoseLandmark c,
  ) {
    final radians = math.atan2(c.y - b.y, c.x - b.x) -
        math.atan2(a.y - b.y, a.x - b.x);
    double angle = (radians * 180.0 / math.pi).abs();

    if (angle > 180.0) {
      angle = 360.0 - angle;
    }

    return angle;
  }
    static Map<String, dynamic>? getSensorData(
    Map<String, dynamic>? bleData,
    String sensorId,
  ) {
    if (bleData == null) return null;

    final raw = bleData[sensorId];

    if (raw is Map<String, dynamic>) {
      return raw;
    }

    if (raw is Map) {
      return Map<String, dynamic>.from(raw);
    }

    return null;
  }

  static double sensorValue(
    Map<String, dynamic>? sensorData,
    String key,
  ) {
    return (sensorData?[key] as num?)?.toDouble() ?? 0.0;
  }

  static double accelMagnitude(double ax, double ay, double az) {
    return math.sqrt(ax * ax + ay * ay + az * az);
  }

  static double pitchFromAccel(double ax, double ay, double az) {
    return math.atan2(ax, math.sqrt(ay * ay + az * az)) * 180.0 / math.pi;
  }

  static double rollFromAccel(double ax, double ay, double az) {
    return math.atan2(ay, math.sqrt(ax * ax + az * az)) * 180.0 / math.pi;
  }
}

abstract class ExerciseDetector {
  void analyze(Map<int, PoseLandmark> landmarks, Map<String, dynamic>? bleData);
  void resetForNextSet();

  String get feedback;
  int get repCount;
  double get accuracy;
  Map<String, double> get angles;
}

class ShoulderPressDetector implements ExerciseDetector {
  int _reps = 0;
  double _accuracy = 100.0;
  String _feedback = "준비 완료";
  bool _isUp = false;
  double _leftAngle = 0.0;
  double _rightAngle = 0.0;
  double _lastLeftWristMagnitude = 0.0;
  bool _hasLeftWristBaseline = false;
  
  static const double thresholdUp = 150.0;
  static const double thresholdDown = 90.0;

  @override
  Map<String, double> get angles => {
    'left': _leftAngle,
    'right': _rightAngle,
  };

  @override
  void analyze(Map<int, PoseLandmark> landmarks, Map<String, dynamic>? bleData) {
    final leftShoulder = landmarks[11];
    final leftElbow = landmarks[13];
    final leftWrist = landmarks[15];
    final rightShoulder = landmarks[12];
    final rightElbow = landmarks[14];
    final rightWrist = landmarks[16];

    if (leftShoulder == null || leftElbow == null || leftWrist == null ||
        rightShoulder == null || rightElbow == null || rightWrist == null) {
      _feedback = "전신이 보이도록 조정해주세요";
      return;
    }

    _leftAngle = PoseAnalyzer.calculateAngle(leftShoulder, leftElbow, leftWrist);
    _rightAngle = PoseAnalyzer.calculateAngle(rightShoulder, rightElbow, rightWrist);
    final avgAngle = (_leftAngle + _rightAngle) / 2;

    if (avgAngle > thresholdUp && !_isUp) {
      _isUp = true;
      _feedback = "팔을 끝까지 폈습니다! 천천히 내리세요";
    } else if (avgAngle < thresholdDown && _isUp) {
      _reps++;
      _isUp = false;
      _feedback = "완벽한 횟수입니다! 다시 올리세요";
    }
    final waistData = PoseAnalyzer.getSensorData(bleData, "waist");
    final leftWristData = PoseAnalyzer.getSensorData(bleData, "leftWrist");

    if (waistData != null) {      

      final waistAx = PoseAnalyzer.sensorValue(waistData, "ax");
      final waistAy = PoseAnalyzer.sensorValue(waistData, "ay");
      final waistAz = PoseAnalyzer.sensorValue(waistData, "az");

      final waistPitch = PoseAnalyzer.pitchFromAccel(
        waistAx,
        waistAy,
        waistAz,
      );

      if (waistPitch.abs() > 35) {
        _feedback = "상체가 너무 기울었습니다. 허리를 세우고 진행하세요";
        _accuracy -= 0.2;
      }
    }

    if (leftWristData != null) {

      final leftAx = PoseAnalyzer.sensorValue(leftWristData, "ax");
      final leftAy = PoseAnalyzer.sensorValue(leftWristData, "ay");
      final leftAz = PoseAnalyzer.sensorValue(leftWristData, "az");

      final leftMagnitude = PoseAnalyzer.accelMagnitude(
        leftAx,
        leftAy,
        leftAz,
      );

      if (_hasLeftWristBaseline) {
        final delta = (leftMagnitude - _lastLeftWristMagnitude).abs();

        if (delta > 1.5) {
          _feedback = "왼손이 너무 빠르게 흔들립니다. 천천히 컨트롤하세요";
          _accuracy -= 0.2;
        }
      }

      _lastLeftWristMagnitude = leftMagnitude;
      _hasLeftWristBaseline = true;
    }
  }

 @override
  void resetForNextSet() {
    _reps = 0;
    _isUp = false;
    _feedback = "다음 세트를 준비하세요";
  }

  @override
  String get feedback => _feedback;
  @override
  int get repCount => _reps;
  @override
  double get accuracy => _accuracy.clamp(0.0, 100.0);
}

class SquatDetector implements ExerciseDetector {
  int _reps = 0;
  double _accuracy = 100.0;
  String _feedback = "준비 완료";
  bool _isDown = false;

  double _lastLeftAx = 0.0;
  double _lastLeftAy = 0.0;
  double _lastLeftAz = 0.0;
  bool _hasLeftWristBaseline = false;

  int _sensorWarningFrames = 0;
  String _sensorWarningText = "";

  
  // State management to prevent jitter and arm noise
  int _framesInPosition = 0;
  static const int requiredConsistency = 3;

  @override
  Map<String, double> get angles => {};

  String? _checkBleWarning(Map<String, dynamic>? bleData) {
    String? newWarning;

    final waistData = PoseAnalyzer.getSensorData(bleData, "waist");
    final leftWristData = PoseAnalyzer.getSensorData(bleData, "leftWrist");

    if (waistData != null) {
      final waistAx = PoseAnalyzer.sensorValue(waistData, "ax");
      final waistAy = PoseAnalyzer.sensorValue(waistData, "ay");
      final waistAz = PoseAnalyzer.sensorValue(waistData, "az");

      final waistPitch = PoseAnalyzer.pitchFromAccel(
        waistAx,
        waistAy,
        waistAz,
      );

      final waistRoll = PoseAnalyzer.rollFromAccel(
        waistAx,
        waistAy,
        waistAz,
      );

      final waistTilt = math.max(
        waistPitch.abs(),
        waistRoll.abs(),
      );

      if (waistTilt > 10) {
        newWarning = "허리가 너무 기울었습니다! 가슴을 펴세요";
      }
    }

    if (leftWristData != null) {
      final leftAx = PoseAnalyzer.sensorValue(leftWristData, "ax");
      final leftAy = PoseAnalyzer.sensorValue(leftWristData, "ay");
      final leftAz = PoseAnalyzer.sensorValue(leftWristData, "az");

      final leftVectorDelta = math.sqrt(
        math.pow(leftAx - _lastLeftAx, 2) +
        math.pow(leftAy - _lastLeftAy, 2) +
        math.pow(leftAz - _lastLeftAz, 2),
      );

      if (_hasLeftWristBaseline && leftVectorDelta > 0.08) {
        newWarning = "팔이 너무 흔들립니다. 상체를 안정적으로 유지하세요";
      }

      _lastLeftAx = leftAx;
      _lastLeftAy = leftAy;
      _lastLeftAz = leftAz;
      _hasLeftWristBaseline = true;
    }

    if (newWarning != null) {
      _sensorWarningText = newWarning;
      _sensorWarningFrames = 30;
      _accuracy -= 0.2;
    } else if (_sensorWarningFrames > 0) {
      _sensorWarningFrames--;
    }

    if (_sensorWarningFrames > 0) {
      return _sensorWarningText;
    }

    return null;
  }

  @override
  void analyze(Map<int, PoseLandmark> landmarks, Map<String, dynamic>? bleData) {
    if (landmarks.isEmpty) {
      _feedback = "카메라에 몸이 보이도록 위치를 조정해주세요";
      return;
    }

    // Crucial: Use lower body landmarks only to prevent arm movement noise
    final leftHip = landmarks[23];
    final leftKnee = landmarks[25];
    final leftAnkle = landmarks[27];
    final rightHip = landmarks[24];
    final rightKnee = landmarks[26];
    final rightAnkle = landmarks[28];

    // Check if lower body is visible
    if (leftHip == null || leftKnee == null || leftAnkle == null ||
        rightHip == null || rightKnee == null || rightAnkle == null) {
      _feedback = "하체가 화면에 나오도록 카메라를 아래로 내려주세요";
      return;
    }

    // Visibility threshold
    if (leftKnee.visibility < 0.45 || rightKnee.visibility < 0.45) {
      _feedback = "무릎이 더 명확히 보여야 합니다";
      return;
    }

    final bleWarning = _checkBleWarning(bleData);

    if (bleWarning != null) {
      _feedback = bleWarning;
      return;
    }

    final leftAngle = PoseAnalyzer.calculateAngle(leftHip, leftKnee, leftAnkle);
    final rightAngle = PoseAnalyzer.calculateAngle(rightHip, rightKnee, rightAnkle);
    final avgKneeAngle = (leftAngle + rightAngle) / 2;

    // Squat Logic: Accurate thresholds
    // 1. Going down: Knee angle drops below 100 (deep squat)
    // 2. Coming up: Knee angle returns above 160 (standing straight)
    
    if (avgKneeAngle < 110) { // Sitting phase
      if (!_isDown) {
        _framesInPosition++;
        if (_framesInPosition >= requiredConsistency) {
          _isDown = true;
          _framesInPosition = 0;
          _feedback = "좋습니다! 이제 천천히 일어나세요";
        }
      } else {
        _feedback = "조금 더 깊게 앉으셔도 좋습니다";
      }
    } else if (avgKneeAngle > 165) { // Standing phase
      if (_isDown) {
        _framesInPosition++;
        if (_framesInPosition >= requiredConsistency) {
          _reps++;
          _isDown = false;
          _framesInPosition = 0;
          _feedback = "완벽한 스쿼트입니다! 다음 횟수 시작";
        }
      } else {
        _feedback = "다음 횟수를 위해 앉을 준비를 하세요";
      }
    } else {
      // In-between state: Reset consistency counter if not in key zones
      _framesInPosition = 0;
      if (_isDown) {
        _feedback = "허리를 펴고 천천히 올라오세요";
      } else if (avgKneeAngle < 140) {
        _feedback = "조금 더 깊게 앉으세요";
      }
    }
  }

  @override
    void resetForNextSet() {
    _reps = 0;
    _isDown = false;
    _framesInPosition = 0;
    _feedback = "다음 세트를 준비하세요";
  }

  @override
  String get feedback => _feedback;
  @override
  int get repCount => _reps;
  @override
  double get accuracy => _accuracy.clamp(0.0, 100.0);
}

class DeadliftRepFeatures {
  final double waistPitchRange;
  final double waistRollRange;
  final double wristShakeMax;
  final double torsoLeanMax;
  final double kneeAngleMin;

  DeadliftRepFeatures({
    required this.waistPitchRange,
    required this.waistRollRange,
    required this.wristShakeMax,
    required this.torsoLeanMax,
    required this.kneeAngleMin,
  });

  static DeadliftRepFeatures average(List<DeadliftRepFeatures> reps) {
    if (reps.isEmpty) {
      return DeadliftRepFeatures(
        waistPitchRange: 0,
        waistRollRange: 0,
        wristShakeMax: 0,
        torsoLeanMax: 0,
        kneeAngleMin: 0,
      );
    }

    double avg(double Function(DeadliftRepFeatures r) selector) {
      return reps.map(selector).reduce((a, b) => a + b) / reps.length;
    }

    return DeadliftRepFeatures(
      waistPitchRange: avg((r) => r.waistPitchRange),
      waistRollRange: avg((r) => r.waistRollRange),
      wristShakeMax: avg((r) => r.wristShakeMax),
      torsoLeanMax: avg((r) => r.torsoLeanMax),
      kneeAngleMin: avg((r) => r.kneeAngleMin),
    );
  }
}

class _DeadliftSide {
  final PoseLandmark shoulder;
  final PoseLandmark hip;
  final PoseLandmark knee;
  final PoseLandmark ankle;
  final PoseLandmark wrist;
  final double visibility;

  _DeadliftSide({
    required this.shoulder,
    required this.hip,
    required this.knee,
    required this.ankle,
    required this.wrist,
    required this.visibility,
  });
}

enum _DeadliftPhase {
  standing,
  eccentric,
  bottom,
  concentric,
}

class DeadliftDetector implements ExerciseDetector {
  final int calibrationTargetReps;
  final bool sensorBypassMode;

  DeadliftDetector({
    required int calibrationTargetReps,
    this.sensorBypassMode = false,
  }) : calibrationTargetReps =
            calibrationTargetReps < 1 ? 1 : calibrationTargetReps;

  int _reps = 0;
  double _accuracy = 100.0;
  String _feedback = "데드리프트 기준 동작을 준비하세요";

  bool _repActive = false;
  int _bottomFrames = 0;
  int _topFrames = 0;
  _DeadliftPhase _phase = _DeadliftPhase.standing;
  int _kneeWarningFrames = 0;

  static const int requiredConsistency = 3;

  double _torsoLean = 0.0;
  double _kneeAngle = 0.0;

  double _shoulderY = 0.0;
  double _hipY = 0.0;
  double _kneeY = 0.0;
  double _ankleY = 0.0;

  double? _standingShoulderY;
  double? _standingHipY;
  double _shoulderDropFromStanding = 0.0;
  double _hipDropFromStanding = 0.0;

  final List<DeadliftRepFeatures> _calibrationFeatures = [];
  DeadliftRepFeatures? _baseline;

  double _waistPitchMin = double.infinity;
  double _waistPitchMax = -double.infinity;
  double _waistRollMin = double.infinity;
  double _waistRollMax = -double.infinity;
  double _wristShakeMax = 0.0;
  double _torsoLeanMax = 0.0;
  double _kneeAngleMin = double.infinity;

  double? _lastWristAx;
  double? _lastWristAy;
  double? _lastWristAz;

  bool _hasWaistDataInCurrentRep = false;
  bool _hasLeftWristDataInCurrentRep = false;

  bool get _isCalibrating => _baseline == null;

  @override
  Map<String, double> get angles => {
      "torsoLean": _torsoLean,
      "knee": _kneeAngle,
      "shoulderY": _shoulderY,
      "hipY": _hipY,
      "kneeY": _kneeY,
      "ankleY": _ankleY,
      "shoulderDrop": _shoulderDropFromStanding,
      "hipDrop": _hipDropFromStanding,
    };

  @override
  void analyze(Map<int, PoseLandmark> landmarks, Map<String, dynamic>? bleData) {
    if (landmarks.isEmpty) {
      _feedback = "카메라에 전신이 보이도록 위치를 조정해주세요";
      return;
    }

    final side = _selectBestSide(landmarks);

    if (side == null) {
      _feedback = "측면에서 어깨, 엉덩이, 무릎, 발목, 손목이 보이도록 조정해주세요";
      return;
    }

    final adjustedHip = _adjustHipToPosterior(side.hip, side.knee);

    _shoulderY = side.shoulder.y;
    _hipY = adjustedHip.y;
    _kneeY = side.knee.y;
    _ankleY = side.ankle.y;

    _torsoLean = _calculateTorsoLean(side.shoulder, adjustedHip);
    _kneeAngle = PoseAnalyzer.calculateAngle(
      side.hip,
      side.knee,
      side.ankle,
    );

    final kneeTooBentCandidate = _kneeAngle < 95;

    if (kneeTooBentCandidate) {
      _kneeWarningFrames++;
    } else {
      _kneeWarningFrames = 0;
    }

    final kneeTooBent = _kneeWarningFrames >= 8;
    final angleBottomCandidate = _torsoLean > 35 && _kneeAngle < 170;
    final isTop = _torsoLean < 25 && _kneeAngle > 155;

    if (!_repActive && isTop) {
      _standingShoulderY = _shoulderY;
      _standingHipY = _hipY;
    }

    _shoulderDropFromStanding =
        _standingShoulderY == null ? 0.0 : _shoulderY - _standingShoulderY!;
    _hipDropFromStanding =
        _standingHipY == null ? 0.0 : _hipY - _standingHipY!;

    final hasYDrop =
        _shoulderDropFromStanding > 0.06 || _hipDropFromStanding > 0.03;

    final isBottom =
        angleBottomCandidate && (_standingShoulderY == null || hasYDrop);

    if (isBottom) {
      _bottomFrames++;
    } else {
      _bottomFrames = 0;
    }

    if (isTop) {
      _topFrames++;
    } else {
      _topFrames = 0;
    }

    if (!_repActive && _torsoLean > 25 && !isBottom) {
      _phase = _DeadliftPhase.eccentric;
    }

    if (!_repActive && _bottomFrames >= requiredConsistency) {
      _phase = _DeadliftPhase.bottom;
      _repActive = true;
      _resetCurrentRepFeatures();

      if (_isCalibrating) {
        _feedback =
            "기준 동작 기록 중 ${_calibrationFeatures.length + 1}/$calibrationTargetReps: 이제 천천히 들어올리세요";
      } else {
        _feedback = "좋습니다. 이제 천천히 들어올리세요";
      }
    }

    if (_repActive) {
      _updateCurrentRepFeatures(bleData);

      if (_phase == _DeadliftPhase.bottom && !isBottom && _torsoLean < 35) {
        _phase = _DeadliftPhase.concentric;
      }

      if (_phase == _DeadliftPhase.concentric &&
          _topFrames >= requiredConsistency) {
        _completeRep();
        return;
      }

      if (kneeTooBent) {
        _feedback = "무릎이 많이 접히고 있습니다. 엉덩이를 뒤로 보내며 힙힌지를 유지해보세요";
        _accuracy -= 0.1;
      } else if (_phase == _DeadliftPhase.bottom) {
        _feedback = _isCalibrating
            ? "충분히 내려갔습니다. 이제 천천히 올라오세요"
            : "충분히 내려갔습니다. 이제 올라오세요";
      } else if (_isCalibrating) {
        _feedback =
            "기준 동작 기록 중 ${_calibrationFeatures.length + 1}/$calibrationTargetReps (${_phaseLabel()})";
      } else {
        _feedback = "데드리프트 수행 중입니다. 현재 상태: ${_phaseLabel()}";
      }

      return;
    }

    if (_isCalibrating) {
      _feedback =
          "기준 동작 기록 대기 중 ${_calibrationFeatures.length}/$calibrationTargetReps: 하단 자세를 잡아주세요";
    } else {
      _feedback = "하단 자세에서 시작하세요";
    }
  }

  _DeadliftSide? _selectBestSide(Map<int, PoseLandmark> landmarks) {
    final left = _buildSide(
      landmarks,
      shoulderIndex: 11,
      hipIndex: 23,
      kneeIndex: 25,
      ankleIndex: 27,
      wristIndex: 15,
    );

    final right = _buildSide(
      landmarks,
      shoulderIndex: 12,
      hipIndex: 24,
      kneeIndex: 26,
      ankleIndex: 28,
      wristIndex: 16,
    );

    if (left == null && right == null) return null;
    if (left == null) return right;
    if (right == null) return left;

    return left.visibility >= right.visibility ? left : right;
  }

  _DeadliftSide? _buildSide(
    Map<int, PoseLandmark> landmarks, {
    required int shoulderIndex,
    required int hipIndex,
    required int kneeIndex,
    required int ankleIndex,
    required int wristIndex,
  }) {
    final shoulder = landmarks[shoulderIndex];
    final hip = landmarks[hipIndex];
    final knee = landmarks[kneeIndex];
    final ankle = landmarks[ankleIndex];
    final wrist = landmarks[wristIndex];

    if (shoulder == null ||
        hip == null ||
        knee == null ||
        ankle == null ||
        wrist == null) {
      return null;
    }

    final visibility = (shoulder.visibility +
            hip.visibility +
            knee.visibility +
            ankle.visibility +
            wrist.visibility) /
        5.0;

    if (visibility < 0.45) {
      return null;
    }

    return _DeadliftSide(
      shoulder: shoulder,
      hip: hip,
      knee: knee,
      ankle: ankle,
      wrist: wrist,
      visibility: visibility,
    );
  }

  PoseLandmark _adjustHipToPosterior(
    PoseLandmark hip,
    PoseLandmark knee,
  ) {
    final rawShift = (hip.x - knee.x) * 0.35;
    final cappedShift = rawShift.clamp(-0.06, 0.06).toDouble();

    return PoseLandmark(
      x: hip.x + cappedShift,
      y: hip.y,
      z: hip.z,
      visibility: math.min(hip.visibility, knee.visibility),
    );
  }


  double _calculateTorsoLean(PoseLandmark shoulder, PoseLandmark hip) {
    final dx = (shoulder.x - hip.x).abs();
    final dy = (hip.y - shoulder.y).abs();

    if (dy < 0.0001) return 90.0;

    return math.atan2(dx, dy) * 180.0 / math.pi;
  }

  String _phaseLabel() {
    switch (_phase) {
      case _DeadliftPhase.standing:
        return "시작 자세";
      case _DeadliftPhase.eccentric:
        return "내려가는 중";
      case _DeadliftPhase.bottom:
        return "하단 자세";
      case _DeadliftPhase.concentric:
        return "올라오는 중";
    }
  }

  void _resetCurrentRepFeatures() {
    _waistPitchMin = double.infinity;
    _waistPitchMax = -double.infinity;
    _waistRollMin = double.infinity;
    _waistRollMax = -double.infinity;
    _wristShakeMax = 0.0;
    _torsoLeanMax = 0.0;
    _kneeAngleMin = double.infinity;

    _lastWristAx = null;
    _lastWristAy = null;
    _lastWristAz = null;

    _hasWaistDataInCurrentRep = false;
    _hasLeftWristDataInCurrentRep = false;
  }

  void _updateCurrentRepFeatures(Map<String, dynamic>? bleData) {
    _torsoLeanMax = math.max(_torsoLeanMax, _torsoLean);
    _kneeAngleMin = math.min(_kneeAngleMin, _kneeAngle);

    final waistData = PoseAnalyzer.getSensorData(bleData, "waist");
    final leftWristData = PoseAnalyzer.getSensorData(bleData, "leftWrist");

    if (waistData != null) {
      _hasWaistDataInCurrentRep = true;

      final waistAx = PoseAnalyzer.sensorValue(waistData, "ax");
      final waistAy = PoseAnalyzer.sensorValue(waistData, "ay");
      final waistAz = PoseAnalyzer.sensorValue(waistData, "az");

      final pitch = PoseAnalyzer.pitchFromAccel(
        waistAx,
        waistAy,
        waistAz,
      );

      final roll = PoseAnalyzer.rollFromAccel(
        waistAx,
        waistAy,
        waistAz,
      );

      _waistPitchMin = math.min(_waistPitchMin, pitch);
      _waistPitchMax = math.max(_waistPitchMax, pitch);
      _waistRollMin = math.min(_waistRollMin, roll);
      _waistRollMax = math.max(_waistRollMax, roll);
    }

    if (leftWristData != null) {
      _hasLeftWristDataInCurrentRep = true;

      final ax = PoseAnalyzer.sensorValue(leftWristData, "ax");
      final ay = PoseAnalyzer.sensorValue(leftWristData, "ay");
      final az = PoseAnalyzer.sensorValue(leftWristData, "az");

      if (_lastWristAx != null &&
          _lastWristAy != null &&
          _lastWristAz != null) {
        final delta = math.sqrt(
          math.pow(ax - _lastWristAx!, 2) +
              math.pow(ay - _lastWristAy!, 2) +
              math.pow(az - _lastWristAz!, 2),
        );

        _wristShakeMax = math.max(_wristShakeMax, delta);
      }

      _lastWristAx = ax;
      _lastWristAy = ay;
      _lastWristAz = az;
    }
  }

  DeadliftRepFeatures _buildCurrentFeatures() {
    double range(double minValue, double maxValue) {
      if (minValue == double.infinity || maxValue == -double.infinity) {
        return 0.0;
      }

      return (maxValue - minValue).abs();
    }

    return DeadliftRepFeatures(
      waistPitchRange: range(_waistPitchMin, _waistPitchMax),
      waistRollRange: range(_waistRollMin, _waistRollMax),
      wristShakeMax: _wristShakeMax,
      torsoLeanMax: _torsoLeanMax,
      kneeAngleMin: _kneeAngleMin == double.infinity ? 0.0 : _kneeAngleMin,
    );
  }

  String? _missingSensorMessage() {
    if (sensorBypassMode) return null;

    if (!_hasWaistDataInCurrentRep && !_hasLeftWristDataInCurrentRep) {
      return "허리 센서와 왼손 센서 데이터가 없어 기준 동작을 저장할 수 없습니다";
    }

    if (!_hasWaistDataInCurrentRep) {
      return "허리 센서 데이터가 없어 기준 동작을 저장할 수 없습니다";
    }

    if (!_hasLeftWristDataInCurrentRep) {
      return "왼손 센서 데이터가 없어 기준 동작을 저장할 수 없습니다";
    }

    return null;
  }

  void _completeRep() {
    if (_isCalibrating) {
      final missingSensorMessage = _missingSensorMessage();

      if (missingSensorMessage != null) {
        _feedback = "$missingSensorMessage. 센서 연결 후 다시 수행해주세요";

        _repActive = false;
        _bottomFrames = 0;
        _topFrames = 0;
        _kneeWarningFrames = 0;
        _phase = _DeadliftPhase.standing;
        _resetCurrentRepFeatures();
        return;
      }
    }
  

    final features = _buildCurrentFeatures();

    if (_isCalibrating) {
      _calibrationFeatures.add(features);

      if (_calibrationFeatures.length >= calibrationTargetReps) {
        _baseline = DeadliftRepFeatures.average(_calibrationFeatures);
        _feedback = "기준 동작 저장 완료. 이제 본 운동을 시작하세요";
      } else {
        _feedback =
            "기준 동작 ${_calibrationFeatures.length}/$calibrationTargetReps 기록 완료. 다음 기준 동작을 수행하세요";
      }
    } else {
      _reps++;
      _feedback = _compareWithBaseline(features);
    }

    _repActive = false;
    _bottomFrames = 0;
    _topFrames = 0;
    _kneeWarningFrames = 0;
    _phase = _DeadliftPhase.standing;
    _resetCurrentRepFeatures();
  }

  String _compareWithBaseline(DeadliftRepFeatures current) {
    final baseline = _baseline;

    if (baseline == null) {
      return "기준 동작이 아직 저장되지 않았습니다";
    }

    if (current.torsoLeanMax > baseline.torsoLeanMax + 15) {
      _accuracy -= 1.0;
      return "상체가 기준보다 많이 숙여졌습니다. 가슴을 펴고 복압을 유지하세요";
    }

    if (current.waistRollRange > baseline.waistRollRange * 1.5 + 5) {
      _accuracy -= 1.0;
      return "허리 좌우 흔들림이 기준보다 큽니다. 양발에 체중을 고르게 실어주세요";
    }

    if (current.waistPitchRange > baseline.waistPitchRange * 1.4 + 8) {
      _accuracy -= 1.0;
      return "허리 기울기 변화가 기준보다 큽니다. 반동 없이 일정하게 들어올리세요";
    }

    if (current.wristShakeMax > baseline.wristShakeMax * 1.6 + 0.15) {
      _accuracy -= 1.0;
      return "왼손 움직임이 기준보다 크게 흔들립니다. 바벨을 몸 가까이에 유지하세요";
    }

    return "좋은 데드리프트입니다. 다음 반복을 이어가세요";
  }

  @override
    void resetForNextSet() {
      _reps = 0;
      _repActive = false;
      _bottomFrames = 0;
      _topFrames = 0;
      _kneeWarningFrames = 0;
      _phase = _DeadliftPhase.standing;
      _feedback = _baseline == null
          ? "데드리프트 기준 동작을 준비하세요"
          : "다음 세트를 준비하세요";

      _resetCurrentRepFeatures();
    }

  @override
  String get feedback => _feedback;

  @override
  int get repCount => _reps;

  @override
  double get accuracy => _accuracy.clamp(0.0, 100.0);
}
