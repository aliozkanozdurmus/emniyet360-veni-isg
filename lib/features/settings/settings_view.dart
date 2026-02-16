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
        title: const Text('Settings'),
      ),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.settings,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          children: [
            _SectionHeader('Account Settings'),
            SwitchListTile(
              title: const Text('Biometric Sign-In'),
              value: true,
              onChanged: (_) {},
            ),
            const Divider(height: 1),
            _SectionHeader('App Settings'),
            ListTile(
              title: const Text('Theme'),
              subtitle: Text(themeMode.name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showThemeSheet(context, ref, themeMode),
            ),
            ListTile(
              title: const Text('Language'),
              subtitle: Text(locale?.languageCode ?? 'tr'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showLanguageSheet(context, ref, locale),
            ),
            SwitchListTile(
              title: const Text('Notification Permissions'),
              value: true,
              onChanged: (_) {},
            ),
            const Divider(height: 1),
            _SectionHeader('Data Management'),
            ListTile(
              title: const Text('Sync Data'),
              trailing: const Icon(Icons.sync),
              onTap: () => HapticFeedback.selectionClick(),
            ),
            ListTile(
              title: const Text('Clear Cache'),
              trailing: const Icon(Icons.delete_outline),
              onTap: () => _confirmClearCache(context),
            ),
            const Divider(height: 1),
            _SectionHeader('About'),
            const ListTile(
              title: Text('App Version'),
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
                      content: Text('Demo data reset.'),
                    ),
                  );
                },
                child: const Text('Reset Demo Data'),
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
              title: 'System',
              selected: current == ThemeMode.system,
              onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.system),
            ),
            _OptionTile(
              title: 'Light',
              selected: current == ThemeMode.light,
              onTap: () => ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.light),
            ),
            _OptionTile(
              title: 'Dark',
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
              title: 'Turkish',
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
          title: const Text('Clear Cache'),
          content: const Text('Local data and images will be cleared.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Clear')),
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
