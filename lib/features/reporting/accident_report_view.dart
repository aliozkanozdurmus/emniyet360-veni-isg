import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:speech_to_text/speech_to_text.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class AccidentReportView extends StatefulWidget {
  const AccidentReportView({super.key});

  @override
  State<AccidentReportView> createState() => _AccidentReportViewState();
}

class _AccidentReportViewState extends State<AccidentReportView> {
  int _currentStep = 0;
  final _speech = SpeechToText();
  final _incidentController = TextEditingController();
  bool _listening = false;

  @override
  void dispose() {
    _incidentController.dispose();
    super.dispose();
  }

  Future<void> _toggleListening() async {
    HapticFeedback.selectionClick();
    if (_listening) {
      await _speech.stop();
      setState(() => _listening = false);
      return;
    }

    final available = await _speech.initialize();
    if (!available) {
      return;
    }

    setState(() => _listening = true);
    await _speech.listen(
      onResult: (result) {
        _incidentController.text = result.recognizedWords;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accident / Incident Report')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.accident,
        child: Stepper(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          currentStep: _currentStep,
          onStepContinue: () {
            if (_currentStep < 2) {
              setState(() => _currentStep++);
            }
          },
          onStepCancel: () {
            if (_currentStep > 0) {
              setState(() => _currentStep--);
            }
          },
          steps: [
            Step(
              title: const Text('Location'),
              content: TextField(
                decoration: const InputDecoration(labelText: 'Area where the incident occurred'),
              ),
              isActive: _currentStep >= 0,
            ),
            Step(
              title: const Text('Injured / Witness'),
              content: TextField(
                decoration: const InputDecoration(labelText: 'Person affected or witness'),
              ),
              isActive: _currentStep >= 1,
            ),
            Step(
              title: const Text('Incident Details'),
              content: Column(
                children: [
                  TextField(
                    controller: _incidentController,
                    maxLines: 4,
                    decoration: const InputDecoration(labelText: 'Incident description and root cause findings'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  OutlinedButton.icon(
                    onPressed: _toggleListening,
                    icon: Icon(_listening ? Icons.stop : Icons.mic_none),
                    label: Text(_listening ? 'Stop Voice Input' : 'Voice Report (Speech-to-Text)'),
                  ),
                ],
              ),
              isActive: _currentStep >= 2,
            ),
          ],
        ),
      ),
    );
  }
}
