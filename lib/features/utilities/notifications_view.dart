import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.notifications,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            ListTile(title: Text('New inspection task assigned.')),
            ListTile(title: Text('Permit request awaiting approval.')),
          ],
        ),
      ),
    );
  }
}
