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
                _SectionTitle('Hızlı İş Akışı'),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 140,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _QuickCard(
                        title: 'Saha Denetimi',
                        subtitle: 'Denetim başlat',
                        icon: Icons.play_circle_outline,
                        onTap: () => context.push('/inspection/select'),
                      ),
                      _QuickCard(
                        title: 'Risk Değerlendirmesi',
                        subtitle: 'Yeni analiz',
                        icon: Icons.assessment_outlined,
                        onTap: () => context.push('/risk/list'),
                      ),
                      _QuickCard(
                        title: 'Çalışma İzinleri',
                        subtitle: 'PTW (İzin) formu',
                        icon: Icons.assignment_outlined,
                        onTap: () => context.push('/permit'),
                      ),
                      _QuickCard(
                        title: 'Varlık/Ekipman Tara',
                        subtitle: 'QR okuyucu',
                        icon: Icons.qr_code_scanner,
                        onTap: () => context.push('/qr-scanner'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Paydaş & Dokümantasyon'),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: _BentoCard(
                        height: 170,
                        title: 'Yeni Paydaş Kaydı',
                        subtitle: 'Sözleşmeli firma/alt işveren',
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
                            title: 'Belge Yönetimi',
                            subtitle: 'Periyodik kontroller',
                            icon: Icons.folder_open,
                            onTap: () => context.push('/documents-hub'),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          _BentoCard(
                            height: 80,
                            title: 'İSG Takvimi',
                            subtitle: 'Ajanda ve hatırlatıcılar',
                            icon: Icons.calendar_today_outlined,
                            onTap: () => context.push('/compliance-calendar'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Operasyonel Modüller'),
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
                      title: 'Onay Bekleyen İzinler',
                      icon: Icons.approval_outlined,
                      onTap: () => context.push('/permit-approval'),
                    ),
                    _ModuleTile(
                      title: 'Envanter ve Ekipman',
                      icon: Icons.inventory_2_outlined,
                      onTap: () => context.push('/asset/detail'),
                    ),
                    _ModuleTile(
                      title: 'KKD Teslim/Zimmet',
                      icon: Icons.badge_outlined,
                      onTap: () => context.push('/ppe-assignment'),
                    ),
                    _ModuleTile(
                      title: 'Sağlık Kayıtları',
                      icon: Icons.monitor_heart_outlined,
                      onTap: () => context.push('/health-records'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                _SectionTitle('Ölçüm ve Saha Araçları'),
                const SizedBox(height: AppSpacing.sm),
                SizedBox(
                  height: 120,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _QuickCard(
                        title: 'Gürültü Ölçer',
                        subtitle: 'dB düzey analizi',
                        icon: Icons.graphic_eq,
                        onTap: () => context.push('/noise-meter'),
                      ),
                      _QuickCard(
                        title: 'Ziyaretçi Yönetimi',
                        subtitle: 'Giriş/Çıkış kayıt',
                        icon: Icons.badge_outlined,
                        onTap: () => context.push('/visitor-pass'),
                      ),
                      _QuickCard(
                        title: 'Vardiya Teslimi',
                        subtitle: 'Handover raporu',
                        icon: Icons.assignment_outlined,
                        onTap: () => context.push('/shift-handover'),
                      ),
                      _QuickCard(
                        title: 'Acil Durum Yoklaması',
                        subtitle: 'Toplanma merkezi',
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

