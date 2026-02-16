import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class ComplianceCalendarView extends StatelessWidget {
  const ComplianceCalendarView({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _CalendarItem('Risk Assessment Renewal', 'Block A Site', DateTime.now().add(const Duration(days: 18))),
      _CalendarItem('Fire System Periodic Inspection', 'Block B Site', DateTime.now().add(const Duration(days: 22))),
      _CalendarItem('OHS Annual Training Plan', 'Head Office', DateTime.now().add(const Duration(days: 40))),
      _CalendarItem('First Aid Certificate Renewal', 'Block A Site', DateTime.now().add(const Duration(days: 9))),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('OHS Compliance Calendar')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.calendar,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _CalendarHeader(),
            const SizedBox(height: AppSpacing.lg),
            Text('Upcoming Deadlines', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            ...items.map((item) => _CalendarCard(item: item)),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _CalendarHeader extends StatelessWidget {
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
            child: const Icon(Icons.calendar_today_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Calendar & Alerts', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                const SizedBox(height: AppSpacing.xs),
                Text('Document and training expirations are tracked automatically',
                    style: TextStyle(color: context.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarItem {
  const _CalendarItem(this.title, this.location, this.date);

  final String title;
  final String location;
  final DateTime date;
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.item});

  final _CalendarItem item;

  int _daysLeft(DateTime date) {
    return date.difference(DateTime.now()).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = _daysLeft(item.date);
    final isUrgent = daysLeft <= 10;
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
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: (isUrgent ? Theme.of(context).colorScheme.error : AppColors.primary).withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.event_available_outlined,
              color: isUrgent ? Theme.of(context).colorScheme.error : AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                const SizedBox(height: AppSpacing.xs),
                Text(item.location, style: TextStyle(color: context.textSecondary, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Remaining', style: TextStyle(color: context.textSecondary, fontSize: 11)),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '$daysLeft days',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: isUrgent ? Theme.of(context).colorScheme.error : context.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

