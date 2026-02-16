import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:collection/collection.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:share_plus/share_plus.dart';
import 'package:signature/signature.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class PpeAssignmentView extends StatefulWidget {
  const PpeAssignmentView({super.key});

  @override
  State<PpeAssignmentView> createState() => _PpeAssignmentViewState();
}

class _PpeAssignmentViewState extends State<PpeAssignmentView> {
  final _barcodeController = TextEditingController();
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 2,
    penColor: AppColors.primary,
  );

  @override
  void dispose() {
    _barcodeController.dispose();
    _signatureController.dispose();
    super.dispose();
  }

  Future<void> _scanBarcode() async {
    HapticFeedback.selectionClick();
    final value = await showDialog<String>(
      context: context,
      builder: (context) {
        String? scanned;
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          content: SizedBox(
            width: 300,
            height: 300,
            child: MobileScanner(
              onDetect: (capture) {
                final code = capture.barcodes.firstOrNull?.rawValue;
                if (code != null) {
                  scanned = code;
                  Navigator.of(context).pop(scanned);
                }
              },
            ),
          ),
        );
      },
    );

    if (value != null) {
      _barcodeController.text = value;
    }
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
              pw.Text('PPE Assignment Form', style: pw.TextStyle(fontSize: 20)),
              pw.SizedBox(height: 12),
              pw.Text('Barcode: ${_barcodeController.text}'),
              pw.SizedBox(height: 24),
              pw.Text('Signature:'),
              if (signature != null) pw.Image(pw.MemoryImage(signature), width: 200, height: 80),
            ],
          );
        },
      ),
    );

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/ppe_assignment.pdf');
    await file.writeAsBytes(await doc.save());

    await SharePlus.instance.share(
      ShareParams(text: 'PPE Assignment PDF', files: [XFile(file.path)]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PPE Assignment')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.ppeAssignment,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            TextField(
              controller: _barcodeController,
              decoration: InputDecoration(
                labelText: 'Barcode',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.qr_code_scanner),
                  onPressed: _scanBarcode,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const Text('Digital Signature', style: TextStyle(fontWeight: FontWeight.w600)),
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
                    child: const Text('Clear'),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _exportPdf,
                    child: const Text('Generate PDF'),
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
