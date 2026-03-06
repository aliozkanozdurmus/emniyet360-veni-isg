import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class HealthRecordsView extends StatelessWidget {
  const HealthRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Health Monitoring')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.healthRecords,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            _TimelineItem(title: 'Periodic Checkup', date: '10.01.2026'),
            _TimelineItem(title: 'Chest X-ray', date: '12.11.2025'),
            _TimelineItem(title: 'Vaccination Schedule', date: '05.09.2025'),
          ],
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.title, required this.date});

  final String title;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
            Container(
              width: 2,
              height: 50,
              color: context.outline,
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.md),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                const SizedBox(height: 4),
                Text(date, style: TextStyle(color: context.textSecondary, fontSize: 12)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
