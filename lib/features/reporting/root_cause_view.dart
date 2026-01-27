import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class RootCauseView extends StatefulWidget {
  const RootCauseView({super.key});

  @override
  State<RootCauseView> createState() => _RootCauseViewState();
}

class _RootCauseViewState extends State<RootCauseView> {
  final List<String> _aiSuggestions = [];

  Future<void> _loadSuggestions() async {
    HapticFeedback.selectionClick();
    await Future<void>.delayed(const Duration(milliseconds: 400));
    setState(() {
      _aiSuggestions
        ..clear()
        ..addAll(['Periyodik bakım eksikliği tespit edildi', 'Çalışan İSG eğitimi güncellemesi gerekiyor', 'Standart Operasyon Prosedürü (SOP) ihlali']);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kök Neden Analizi')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.rootCause,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            ElevatedButton.icon(
              onPressed: _loadSuggestions,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Yapay Zeka Destekli Analiz'),
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: _aiSuggestions
                  .map(
                    (suggestion) => Chip(
                      label: Text(suggestion),
                      backgroundColor: context.surfaceVariant,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.lg),
            const ExpansionTile(
              title: Text('İnsan Faktörü'),
              children: [
                ListTile(title: Text('Yetkinlik/Deneyim eksikliği')),
                ListTile(title: Text('Yorgunluk/Uykusuzluk')),
              ],
            ),
            const ExpansionTile(
              title: Text('Ekipman Kaynaklı'),
              children: [
                ListTile(title: Text('Periyodik kontrol eksikliği')),
                ListTile(title: Text('Hatalı kullanım/Manipülasyon')),
              ],
            ),
            const ExpansionTile(
              title: Text('Çevresel Koşullar'),
              children: [
                ListTile(title: Text('Düzensiz/Kaygan saha zemini')),
                ListTile(title: Text('Yetersiz/Uygunsuz aydınlatma')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
