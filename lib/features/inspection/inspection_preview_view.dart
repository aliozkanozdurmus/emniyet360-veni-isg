import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:signature/signature.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class InspectionPreviewView extends StatefulWidget {
  const InspectionPreviewView({super.key});

  @override
  State<InspectionPreviewView> createState() => _InspectionPreviewViewState();
}

class _InspectionPreviewViewState extends State<InspectionPreviewView> {
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: AppColors.primary,
  );

  @override
  void dispose() {
    _signatureController.dispose();
    super.dispose();
  }

  Future<void> _exportPdf() async {
    HapticFeedback.selectionClick();
    final signature = await _signatureController.toPngBytes();

    final doc = pw.Document();
    doc.addPage(
      pw.Page(
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Denetim Özeti', style: pw.TextStyle(fontSize: 20)),
              pw.SizedBox(height: 12),
              pw.Text('Baret: Eksik'),
              pw.Text('Korkuluk: Eksik'),
              pw.Text('Açıklama: AI analizi ile dolduruldu.'),
              pw.SizedBox(height: 24),
              pw.Text('İmza:'),
              if (signature != null) pw.Image(pw.MemoryImage(signature), width: 200, height: 80),
            ],
          );
        },
      ),
    );

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/inspection_preview.pdf');
    await file.writeAsBytes(await doc.save());

    await SharePlus.instance.share(
      ShareParams(text: 'Denetim raporu', files: [XFile(file.path)]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Denetim Önizleme')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.inspectionPreview,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _SummaryTile(title: 'Baret', value: 'Eksik'),
            _SummaryTile(title: 'Korkuluk', value: 'Eksik'),
            _SummaryTile(title: 'Açıklama', value: 'AI analizi ile dolduruldu.'),
            const SizedBox(height: AppSpacing.lg),
            const Text('İmza', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 160,
              decoration: BoxDecoration(
                color: context.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.outline),
              ),
              child: Signature(
                controller: _signatureController,
                backgroundColor: context.surfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _signatureController.clear(),
                    child: const Text('Temizle'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _exportPdf,
                    child: const Text('PDF Paylaş'),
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

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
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
          Expanded(child: Text(title)),
          Text(value, style: TextStyle(color: context.textSecondary)),
        ],
      ),
    );
  }
}
