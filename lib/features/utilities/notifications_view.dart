import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bildirimler')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.notifications,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            ListTile(title: Text('Yeni denetim görevi atandı.')),
            ListTile(title: Text('İzin talebi onay bekliyor.')),
          ],
        ),
      ),
    );
  }
}
