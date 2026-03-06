import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class ShiftHandoverView extends StatelessWidget {
  const ShiftHandoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shift Handover')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.shiftHandover,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            Text('Ongoing High-Risk Work', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Boiler maintenance ongoing')),
            SizedBox(height: AppSpacing.md),
            Text('LOTO Machines', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Press line locked')),
            SizedBox(height: AppSpacing.md),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(labelText: 'Voice Note / Additional Info'),
            ),
          ],
        ),
      ),
    );
  }
}
