import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../core/models/auth_status.dart';
import '../core/services/api_client.dart';
import '../core/services/device_info_service.dart';
import '../core/services/device_logger.dart';
import '../core/services/jwt_utils.dart';
import '../core/services/secure_storage_service.dart';
import '../core/services/settings_repository.dart';
import '../core/services/token_repository.dart';
import 'settings_controller.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final secureStorageServiceProvider = Provider<SecureStorageService>((ref) {
  final storage = ref.read(secureStorageProvider);
  return SecureStorageService(storage);
});

final tokenRepositoryProvider = Provider<TokenRepository>((ref) {
  return TokenRepository(
    secureStorage: ref.read(secureStorageServiceProvider),
  );
});

final deviceInfoProvider = Provider<DeviceInfoService>((ref) {
  return DeviceInfoService(DeviceInfoPlugin());
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(
    deviceInfoService: ref.read(deviceInfoProvider),
    tokenRepository: ref.read(tokenRepositoryProvider),
  );
});

final deviceLoggerProvider = Provider<DeviceLogger>((ref) {
  return DeviceLogger(
    apiClient: ref.read(apiClientProvider),
    deviceInfoService: ref.read(deviceInfoProvider),
  );
});

final authStatusProvider = FutureProvider<AuthStatus>((ref) async {
  final token = await ref.read(tokenRepositoryProvider).loadToken();
  if (token == null || token.isEmpty) {
    return AuthStatus.unauthenticated;
  }
  if (!JwtUtils.isTokenValid(token)) {
    await ref.read(tokenRepositoryProvider).clearToken();
    return AuthStatus.unauthenticated;
  }
  return AuthStatus.authenticated;
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository();
});

final themeModeProvider = StateNotifierProvider<ThemeModeController, ThemeMode>((ref) {
  return ThemeModeController(ref.read(settingsRepositoryProvider));
});

final localeProvider = StateNotifierProvider<LocaleController, Locale?>((ref) {
  return LocaleController(ref.read(settingsRepositoryProvider));
});
