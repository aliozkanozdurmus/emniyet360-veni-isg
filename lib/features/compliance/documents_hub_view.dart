import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class DocumentsHubView extends StatefulWidget {
  const DocumentsHubView({super.key});

  @override
  State<DocumentsHubView> createState() => _DocumentsHubViewState();
}

class _DocumentsHubViewState extends State<DocumentsHubView> {
  String _filter = 'TÃ¼mÃ¼';

  final List<String> _filters = const [
    'TÃ¼mÃ¼',
    'Risk Analizi',
    'Acil Durum',
    'YÄ±llÄ±k Rapor',
    'EÄŸitim PlanÄ±',
    'KKD Zimmet',
  ];

  @override
  Widget build(BuildContext context) {
    final documents = [
      _DocumentCardData('Risk Analizi', 'A Blok Åžantiyesi', DateTime.now().add(const Duration(days: 18))),
      _DocumentCardData('Acil Durum Eylem PlanÄ±', 'B Blok Åžantiyesi', DateTime.now().add(const Duration(days: 42))),
      _DocumentCardData('YÄ±llÄ±k Rapor', 'Merkez Ofis', DateTime.now().add(const Duration(days: 96))),
      _DocumentCardData('EÄŸitim PlanÄ±', 'A Blok Åžantiyesi', DateTime.now().add(const Duration(days: 12))),
      _DocumentCardData('KKD Zimmet Formu', 'B Blok Åžantiyesi', DateTime.now().add(const Duration(days: 30))),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Evrak Takibi'),
        actions: [
          IconButton(
            onPressed: () => _showNewDocumentSheet(context),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.documentsHub,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _OverviewCard(onAdd: () => _showNewDocumentSheet(context)),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final isSelected = filter == _filter;
                  return ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() => _filter = filter);
                      HapticFeedback.selectionClick();
                    },
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    labelStyle: TextStyle(
                      color: isSelected ? AppColors.primary : context.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
                separatorBuilder: (context, index) => const SizedBox(width: AppSpacing.sm),
                itemCount: _filters.length,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('Aktif Evraklar', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            ...documents.map((doc) => _DocumentCard(data: doc)),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  void _showNewDocumentSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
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
              Text('Yeni Evrak', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
              const SizedBox(height: AppSpacing.md),
              _DocTypeTile('Risk Analizi'),
              _DocTypeTile('Acil Durum Eylem PlanÄ±'),
              _DocTypeTile('YÄ±llÄ±k Rapor'),
              _DocTypeTile('EÄŸitim PlanÄ±'),
              _DocTypeTile('KKD Zimmet Formu'),
            ],
          ),
        );
      },
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.onAdd});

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
            child: const Icon(Icons.folder_open, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Evrak Kontrol Merkezi', style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                const SizedBox(height: AppSpacing.xs),
                Text('Otomatik sÃ¼re hesaplama ve bildirim', style: TextStyle(color: context.textSecondary)),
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

class _DocTypeTile extends StatelessWidget {
  const _DocTypeTile(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: TextStyle(color: context.textPrimary)),
      trailing: Icon(Icons.chevron_right, color: context.textSecondary),
      onTap: () {
        HapticFeedback.selectionClick();
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Demo: $title oluÅŸturuldu.')),
        );
      },
    );
  }
}

class _DocumentCardData {
  const _DocumentCardData(this.title, this.company, this.dueDate);

  final String title;
  final String company;
  final DateTime dueDate;
}

class _DocumentCard extends StatelessWidget {
  const _DocumentCard({required this.data});

  final _DocumentCardData data;

  int _daysLeft(DateTime date) {
    return date.difference(DateTime.now()).inDays;
  }

  @override
  Widget build(BuildContext context) {
    final daysLeft = _daysLeft(data.dueDate);
    final warning = daysLeft <= 14;
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        HapticFeedback.selectionClick();
        context.push('/documents/detail');
      },
      child: Container(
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
                color: (warning ? Theme.of(context).colorScheme.error : AppColors.primary).withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.description_outlined,
                color: warning ? Theme.of(context).colorScheme.error : AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.title, style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(data.company, style: TextStyle(color: context.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Kalan', style: TextStyle(color: context.textSecondary, fontSize: 11)),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '$daysLeft gÃ¼n',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: warning ? Theme.of(context).colorScheme.error : context.textPrimary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

