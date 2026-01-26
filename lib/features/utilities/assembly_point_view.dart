import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class AssemblyPointView extends StatelessWidget {
  const AssemblyPointView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toplanma Yoklaması')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.assemblyPoint,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: const [
            Text('Alanda Olanlar', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Ayşe Demir')),
            ListTile(title: Text('Mehmet Kaya')),
            SizedBox(height: AppSpacing.lg),
            Text('Eksikler', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: AppSpacing.sm),
            ListTile(title: Text('Ali Yılmaz')),
            ListTile(title: Text('Zeynep Arslan')),
          ],
        ),
      ),
    );
  }
}
