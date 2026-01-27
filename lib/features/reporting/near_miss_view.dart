import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class NearMissView extends StatefulWidget {
  const NearMissView({super.key});

  @override
  State<NearMissView> createState() => _NearMissViewState();
}

class _NearMissViewState extends State<NearMissView> {
  final List<XFile> _media = [];

  Future<void> _pickMedia() async {
    HapticFeedback.selectionClick();
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage();
    if (picked.isEmpty) return;

    final compressed = <XFile>[];
    for (final file in picked) {
      final result = await FlutterImageCompress.compressAndGetFile(
        file.path,
        '${file.path}_compressed.jpg',
        quality: 70,
      );
      if (result != null) {
        compressed.add(XFile(result.path));
      }
    }

    setState(() => _media.addAll(compressed));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ramak Kala Olay Bildirimi')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.nearMiss,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            const TextField(decoration: InputDecoration(labelText: 'Olay Özeti')),
            const SizedBox(height: AppSpacing.sm),
            const TextField(maxLines: 4, decoration: InputDecoration(labelText: 'Ramak Kala Olay Detayları')),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton.icon(
              onPressed: _pickMedia,
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('Dosya/Medya Ekle'),
            ),
            const SizedBox(height: AppSpacing.md),
            if (_media.isNotEmpty)
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: _media
                    .map(
                      (file) => ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          file.path,
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }
}
