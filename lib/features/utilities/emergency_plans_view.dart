import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';

class EmergencyPlansView extends StatelessWidget {
  const EmergencyPlansView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acil Durum Planları')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.emergencyPlans,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: const [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text('PDF plan görüntüleyici burada yer alacak.'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
