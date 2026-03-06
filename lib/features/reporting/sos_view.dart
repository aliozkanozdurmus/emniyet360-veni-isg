import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';

class SosView extends StatelessWidget {
  const SosView({super.key});

  @override
  Widget build(BuildContext context) {
    final error = Theme.of(context).colorScheme.error;
    return Scaffold(
      appBar: AppBar(title: const Text('Emergency SOS')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.sos,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: GestureDetector(
                  onLongPress: () {
                    HapticFeedback.heavyImpact();
                  },
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: error.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                      border: Border.all(color: error, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        'SOS',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: error),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

