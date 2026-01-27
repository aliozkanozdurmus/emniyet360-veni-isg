import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class TrainingListView extends StatelessWidget {
  const TrainingListView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _TrainingItem('İSG Eğitim Sınavı', 'Yetkinlik Değerlendirme', '/exam'),
      _TrainingItem('Toolbox (İş Başı) Konuşması', 'Saha Bilgilendirme', '/toolbox'),
      _TrainingItem('Eğitim Dokümantasyonu', 'Yıllık Eğitim Planları', '/documents-hub'),
    ];

    return RefreshWrapper(
      onRefresh: () async {},
      accentColor: AppPageGradients.training,
      child: ListView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          _TrainingOverview(),
          const SizedBox(height: AppSpacing.lg),
          Text('Eğitim Modülleri', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.sm),
          ...items.map((item) => _TrainingCard(item: item)),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }
}

class _TrainingOverview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.outline),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.school_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Eğitim ve Gelişim Paneli', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                const SizedBox(height: AppSpacing.xs),
                Text('Eğitim planları, sınavlar ve iş başı konuşmaları', style: TextStyle(color: context.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrainingItem {
  const _TrainingItem(this.title, this.subtitle, this.route);

  final String title;
  final String subtitle;
  final String route;
}

class _TrainingCard extends StatelessWidget {
  const _TrainingCard({required this.item});

  final _TrainingItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        HapticFeedback.selectionClick();
        context.push(item.route);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.outline),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.auto_stories_outlined, color: AppColors.primary),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(item.subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: context.textSecondary),
          ],
        ),
      ),
    );
  }
}

