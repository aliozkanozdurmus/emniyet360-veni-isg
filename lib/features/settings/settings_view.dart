import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/providers.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
      ),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.settings,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          children: [
            _SectionHeader('Hesap Ayarları'),
            SwitchListTile(
              title: const Text('Biyometrik Giriş'),
              value: true,
              onChanged: (_) {},
            ),
            const Divider(height: 1),
            _SectionHeader('Uygulama Ayarları'),
            ListTile(
              title: const Text('Tema'),
              subtitle: Text(themeMode.name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showThemeSheet(context, ref, themeMode),
            ),
            ListTile(
              title: const Text('Dil'),
              subtitle: Text(locale?.languageCode ?? 'tr'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showLanguageSheet(context, ref, locale),
            ),
            SwitchListTile(
              title: const Text('Bildirim İzinleri'),
              value: true,
              onChanged: (_) {},
            ),
            const Divider(height: 1),
            _SectionHeader('Veri Yönetimi'),
            ListTile(
              title: const Text('Verileri Senkronize Et'),
              trailing: const Icon(Icons.sync),
              onTap: () => HapticFeedback.selectionClick(),
            ),
            ListTile(
              title: const Text('Önbelleği Temizle'),
              trailing: const Icon(Icons.delete_outline),
              onTap: () => _confirmClearCache(context),
            ),
            const Divider(height: 1),
            _SectionHeader('Hakkında'),
            const ListTile(
              title: Text('Uygulama Sürümü'),
              subtitle: Text('v1.0.0'),
            ),
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                ),
                onPressed: () {
                  HapticFeedback.selectionClick();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Demo verileri sıfırlandı.'),
                    ),
                  );
                },
                child: const Text('Demo Verilerini Sıfırla'),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  void _showThemeSheet(BuildContext context, WidgetRef ref, ThemeMode current) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _OptionTile(
              title: 'Sistem',
              selected: current == ThemeMode.system,
              onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.system),
            ),
            _OptionTile(
              title: 'Aydınlık',
              selected: current == ThemeMode.light,
              onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.light),
            ),
            _OptionTile(
              title: 'Karanlık',
              selected: current == ThemeMode.dark,
              onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark),
            ),
          ],
        );
      },
    );
  }

  void _showLanguageSheet(BuildContext context, WidgetRef ref, Locale? current) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _OptionTile(
              title: 'Türkçe',
              selected: current?.languageCode == 'tr' || current == null,
              onTap: () => ref.read(localeProvider.notifier).setLocale(const Locale('tr')),
            ),
            _OptionTile(
              title: 'English',
              selected: current?.languageCode == 'en',
              onTap: () => ref.read(localeProvider.notifier).setLocale(const Locale('en')),
            ),
          ],
        );
      },
    );
  }

  void _confirmClearCache(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Önbelleği Temizle'),
          content: const Text('Yerel veri ve resimler temizlenecek.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Vazgeç')),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Temizle')),
          ],
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lg, AppSpacing.md, AppSpacing.sm),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({required this.title, required this.selected, required this.onTap});

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: selected ? const Icon(Icons.check, color: AppColors.primary) : null,
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
        Navigator.pop(context);
      },
    );
  }
}
