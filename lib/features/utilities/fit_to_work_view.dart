import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class FitToWorkView extends StatefulWidget {
  const FitToWorkView({super.key});

  @override
  State<FitToWorkView> createState() => _FitToWorkViewState();
}

class _FitToWorkViewState extends State<FitToWorkView> {
  final _random = Random();
  Timer? _timer;
  int _secondsLeft = 30;
  int _score = 0;
  Offset _targetPosition = const Offset(100, 100);

  void _startTest() {
    _timer?.cancel();
    setState(() {
      _secondsLeft = 30;
      _score = 0;
      _moveTarget();
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft == 0) {
        timer.cancel();
        return;
      }
      setState(() => _secondsLeft--);
    });
  }

  void _moveTarget() {
    final dx = 40 + _random.nextDouble() * 220;
    final dy = 40 + _random.nextDouble() * 300;
    _targetPosition = Offset(dx, dy);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fitness for Work Test')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.fitToWork,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              Row(
                children: [
                  Text('Time Left: $_secondsLeft s',
                      style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                  const Spacer(),
                  Text('Reaction Score: $_score',
                      style: TextStyle(fontWeight: FontWeight.w600, color: context.textPrimary)),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: context.surfaceVariant,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: context.outline),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: _targetPosition.dx,
                        top: _targetPosition.dy,
                        child: GestureDetector(
                          onTap: () {
                            if (_secondsLeft == 0) {
                              return;
                            }
                            setState(() {
                              _score++;
                              _moveTarget();
                            });
                          },
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton(onPressed: _startTest, child: const Text('Start Test')),
            ],
          ),
        ),
      ),
    );
  }
}
