import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nfc_manager/nfc_manager.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class ToolboxView extends StatefulWidget {
  const ToolboxView({super.key});

  @override
  State<ToolboxView> createState() => _ToolboxViewState();
}

class _ToolboxViewState extends State<ToolboxView> {
  final Map<String, bool> _participants = {
    'Ayşe Demir': false,
    'Mehmet Kaya': false,
    'Zeynep Arslan': false,
    'Ali Yılmaz': false,
  };
  bool _nfcAvailable = false;

  @override
  void initState() {
    super.initState();
    _checkNfc();
  }

  Future<void> _checkNfc() async {
    final availability = await NfcManager.instance.checkAvailability();
    setState(() => _nfcAvailable = availability == NfcAvailability.enabled);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toolbox Konuşması')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.toolbox,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            if (_nfcAvailable)
              ElevatedButton.icon(
                onPressed: () {
                  HapticFeedback.selectionClick();
                },
                icon: const Icon(Icons.nfc),
                label: const Text('NFC ile Katılım Al'),
              ),
            const SizedBox(height: AppSpacing.md),
            ..._participants.entries.map(
              (entry) => CheckboxListTile(
                value: entry.value,
                title: Text(entry.key),
                onChanged: (value) {
                  setState(() => _participants[entry.key] = value ?? false);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
