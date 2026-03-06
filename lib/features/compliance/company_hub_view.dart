import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class CompanyHubView extends StatelessWidget {
  const CompanyHubView({super.key});

  @override
  Widget build(BuildContext context) {
    final companies = [
      _CompanyCardData('Block A Site', 'Residential Project', 18, 92),
      _CompanyCardData('Block B Site', 'Industrial Facility', 12, 86),
      _CompanyCardData('Head Office', 'Management', 8, 96),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stakeholder & Company Management'),
        actions: [
          IconButton(
            onPressed: () => _showAddCompanySheet(context),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.companyHub,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _HeaderCard(onAdd: () => _showAddCompanySheet(context)),
            const SizedBox(height: AppSpacing.lg),
            Text('Registered Stakeholders', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            ...companies.map((company) => _CompanyCard(data: company)),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  void _showAddCompanySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('New Stakeholder Registration', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
              const SizedBox(height: AppSpacing.md),
              const TextField(decoration: InputDecoration(labelText: 'Company / Organization Name')),
              const SizedBox(height: AppSpacing.md),
              const TextField(decoration: InputDecoration(labelText: 'Site / Location')),
              const SizedBox(height: AppSpacing.lg),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    final messenger = ScaffoldMessenger.of(context);
                    Navigator.pop(context);
                    messenger.showSnackBar(
                      const SnackBar(content: Text('New stakeholder record created.')),
                    );
                  },
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.onAdd});

  final VoidCallback onAdd;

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
            child: const Icon(Icons.apartment_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stakeholder Portfolio',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Manage documentation and training workflows',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: context.textSecondary),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

class _CompanyCardData {
  const _CompanyCardData(this.title, this.subtitle, this.documents, this.score);

  final String title;
  final String subtitle;
  final int documents;
  final int score;
}

class _CompanyCard extends StatelessWidget {
  const _CompanyCard({required this.data});

  final _CompanyCardData data;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.business_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  data.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: context.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${data.documents} documents', style: TextStyle(color: context.textSecondary, fontSize: 12)),
              const SizedBox(height: AppSpacing.xs),
              Text('%${data.score}', style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary)),
            ],
          ),
        ],
      ),
    );
  }
}
