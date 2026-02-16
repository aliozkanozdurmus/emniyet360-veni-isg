import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class ProfileMenuView extends StatelessWidget {
  const ProfileMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshWrapper(
      onRefresh: () async {},
      accentColor: AppPageGradients.profile,
      child: ListView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        children: [
          const SizedBox(height: AppSpacing.md),
          _ProfileHeader(),
          const SizedBox(height: AppSpacing.lg),
          _PersonalInsights(),
          const SizedBox(height: AppSpacing.lg),
          _ComplianceBento(),
          const SizedBox(height: AppSpacing.lg),
          _BadgesRow(),
          const SizedBox(height: AppSpacing.lg),
          _QuickLinks(),
          const SizedBox(height: AppSpacing.xxxl),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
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
          CircleAvatar(
            radius: 28,
            backgroundColor: context.surface,
            child: Icon(Icons.person, color: context.textPrimary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alex Carter', style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary)),
                const SizedBox(height: AppSpacing.xs),
                Text('OHS Specialist - Block A Site', style: TextStyle(color: context.textSecondary)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              HapticFeedback.selectionClick();
              context.push('/settings');
            },
            icon: Icon(Icons.settings_outlined, color: context.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _ComplianceBento extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Compliance Summary', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 190,
          child: Row(
            children: [
              Expanded(
                child: _BentoCard(
                  title: 'KPI Score',
                  subtitle: 'Monthly trend',
                  child: const _MiniTrendChart(),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  children: [
                    _StatTile(label: 'Completed', value: '24'),
                    const SizedBox(height: AppSpacing.md),
                    _StatTile(label: 'Open Docs', value: '6'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _BentoWideCard(
          title: 'Company Portfolio',
          subtitle: '3 companies active',
          icon: Icons.apartment_outlined,
          onTap: () => context.push('/company-hub'),
        ),
      ],
    );
  }
}

class _QuickLinks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Account & Quick Access', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
        const SizedBox(height: AppSpacing.sm),
        _ActionTile(
          title: 'Documents',
          subtitle: 'Manage all documents',
          icon: Icons.folder_open,
          onTap: () => context.push('/documents-hub'),
        ),
        _ActionTile(
          title: 'Compliance Calendar',
          subtitle: 'Deadlines and reminders',
          icon: Icons.event_available_outlined,
          onTap: () => context.push('/compliance-calendar'),
        ),
        _ActionTile(
          title: 'Settings',
          subtitle: 'Theme, language, notifications',
          icon: Icons.tune,
          onTap: () => context.push('/settings'),
        ),
        _ActionTile(
          title: 'Notifications',
          subtitle: 'Recent activity',
          icon: Icons.notifications_none,
          onTap: () => context.push('/notifications'),
        ),
        _ActionTile(
          title: 'AI Assistant',
          subtitle: 'Procedure questions',
          icon: Icons.smart_toy_outlined,
          onTap: () => context.push('/ai/chat'),
        ),
      ],
    );
  }
}

class _PersonalInsights extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Personal Performance', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 190,
          child: Row(
            children: [
              Expanded(
                child: _BentoCard(
                  title: 'Inspection Rhythm',
                  subtitle: 'Last 6 weeks',
                  child: const _MiniTrendChart(),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  children: [
                    _StatTile(label: 'Active Inspections', value: '7'),
                    const SizedBox(height: AppSpacing.md),
                    _StatTile(label: 'Near Miss', value: '4'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Row(
          children: const [
            Expanded(
              child: _ProgressTile(
                title: 'Training Completion',
                subtitle: 'This month',
                valueLabel: '%82',
                progress: 0.82,
                icon: Icons.school_outlined,
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: _ProgressTile(
                title: 'Action Closure',
                subtitle: '30 days',
                valueLabel: '%68',
                progress: 0.68,
                icon: Icons.check_circle_outline,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BadgesRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final badges = const [
      _BadgeItem(label: 'Training Leader', icon: Icons.verified_outlined),
      _BadgeItem(label: 'Field Inspection', icon: Icons.engineering_outlined),
      _BadgeItem(label: 'Action Speed', icon: Icons.flash_on_outlined),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Badges', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) => badges[index],
            separatorBuilder: (_, index) => const SizedBox(width: AppSpacing.md),
            itemCount: badges.length,
          ),
        ),
      ],
    );
  }
}

class _MiniTrendChart extends StatelessWidget {
  const _MiniTrendChart();

  @override
  Widget build(BuildContext context) {
    final spots = const [
      FlSpot(0, 48),
      FlSpot(1, 52),
      FlSpot(2, 55),
      FlSpot(3, 60),
      FlSpot(4, 58),
      FlSpot(5, 64),
    ];

    return SizedBox(
      height: 110,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: 5,
          minY: 40,
          maxY: 70,
          gridData: FlGridData(
            show: true,
            horizontalInterval: 10,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) {
              return FlLine(color: context.outline.withValues(alpha: 0.6), strokeWidth: 1);
            },
          ),
          titlesData: const FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 3,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressTile extends StatelessWidget {
  const _ProgressTile({
    required this.title,
    required this.subtitle,
    required this.valueLabel,
    required this.progress,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String valueLabel;
  final double progress;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
                  ],
                ),
              ),
              Text(valueLabel, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: context.surface,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeItem extends StatelessWidget {
  const _BadgeItem({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(AppSpacing.md),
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
              color: AppColors.primary.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: TextStyle(color: context.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}

class _BentoCard extends StatelessWidget {
  const _BentoCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const SizedBox(height: AppSpacing.sm),
          Expanded(child: child),
        ],
      ),
    );
  }
}

class _BentoWideCard extends StatelessWidget {
  const _BentoWideCard({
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
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: context.outline),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primary),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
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

class _ActionTile extends StatelessWidget {
  const _ActionTile({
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
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 2),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: context.outline),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: TextStyle(color: context.textPrimary, fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: TextStyle(color: context.textSecondary)),
      trailing: Icon(Icons.chevron_right, color: context.textSecondary),
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
    );
  }
}

