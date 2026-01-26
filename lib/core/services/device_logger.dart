import '../constants/app_config.dart';
import 'api_client.dart';
import 'device_info_service.dart';

class DeviceLogger {
  DeviceLogger({required this.apiClient, required this.deviceInfoService});

  final ApiClient apiClient;
  final DeviceInfoService deviceInfoService;

  Future<void> logDevice() async {
    if (AppConfig.isDemo) {
      return;
    }
    try {
      final deviceId = await deviceInfoService.getDeviceId();
      await apiClient.dio.post('/device/log', data: {'deviceId': deviceId});
    } catch (_) {
      // Ignore logging errors to avoid blocking login.
    }
  }
}
