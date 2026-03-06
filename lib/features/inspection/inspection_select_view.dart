import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class InspectionSelectView extends StatelessWidget {
  const InspectionSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _InspectionCategory('Site / Field', Icons.apartment),
      _InspectionCategory('Electrical Systems', Icons.electrical_services_outlined),
      _InspectionCategory('Work Equipment', Icons.precision_manufacturing_outlined),
      _InspectionCategory('Chemical Risks', Icons.science_outlined),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Select Inspection Type')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.inspectionSelect,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, 0, AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Frequently Used Templates',
                        style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                    const SizedBox(height: AppSpacing.sm),
                    SizedBox(
                      height: 120,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _QuickTemplateCard(
                            title: 'General OHS Inspection',
                            subtitle: '~15 min',
                            icon: Icons.fact_check_outlined,
                            onTap: () => context.push('/inspection/form/General'),
                          ),
                          _QuickTemplateCard(
                            title: 'Working at Height Check',
                            subtitle: '~12 min',
                            icon: Icons.hiking_outlined,
                            onTap: () => context.push('/inspection/form/Working%20at%20Height'),
                          ),
                          _QuickTemplateCard(
                            title: 'Fire Safety',
                            subtitle: '~10 min',
                            icon: Icons.local_fire_department_outlined,
                            onTap: () => context.push('/inspection/form/Fire%20Safety'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(AppSpacing.md),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = items[index];
                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () {
                        HapticFeedback.selectionClick();
                        final encoded = Uri.encodeComponent(item.title);
                        context.push('/inspection/form/$encoded');
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.surfaceVariant,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: context.outline),
                        ),
                        padding: const EdgeInsets.all(AppSpacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Hero(
                              tag: 'inspection-${item.title}',
                              child: CircleAvatar(
                                backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                                child: Icon(item.icon, color: AppColors.primary),
                              ),
                            ),
                            const Spacer(),
                            Text(item.title,
                                style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: items.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.md,
                  crossAxisSpacing: AppSpacing.md,
                  childAspectRatio: 1.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InspectionCategory {
  const _InspectionCategory(this.title, this.icon);

  final String title;
  final IconData icon;
}

class _QuickTemplateCard extends StatelessWidget {
  const _QuickTemplateCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const Spacer(),
            Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.xs),
            Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
