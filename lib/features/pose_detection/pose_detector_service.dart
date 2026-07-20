import 'dart:io';
import 'dart:ui';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:google_mlkit_pose_detection/google_mlkit_pose_detection.dart' as ml_kit;
import 'pose_analyzer.dart';

class PoseDetectorService {
  final ml_kit.PoseDetector _poseDetector = ml_kit.PoseDetector(
    options: ml_kit.PoseDetectorOptions(
      mode: ml_kit.PoseDetectionMode.stream,
      model: ml_kit.PoseDetectionModel.accurate, // Changed from base to accurate
    ),
  );

  Future<Map<int, PoseLandmark>> processImage(CameraImage image, CameraDescription camera) async {
    final inputImage = _convertCameraImage(image, camera);
    if (inputImage == null) return <int, PoseLandmark>{};

    try {
      final poses = await _poseDetector.processImage(inputImage);
      if (poses.isEmpty) return <int, PoseLandmark>{};

      final pose = poses.first;
      final Map<int, PoseLandmark> landmarks = {};

      pose.landmarks.forEach((type, landmark) {
        landmarks[type.index] = PoseLandmark(
          x: landmark.x,
          y: landmark.y,
          z: landmark.z,
          visibility: landmark.likelihood,
        );
      });

      return landmarks;
    } catch (e) {
      debugPrint("ML Kit processing error: $e");
      return <int, PoseLandmark>{};
    }
  }

  ml_kit.InputImage? _convertCameraImage(CameraImage image, CameraDescription camera) {
    final sensorOrientation = camera.sensorOrientation;
    ml_kit.InputImageRotation? rotation;
    if (sensorOrientation == 90) {
      rotation = ml_kit.InputImageRotation.rotation90deg;
    } else if (sensorOrientation == 180) {
      rotation = ml_kit.InputImageRotation.rotation180deg;
    } else if (sensorOrientation == 270) {
      rotation = ml_kit.InputImageRotation.rotation270deg;
    } else {
      rotation = ml_kit.InputImageRotation.rotation0deg;
    }

    final format = ml_kit.InputImageFormatValue.fromRawValue(image.format.raw);

    // Key fix for Samsung/Android: Manually specify NV21 if mapping fails
    final effectiveFormat = format ?? (Platform.isAndroid ? ml_kit.InputImageFormat.nv21 : ml_kit.InputImageFormat.bgra8888);

    if (image.planes.length == 1) {
      final plane = image.planes.first;
      return ml_kit.InputImage.fromBytes(
        bytes: plane.bytes,
        metadata: ml_kit.InputImageMetadata(
          size: Size(image.width.toDouble(), image.height.toDouble()),
          rotation: rotation,
          format: effectiveFormat,
          bytesPerRow: plane.bytesPerRow,
        ),
      );
    }

    // For YUV format (multi-plane), we must merge planes to NV21 or similar
    final bytes = _concatenatePlanes(image.planes);

    return ml_kit.InputImage.fromBytes(
      bytes: bytes,
      metadata: ml_kit.InputImageMetadata(
        size: Size(image.width.toDouble(), image.height.toDouble()),
        rotation: rotation,
        format: effectiveFormat,
        bytesPerRow: image.planes.first.bytesPerRow,
      ),
    );
  }

  Uint8List _concatenatePlanes(List<Plane> planes) {
    final WriteBuffer allBytes = WriteBuffer();
    for (final Plane plane in planes) {
      allBytes.putUint8List(plane.bytes);
    }
    return allBytes.done().buffer.asUint8List();
  }

  void dispose() {
    _poseDetector.close();
  }
}
