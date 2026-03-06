import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class RiskMatrixView extends StatefulWidget {
  const RiskMatrixView({super.key});

  @override
  State<RiskMatrixView> createState() => _RiskMatrixViewState();
}

class _RiskMatrixViewState extends State<RiskMatrixView> {
  int _severity = 3;
  int _likelihood = 3;

  int get _score => _severity * _likelihood;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Risk Matrix')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.riskMatrix,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _RiskBentoRow(score: _score),
            _ScoreCard(score: _score),
            const SizedBox(height: AppSpacing.lg),
            Text('Severity (S): $_severity', style: const TextStyle(fontWeight: FontWeight.w600)),
            Slider(
              value: _severity.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: '$_severity',
              onChanged: (value) => setState(() => _severity = value.round()),
            ),
            Text('Likelihood (L): $_likelihood', style: const TextStyle(fontWeight: FontWeight.w600)),
            Slider(
              value: _likelihood.toDouble(),
              min: 1,
              max: 5,
              divisions: 4,
              label: '$_likelihood',
              onChanged: (value) => setState(() => _likelihood = value.round()),
            ),
            const SizedBox(height: AppSpacing.lg),
            _MatrixGrid(selected: Offset(_severity.toDouble(), _likelihood.toDouble())),
          ],
        ),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.score});

  final int score;

  Color _scoreColor(BuildContext context, int score) {
    final scheme = Theme.of(context).colorScheme;
    if (score <= 5) return scheme.primary;
    if (score <= 12) return scheme.tertiary;
    return scheme.error;
  }

  @override
  Widget build(BuildContext context) {
    final color = _scoreColor(context, score);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.outline),
      ),
      child: Row(
        children: [
          const Text('Risk Score (R x S)', style: TextStyle(fontWeight: FontWeight.w600)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              score.toString(),
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _RiskBentoRow extends StatelessWidget {
  const _RiskBentoRow({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = score <= 5
        ? scheme.primary
        : score <= 12
            ? scheme.tertiary
            : scheme.error;
    return Row(
      children: [
        Expanded(
          child: _BentoTile(
            title: 'Score',
            subtitle: 'Current risk',
            value: score.toString(),
            color: color,
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: _BentoTile(
            title: 'Category',
            subtitle: 'Matrix',
            value: '5x5',
            color: scheme.primary,
          ),
        ),
      ],
    );
  }
}

class _BentoTile extends StatelessWidget {
  const _BentoTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String value;
  final Color color;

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
          Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: TextStyle(color: context.textSecondary, fontSize: 12)),
          const SizedBox(height: AppSpacing.sm),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _MatrixGrid extends StatelessWidget {
  const _MatrixGrid({required this.selected});

  final Offset selected;

  Color _cellColor(BuildContext context, int row, int col) {
    final scheme = Theme.of(context).colorScheme;
    final score = (row + 1) * (col + 1);
    if (score <= 5) return scheme.primary.withValues(alpha: 0.28);
    if (score <= 12) return scheme.tertiary.withValues(alpha: 0.28);
    return scheme.error.withValues(alpha: 0.28);
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 6,
        crossAxisSpacing: 6,
      ),
      itemCount: 25,
      itemBuilder: (context, index) {
        final row = index ~/ 5;
        final col = index % 5;
        final isSelected = (row + 1) == selected.dy && (col + 1) == selected.dx;
        return Container(
          decoration: BoxDecoration(
            color: _cellColor(context, row, col),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isSelected ? Theme.of(context).colorScheme.primary : context.outline,
              width: isSelected ? 2 : 1,
            ),
          ),
        );
      },
    );
  }
}

