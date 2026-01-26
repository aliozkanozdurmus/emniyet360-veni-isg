import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoService {
  DeviceInfoService(this._deviceInfo);

  final DeviceInfoPlugin _deviceInfo;

  Future<String> getDeviceId() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      return info.id;
    }
    if (Platform.isIOS) {
      final info = await _deviceInfo.iosInfo;
      return info.identifierForVendor ?? 'ios-unknown';
    }
    if (Platform.isWindows) {
      final info = await _deviceInfo.windowsInfo;
      return info.deviceId;
    }
    if (Platform.isMacOS) {
      final info = await _deviceInfo.macOsInfo;
      return info.systemGUID ?? 'macos-unknown';
    }
    if (Platform.isLinux) {
      final info = await _deviceInfo.linuxInfo;
      return info.machineId ?? 'linux-unknown';
    }
    return 'unknown';
  }
}
