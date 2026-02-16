import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:signature/signature.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class VisitorPassView extends StatefulWidget {
  const VisitorPassView({super.key});

  @override
  State<VisitorPassView> createState() => _VisitorPassViewState();
}

class _VisitorPassViewState extends State<VisitorPassView> {
  final SignatureController _signatureController = SignatureController(
    penColor: AppColors.primary,
    penStrokeWidth: 2,
  );

  @override
  void dispose() {
    _signatureController.dispose();
    super.dispose();
  }

  void _generateQr() {
    HapticFeedback.selectionClick();
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('QR Pass'),
        content: const Text('Visitor QR pass created.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visitor Pass')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.visitorPass,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text('Kiosk Mode', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.outline),
              ),
              child: Center(child: Text('OHS Rules Video', style: TextStyle(color: context.textSecondary))),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Digital Signature', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 140,
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.outline),
              ),
              child: Signature(controller: _signatureController, backgroundColor: context.surfaceVariant),
            ),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(onPressed: _generateQr, child: const Text('Create QR Pass')),
          ],
        ),
      ),
    );
  }
}
