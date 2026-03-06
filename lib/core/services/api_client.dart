import 'package:dio/dio.dart';
import '../constants/app_config.dart';
import 'device_info_service.dart';
import 'token_repository.dart';

class ApiClient {
  ApiClient({
    required DeviceInfoService deviceInfoService,
    required TokenRepository tokenRepository,
  })  : _deviceInfoService = deviceInfoService,
        _tokenRepository = tokenRepository {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
    _dio.interceptors.add(QueuedInterceptorsWrapper(
      onRequest: (options, handler) async {
        final deviceId = await _deviceInfoService.getDeviceId();
        final token = await _tokenRepository.loadToken();
        options.headers['X-Device-ID'] = deviceId;
        options.headers['X-App-Version'] = '1.0.0';
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
  }

  late final Dio _dio;
  final DeviceInfoService _deviceInfoService;
  final TokenRepository _tokenRepository;

  Dio get dio => _dio;
}
