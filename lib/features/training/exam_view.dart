import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class ExamView extends StatefulWidget {
  const ExamView({super.key});

  @override
  State<ExamView> createState() => _ExamViewState();
}

class _ExamViewState extends State<ExamView> {
  final _controller = PageController();
  late Timer _timer;
  int _secondsLeft = 20 * 60;
  final List<int?> _answers = List<int?>.filled(5, null);

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
        _submit();
        return;
      }
      setState(() => _secondsLeft--);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (!mounted) return;
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Exam Completed'),
        content: const Text('Time is up or the exam has been submitted.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (_secondsLeft % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Center(child: Text('$minutes:$seconds')),
          ),
        ],
      ),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.exam,
        child: PageView.builder(
          controller: _controller,
          itemCount: 5,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Question ${index + 1}', style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: AppSpacing.sm),
                  const Text('In which situations is a safety harness required?'),
                  const SizedBox(height: AppSpacing.md),
                  RadioGroup<int>(
                    groupValue: _answers[index],
                    onChanged: (value) => setState(() => _answers[index] = value),
                    child: Column(
                      children: List.generate(4, (option) {
                        return RadioListTile<int>(
                          value: option,
                          title: Text('Option ${option + 1}'),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
