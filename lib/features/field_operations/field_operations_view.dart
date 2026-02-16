import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class FieldOperationsView extends StatelessWidget {
  const FieldOperationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshWrapper(
      onRefresh: () async {},
      accentColor: AppPageGradients.fieldOps,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.md),
                _SectionTitle('Quick Workflow'),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 140,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _QuickCard(
                        title: 'Field Inspection',
                        subtitle: 'Start inspection',
                        icon: Icons.play_circle_outline,
                        onTap: () => context.push('/inspection/select'),
                      ),
                      _QuickCard(
                        title: 'Risk Assessment',
                        subtitle: 'New analysis',
                        icon: Icons.assessment_outlined,
                        onTap: () => context.push('/risk/list'),
                      ),
                      _QuickCard(
                        title: 'Work Permits',
                        subtitle: 'PTW form',
                        icon: Icons.assignment_outlined,
                        onTap: () => context.push('/permit'),
                      ),
                      _QuickCard(
                        title: 'Scan Asset / Equipment',
                        subtitle: 'QR scanner',
                        icon: Icons.qr_code_scanner,
                        onTap: () => context.push('/qr-scanner'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Stakeholders & Documentation'),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: _BentoCard(
                        height: 170,
                        title: 'New Stakeholder Registration',
                        subtitle: 'Contracted company / subcontractor',
                        icon: Icons.apartment_outlined,
                        onTap: () => context.push('/company-hub'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        children: [
                          _BentoCard(
                            height: 80,
                            title: 'Document Management',
                            subtitle: 'Periodic checks',
                            icon: Icons.folder_open,
                            onTap: () => context.push('/documents-hub'),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          _BentoCard(
                            height: 80,
                            title: 'OHS Calendar',
                            subtitle: 'Agenda and reminders',
                            icon: Icons.calendar_today_outlined,
                            onTap: () => context.push('/compliance-calendar'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Operational Modules'),
                const SizedBox(height: AppSpacing.sm),
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 1.25,
                  children: [
                    _ModuleTile(
                      title: 'Pending Permit Approvals',
                      icon: Icons.approval_outlined,
                      onTap: () => context.push('/permit-approval'),
                    ),
                    _ModuleTile(
                      title: 'Inventory & Equipment',
                      icon: Icons.inventory_2_outlined,
                      onTap: () => context.push('/asset/detail'),
                    ),
                    _ModuleTile(
                      title: 'PPE Issuance',
                      icon: Icons.badge_outlined,
                      onTap: () => context.push('/ppe-assignment'),
                    ),
                    _ModuleTile(
                      title: 'Health Records',
                      icon: Icons.monitor_heart_outlined,
                      onTap: () => context.push('/health-records'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Measurement & Field Tools'),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _QuickCard(
                        title: 'Noise Meter',
                        subtitle: 'dB level analysis',
                        icon: Icons.graphic_eq,
                        onTap: () => context.push('/noise-meter'),
                      ),
                      _QuickCard(
                        title: 'Visitor Management',
                        subtitle: 'Check-in / check-out log',
                        icon: Icons.badge_outlined,
                        onTap: () => context.push('/visitor-pass'),
                      ),
                      _QuickCard(
                        title: 'Shift Handover',
                        subtitle: 'Handover report',
                        icon: Icons.assignment_outlined,
                        onTap: () => context.push('/shift-handover'),
                      ),
                      _QuickCard(
                        title: 'Emergency Roll Call',
                        subtitle: 'Assembly point',
                        icon: Icons.location_on_outlined,
                        onTap: () => context.push('/assembly-point'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxxl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary),
    );
  }
}

class _QuickCard extends StatelessWidget {
  const _QuickCard({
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
        width: 190,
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
              width: 38,
              height: 38,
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

class _BentoCard extends StatelessWidget {
  const _BentoCard({
    required this.height,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final double height;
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
        height: height,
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

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceVariant,
          borderRadius: BorderRadius.circular(16),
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
          ],
        ),
      ),
    );
  }
}

