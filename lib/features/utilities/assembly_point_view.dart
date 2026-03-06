import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class AssemblyPointView extends StatelessWidget {
  const AssemblyPointView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assembly Roll Call')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.assemblyPoint,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            Text('On Site', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Emma Stone')),
            ListTile(title: Text('Liam Carter')),
            SizedBox(height: AppSpacing.lg),
            Text('Missing', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Olivia Brooks')),
            ListTile(title: Text('Noah Reed')),
          ],
        ),
      ),
    );
  }
}
