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
        title: const Text('QR Bilet'),
        content: const Text('Ziyaretçi QR bileti oluşturuldu.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tamam')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ziyaretçi Kartı')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.visitorPass,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text('Kiosk Modu', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 180,
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.outline),
              ),
              child: Center(child: Text('İSG Kuralları Videosu', style: TextStyle(color: context.textSecondary))),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Dijital İmza', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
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
            ElevatedButton(onPressed: _generateQr, child: const Text('QR Bilet Oluştur')),
          ],
        ),
      ),
    );
  }
}
