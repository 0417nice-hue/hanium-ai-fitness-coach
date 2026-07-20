import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

final bleManagerProvider = Provider((ref) => BleManager());

class BleSensorConfig {
  final String id;
  final String nameKeyword;
  final String address;
  final Guid serviceUuid;
  final Guid characteristicUuid;

  BleSensorConfig({
    required this.id,
    required this.nameKeyword,
    required this.address,
    required this.serviceUuid,
    required this.characteristicUuid,
  });
}

class BleManager {
  StreamSubscription? _scanSubscription;
  bool _isConnected = false;

  final List<BleSensorConfig> _sensorConfigs = [
    BleSensorConfig(
     id: "waist",
     nameKeyword: "Hanium_Waist",
     address: "70:AF:09:32:F8:BE",
     serviceUuid: Guid("4FAFC201-1FB5-459E-8FCC-C5C9C331914C"),
     characteristicUuid: Guid("BEB5483E-36E1-4688-B7F5-EA07361B26A9"),
    ),
    BleSensorConfig(
      id: "leftWrist",
      nameKeyword: "Hanium_Wrist_Left",
      address: "E8:3D:C1:9B:87:C6",
      serviceUuid: Guid("4FAFC201-1FB5-459E-8FCC-C5C9C331914B"),
      characteristicUuid: Guid("BEB5483E-36E1-4688-B7F5-EA07361B26A8"),
    ),
  ];

  final Map<String, BluetoothDevice> _connectedDevices = {};
  final Map<String, bool> _connectedById = {
    "waist": false,
    "leftWrist": false,
  };
  final Set<String> _connectingSensorIds = {};
  final Map<String, StreamSubscription<List<int>>> _notifySubscriptions = {};
  final Map<String, DateTime> _lastDataSentAtById = {};
  final Map<String, Map<String, dynamic>> _latestSensorData = {};

  final _dataController = StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get sensorDataStream => _dataController.stream;

  final _connectionController = StreamController<bool>.broadcast();

  Stream<bool> get connectionStream => _connectionController.stream;

  bool get isConnected => _isConnected;

  Map<String, dynamic> get latestSensorData {
  return Map.unmodifiable(_latestSensorData);
  }

  bool isSensorConnected(String sensorId) {
   return _connectedById[sensorId] ?? false;
  }

  void _refreshConnectionState() {
    _isConnected = _connectedById.values.any((value) => value);
    _connectionController.add(_isConnected);
  }

  Future<void> startScan() async {
    await [
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ].request();

    _refreshConnectionState();

    await _scanSubscription?.cancel();
    await FlutterBluePlus.stopScan();

    _scanSubscription = FlutterBluePlus.onScanResults.listen((results) {
      for (ScanResult r in results) {
        final name = r.device.platformName.isNotEmpty
            ? r.device.platformName
            : r.advertisementData.advName;

        final address = r.device.remoteId.toString();

        debugPrint("BLE found: '$name' / $address");

        for (final config in _sensorConfigs) {
          final alreadyConnected = _connectedById[config.id] == true;
          final isConnecting = _connectingSensorIds.contains(config.id);

          if (alreadyConnected || isConnecting) continue;

          if (name.contains(config.nameKeyword) ||
              address.contains(config.address)) {
            debugPrint("Found ${config.id}: $name / $address");
            connectToDevice(r.device, config);
          }
        }

        final allConnected = _connectedById.values.every((value) => value);
        if (allConnected) {
          FlutterBluePlus.stopScan();
        }
      }
    });

    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));
}

  Future<void> connectToDevice(
    BluetoothDevice device,
    BleSensorConfig config,
  ) async {
    if (_connectedById[config.id] == true ||
        _connectingSensorIds.contains(config.id)) {
      return;
    }

    _connectingSensorIds.add(config.id);

    try {
      await device.connect(license: License.nonprofit);
      debugPrint("Connected to ${config.id}: ${device.platformName}");

      List<BluetoothService> services = await device.discoverServices();

      for (var service in services) {
        for (var characteristic in service.characteristics) {
          if (service.uuid == config.serviceUuid &&
              characteristic.uuid == config.characteristicUuid &&
              characteristic.properties.notify) {
            await characteristic.setNotifyValue(true);

            await _notifySubscriptions[config.id]?.cancel();

            final subscription = characteristic.lastValueStream.listen((value) {
              try {
                final Map<String, dynamic> data =
                    _parseHaniumPacket(value, config.id);

                if (data.isNotEmpty) {
                  _latestSensorData[config.id] = data;

                  final now = DateTime.now();
                  final lastSentAt = _lastDataSentAtById[config.id] ??
                      DateTime.fromMillisecondsSinceEpoch(0);

                  if (now.difference(lastSentAt).inMilliseconds >= 200) {
                    _lastDataSentAtById[config.id] = now;
                    _dataController.add(data);
                  }
                }
              } catch (e) {
                debugPrint("BLE Parsing error (${config.id}): $e");
              }
            });

            _notifySubscriptions[config.id] = subscription;
            _connectedDevices[config.id] = device;
            _connectedById[config.id] = true;
            _refreshConnectionState();

            debugPrint("${config.id} notify started");
            return;
          }
        }
      }

      debugPrint("Notify characteristic not found: ${config.id}");
    } catch (e) {
      debugPrint("BLE connection error (${config.id}): $e");
    } finally {
      _connectingSensorIds.remove(config.id);
    }
  }

  Future<void> disconnect() async {
    await _scanSubscription?.cancel();
    await FlutterBluePlus.stopScan();

    for (final subscription in _notifySubscriptions.values) {
      await subscription.cancel();
    }
    _notifySubscriptions.clear();

    for (final device in _connectedDevices.values) {
      await device.disconnect();
    }
    _connectedDevices.clear();

    _latestSensorData.clear();
    _lastDataSentAtById.clear();

    for (final id in _connectedById.keys) {
      _connectedById[id] = false;
    }

    _connectingSensorIds.clear();
    _refreshConnectionState();
  }

  int _signed16(int low, int high) {
    var value = low | (high << 8);

    if ((value & 0x8000) != 0) {
      value -= 0x10000;
    }

    return value;
  }

Map<String, dynamic> _parseHaniumPacket(List<int> bytes, String sensorId) {
  if (bytes.length < 11 || bytes[0] != 0x55) {
    return {};
  }

  final frameType = bytes[1];
  final xRaw = _signed16(bytes[2], bytes[3]);
  final yRaw = _signed16(bytes[4], bytes[5]);
  final zRaw = _signed16(bytes[6], bytes[7]);

  if (frameType == 0x51) {
    final ax = xRaw / 32768.0 * 16.0;
    final ay = yRaw / 32768.0 * 16.0;
    final az = zRaw / 32768.0 * 16.0;

    return {
      "device": sensorId,
      "ax": ax,
      "ay": ay,
      "az": az,
    };
  }

  return {};
}
}
