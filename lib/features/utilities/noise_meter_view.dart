import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class NoiseMeterView extends StatefulWidget {
  const NoiseMeterView({super.key});

  @override
  State<NoiseMeterView> createState() => _NoiseMeterViewState();
}

class _NoiseMeterViewState extends State<NoiseMeterView> with SingleTickerProviderStateMixin {
  final _random = Random();
  late Timer _timer;
  double _db = 40;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 700), (timer) {
      setState(() => _db = 38 + _random.nextDouble() * 72);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isHigh = _db >= 85;
    final scheme = Theme.of(context).colorScheme;
    final accent = isHigh ? scheme.error : AppColors.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Gürültü Seviyesi Ölçümü')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.noiseMeter,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: context.outline),
              ),
              child: Column(
                children: [
                  Text('Anlık Ortam Gürültüsü', style: TextStyle(color: context.textSecondary)),
                  const SizedBox(height: AppSpacing.md),
                  _RadialGauge(value: _db, color: accent),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    '${_db.toStringAsFixed(1)} dB',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: context.textPrimary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                     isHigh ? 'Kritik Seviye' : 'Güvenli Seviye',
                     style: TextStyle(color: context.textSecondary),
                   ),
                  const SizedBox(height: AppSpacing.lg),
                  _WaveformBar(value: _db / 120, color: accent),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: isHigh ? scheme.error.withValues(alpha: 0.16) : context.surfaceVariant,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: context.outline),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.hearing, color: accent),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      isHigh
                          ? '85 dB üzerine çıkıldı. Kulak koruyucu donanım kullanılması zorunludur.'
                          : 'Gürültü düzeyi güvenli çalışma aralığındadır.',
                      style: TextStyle(color: context.textPrimary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _RadialGauge extends StatelessWidget {
  const _RadialGauge({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value / 120),
      duration: const Duration(milliseconds: 600),
      builder: (context, progress, _) {
        return SizedBox(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: 1,
                strokeWidth: 10,
                color: context.outline.withValues(alpha: 0.5),
                backgroundColor: Colors.transparent,
              ),
              CircularProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                strokeWidth: 10,
                color: color,
                backgroundColor: Colors.transparent,
              ),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: color.withValues(alpha: 0.08),
                ),
                child: const Icon(Icons.graphic_eq, size: 32, color: AppColors.primary),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WaveformBar extends StatelessWidget {
  const _WaveformBar({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final bars = List.generate(24, (index) => (sin(index / 2) + 1) / 2);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: bars.map((level) {
        final height = 12 + (level * 28 * value.clamp(0.2, 1.0));
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          width: 6,
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(6),
          ),
        );
      }).toList(),
    );
  }
}

