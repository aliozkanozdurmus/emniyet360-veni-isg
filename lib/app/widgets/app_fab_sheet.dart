import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

Future<void> showAppFabSheet(BuildContext context) async {
  HapticFeedback.selectionClick();
  final height = MediaQuery.of(context).size.height * 0.4;

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: context.surface,
    constraints: BoxConstraints(maxHeight: height),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hızlı İşlem Seçimi',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: context.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.md,
                crossAxisSpacing: AppSpacing.md,
                childAspectRatio: 1.6,
                children: [
                  _FabTile(
                    title: 'S.O.S Acil Durum',
                    icon: Icons.sos,
                    color: Theme.of(context).colorScheme.error,
                    onTap: () => context.push('/sos'),
                  ),
                  _FabTile(
                    title: 'Ramak Kala',
                    icon: Icons.report_problem_outlined,
                    color: Theme.of(context).colorScheme.primary,
                    onTap: () => context.push('/near-miss'),
                  ),
                  _FabTile(
                    title: 'Olay/Kaza Bildir',
                    icon: Icons.warning_amber_outlined,
                    color: Theme.of(context).colorScheme.primary,
                    onTap: () => context.push('/accident-report'),
                  ),
                  _FabTile(
                    title: 'QR Ekipman Tara',
                    icon: Icons.qr_code_scanner,
                    color: AppColors.primary,
                    onTap: () => context.push('/qr-scanner'),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _FabTile extends StatelessWidget {
  const _FabTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.of(context).pop();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.outline),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: context.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

