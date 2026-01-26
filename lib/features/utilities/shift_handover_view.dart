import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class ShiftHandoverView extends StatelessWidget {
  const ShiftHandoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vardiya Teslim')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.shiftHandover,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            const Text('Devam Eden Riskli İşler', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: AppSpacing.sm),
            const ListTile(title: Text('Kazan bakımı sürüyor')),
            const SizedBox(height: AppSpacing.md),
            const Text('LOTO Makineler', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: AppSpacing.sm),
            const ListTile(title: Text('Pres hattı kilitli')),
            const SizedBox(height: AppSpacing.md),
            const TextField(
              maxLines: 3,
              decoration: InputDecoration(labelText: 'Sesli Not / Ek Bilgi'),
            ),
          ],
        ),
      ),
    );
  }
}
