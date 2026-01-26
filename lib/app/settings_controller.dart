import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/services/settings_repository.dart';

class ThemeModeController extends StateNotifier<ThemeMode> {
  ThemeModeController(this._repository) : super(ThemeMode.system) {
    _load();
  }

  final SettingsRepository _repository;

  Future<void> _load() async {
    final value = await _repository.getThemeMode();
    if (value == null) {
      return;
    }
    state = _fromString(value);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _repository.setThemeMode(mode.name);
  }

  ThemeMode _fromString(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }
}

class LocaleController extends StateNotifier<Locale?> {
  LocaleController(this._repository) : super(null) {
    _load();
  }

  final SettingsRepository _repository;

  Future<void> _load() async {
    final code = await _repository.getLanguageCode();
    if (code != null && code.isNotEmpty) {
      state = Locale(code);
    }
  }

  Future<void> setLocale(Locale? locale) async {
    state = locale;
    if (locale == null) {
      return;
    }
    await _repository.setLanguageCode(locale.languageCode);
  }
}
