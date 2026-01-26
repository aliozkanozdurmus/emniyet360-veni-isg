import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class DocumentDetailView extends StatelessWidget {
  const DocumentDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Evrak DetayÄ±')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.documentsHub,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _DocumentSummaryCard(),
            const SizedBox(height: AppSpacing.lg),
            _AttachmentCard(),
            const SizedBox(height: AppSpacing.lg),
            _ActionsRow(),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }
}

class _DocumentSummaryCard extends StatelessWidget {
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
          Text('Risk Analizi', style: TextStyle(fontWeight: FontWeight.w700, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.xs),
          Text('A Blok Åžantiyesi', style: TextStyle(color: context.textSecondary)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              _Tag('Son gÃ¼ncelleme', '12 gÃ¼n Ã¶nce'),
              const SizedBox(width: AppSpacing.sm),
              _Tag('GeÃ§erlilik', '18 gÃ¼n'),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttachmentCard extends StatelessWidget {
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
          Text('PDF ve Ekler', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
          const SizedBox(height: AppSpacing.sm),
          _AttachmentTile('risk_analizi_v3.pdf'),
          _AttachmentTile('ek_rapor_1.pdf'),
        ],
      ),
    );
  }
}

class _ActionsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              HapticFeedback.selectionClick();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demo: PDF eklendi.')),
              );
            },
            icon: const Icon(Icons.upload_file),
            label: const Text('PDF Ekle'),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              HapticFeedback.selectionClick();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demo: PDF gÃ¶rÃ¼ntÃ¼lendi.')),
              );
            },
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('GÃ¶rÃ¼ntÃ¼le'),
          ),
        ),
      ],
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  const _AttachmentTile(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(Icons.picture_as_pdf, color: AppColors.primary),
      ),
      title: Text(title, style: TextStyle(color: context.textPrimary)),
      trailing: Icon(Icons.chevron_right, color: context.textSecondary),
      onTap: () {
        HapticFeedback.selectionClick();
      },
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag(this.title, this.value);

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        '$title: $value',
        style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600),
      ),
    );
  }
}

