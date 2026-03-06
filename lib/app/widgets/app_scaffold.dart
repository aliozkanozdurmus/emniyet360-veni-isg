import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import 'app_bottom_nav.dart';
import 'app_fab_sheet.dart';
import 'app_top_bar.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    required this.currentIndex,
    required this.onTabSelected,
    required this.locations,
    required this.selectedLocation,
    required this.onLocationChanged,
    this.showTopBar = true,
  });

  final Widget body;
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final List<String> locations;
  final String selectedLocation;
  final ValueChanged<String> onLocationChanged;
  final bool showTopBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAppFabSheet(context),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: currentIndex,
        onTap: onTabSelected,
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            if (showTopBar)
              AppTopBar(
                locations: locations,
                selectedLocation: selectedLocation,
                onLocationChanged: onLocationChanged,
              ),
            if (showTopBar) const SizedBox(height: AppSpacing.xs),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
