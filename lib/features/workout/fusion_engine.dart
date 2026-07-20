import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../pose_detection/pose_analyzer.dart';
import '../ble/ble_manager.dart';

final exerciseDetectorProvider = Provider<ExerciseDetector>((ref) => ShoulderPressDetector());

final fusionEngineProvider = Provider((ref) {
  final detector = ref.watch(exerciseDetectorProvider);
  final bleManager = ref.watch(bleManagerProvider);

  return FusionEngine(detector, bleManager);
});

class FusionEngine {
  final ExerciseDetector detector;
  final BleManager bleManager;

  FusionEngine(this.detector, this.bleManager);

  void updatePose(Map<int, PoseLandmark> landmarks) {
    detector.analyze(landmarks, null);
  }

  void startListeningBle() {
    bleManager.sensorDataStream.listen((data) {
      detector.analyze({}, data);
    });
  }
}
