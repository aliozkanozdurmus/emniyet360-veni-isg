import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import '../../app/providers.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _localAuth = LocalAuthentication();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    setState(() => _isLoading = true);
    HapticFeedback.selectionClick();

    final demoToken = _buildDemoToken();

    await ref.read(tokenRepositoryProvider).saveToken(demoToken);

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _biometricLogin() async {
    HapticFeedback.selectionClick();
    final canCheck = await _localAuth.canCheckBiometrics;
    if (!canCheck) {
      return;
    }

    final authenticated = await _localAuth.authenticate(
      localizedReason: 'Sign in using biometric authentication',
      options: const AuthenticationOptions(biometricOnly: true),
    );

    if (authenticated) {
      await _login();
    }
  }

  String _buildDemoToken() {
    final header = base64Url
        .encode(utf8.encode(jsonEncode(const {'alg': 'none', 'typ': 'JWT'})))
        .replaceAll('=', '');
    final exp =
        DateTime.now()
            .toUtc()
            .add(const Duration(days: 30))
            .millisecondsSinceEpoch ~/
        1000;
    final payload = base64Url
        .encode(utf8.encode(jsonEncode({'sub': 'demo', 'exp': exp})))
        .replaceAll('=', '');
    return '$header.$payload.mock-signature';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.profile,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxxl),
              Text(
                'Emniyet360 - Veni ISG',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: context.textPrimary,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Manage OHS workflows with confidence',
                style: TextStyle(color: context.textSecondary),
              ),
              const SizedBox(height: AppSpacing.xxl),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  child: _isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Sign In'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _biometricLogin,
                  icon: const Icon(Icons.fingerprint, color: AppColors.primary),
                  label: const Text('Biometric Sign-In'),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}
