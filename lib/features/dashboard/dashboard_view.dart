import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshWrapper(
      onRefresh: () async {},
      accentColor: AppPageGradients.dashboard,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 150,
            backgroundColor: context.surface,
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.only(
                  left: AppSpacing.md,
                  right: AppSpacing.md,
                  top: AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () {
                            HapticFeedback.selectionClick();
                            context.go('/app/profile');
                          },
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: context.surfaceVariant,
                            child: Icon(Icons.person, color: context.textPrimary),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Merhaba, Ahmet',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: context.textPrimary,
                                ),
                              ),
                              DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  isDense: true,
                                  value: 'A Blok Şantiyesi',
                                  dropdownColor: context.surfaceVariant,
                                  iconEnabledColor: context.textSecondary,
                                  style: TextStyle(
                                    color: context.textSecondary,
                                    fontSize: 12,
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'A Blok Şantiyesi',
                                      child: Text('A Blok Şantiyesi'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'B Blok Şantiyesi',
                                      child: Text('B Blok Şantiyesi'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'Merkez Ofis',
                                      child: Text('Merkez Ofis'),
                                    ),
                                  ],
                                  onChanged: (_) {},
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            HapticFeedback.selectionClick();
                            context.push('/ai/chat');
                          },
                          icon: Icon(Icons.smart_toy_outlined, color: context.textPrimary),
                        ),
                        IconButton(
                          onPressed: () {
                            HapticFeedback.selectionClick();
                            context.push('/notifications');
                          },
                          icon: Icon(Icons.notifications_none, color: context.textPrimary),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: AppSpacing.md),
                _WeatherAndFitCard(),
                const SizedBox(height: AppSpacing.lg),
                _Scorecards(),
                const SizedBox(height: AppSpacing.lg),
                _ComplianceBento(),
                const SizedBox(height: AppSpacing.lg),
                _AnalyticsSection(),
                const SizedBox(height: AppSpacing.lg),
                _AiInsightCard(),
                const SizedBox(height: AppSpacing.lg),
                _UpcomingTasks(),
                const SizedBox(height: AppSpacing.xxxl),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherAndFitCard extends StatelessWidget {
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
          Icon(Icons.cloud_outlined, color: context.textPrimary, size: 32),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('24°C', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
              Text('Parçalı bulutlu', style: TextStyle(color: context.textSecondary, fontSize: 12)),
            ],
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () => context.push('/fit-to-work'),
            child: const Text('Testi Başlat'),
          ),
        ],
      ),
    );
  }
}

class _Scorecards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _Scorecard(title: 'Kazasız İş Günü', value: '128'),
          _Scorecard(title: 'Bekleyen Görevler', value: '7'),
          _Scorecard(title: 'DÖF (Düzeltici Önleyici Faaliyet)', value: '3'),
        ],
      ),
    );
  }
}

class _Scorecard extends StatelessWidget {
  const _Scorecard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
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
          Text(title, style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
          const SizedBox(height: AppSpacing.xs),
          Text('Son 24 saat', style: TextStyle(color: context.textTertiary, fontSize: 11)),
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
        Text('Uyum Merkezi', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: _BentoTile(
                height: 160,
                title: 'Dokümantasyon Yönetimi',
                subtitle: 'Süreç Takibi',
                icon: Icons.folder_open,
                onTap: () => context.push('/documents-hub'),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                children: [
                  _BentoTile(
                    height: 76,
                    title: 'Yeni Firma Kaydı',
                    subtitle: 'Paydaş Yönetimi',
                    icon: Icons.apartment_outlined,
                    onTap: () => context.push('/company-hub'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _BentoTile(
                    height: 76,
                    title: 'İSG Takvimi',
                    subtitle: 'Periyodik Kontroller',
                    icon: Icons.calendar_today_outlined,
                    onTap: () => context.push('/compliance-calendar'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BentoTile extends StatelessWidget {
  const _BentoTile({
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

class _AnalyticsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text('Performans Analitiği', style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: AppSpacing.sm),
        _TrendChartCard(),
        SizedBox(height: AppSpacing.md),
        _ComplianceChartCard(),
      ],
    );
  }
}

class _TrendChartCard extends StatelessWidget {
  const _TrendChartCard();

  List<FlSpot> _spots() {
    return const [
      FlSpot(0, 62),
      FlSpot(1, 68),
      FlSpot(2, 64),
      FlSpot(3, 72),
      FlSpot(4, 78),
      FlSpot(5, 74),
      FlSpot(6, 82),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('İSG Güvenlik Skoru', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          Text('Son 7 günlük trend', style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 140,
            child: LineChart(
              LineChartData(
                minX: 0,
                maxX: 6,
                minY: 50,
                maxY: 90,
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 10,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: context.outline.withAlpha(80), strokeWidth: 1);
                  },
                ),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: _spots(),
                    isCurved: true,
                    color: AppColors.primary,
                    barWidth: 3,
                    dotData: const FlDotData(show: false),
                    belowBarData: BarAreaData(
                      show: true,
                      color: AppColors.primary.withAlpha(38),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ComplianceChartCard extends StatelessWidget {
  const _ComplianceChartCard();

  List<BarChartGroupData> _bars() {
    return [
      BarChartGroupData(
        x: 0,
        barRods: [BarChartRodData(toY: 78, width: 10, color: AppColors.primary)],
      ),
      BarChartGroupData(
        x: 1,
        barRods: [BarChartRodData(toY: 64, width: 10, color: AppColors.secondary)],
      ),
      BarChartGroupData(
        x: 2,
        barRods: [BarChartRodData(toY: 72, width: 10, color: AppColors.primary.withAlpha(180))],
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('İSG Uyumluluk Dağılımı', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          Text('Saha bazlı analiz', style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 140,
            child: BarChart(
              BarChartData(
                maxY: 100,
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  horizontalInterval: 20,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(color: context.outline.withAlpha(80), strokeWidth: 1);
                  },
                ),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        const labels = ['A', 'B', 'M'];
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            labels[value.toInt()],
                            style: TextStyle(color: context.textSecondary, fontSize: 11),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                barGroups: _bars(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiInsightCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Akıllı Özet', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Bugün rüzgar hızı yüksek. Vinç çalışmalarında güvenlik mesafesine dikkat edin.',
            style: TextStyle(color: context.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _UpcomingTasks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Yaklaşan Görevler', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: AppSpacing.sm),
        ...List.generate(3, (index) {
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.sm),
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.surfaceVariant,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.outline),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline, color: AppColors.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text('Bugün yapılacak denetim ${index + 1}'),
                ),
                Icon(Icons.chevron_right, color: context.textSecondary),
              ],
            ),
          );
        }),
      ],
    );
  }
}



