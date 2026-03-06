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
        ..addAll([
          'Periodic maintenance gap detected',
          'Employee OHS training needs an update',
          'Standard Operating Procedure (SOP) violation',
        ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Root Cause Analysis')),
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
              label: const Text('AI-Assisted Analysis'),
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
              title: Text('Human Factors'),
              children: [
                ListTile(title: Text('Lack of competency / experience')),
                ListTile(title: Text('Fatigue / sleep deprivation')),
              ],
            ),
            const ExpansionTile(
              title: Text('Equipment Related'),
              children: [
                ListTile(title: Text('Missing periodic inspections')),
                ListTile(title: Text('Incorrect use / tampering')),
              ],
            ),
            const ExpansionTile(
              title: Text('Environmental Conditions'),
              children: [
                ListTile(title: Text('Uneven / slippery ground surface')),
                ListTile(title: Text('Insufficient / improper lighting')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
