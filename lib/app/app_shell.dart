import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_spacing.dart';
import 'widgets/app_scaffold.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    required this.showTopBar,
  });

  final StatefulNavigationShell navigationShell;
  final bool showTopBar;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final List<String> _locations = const [
    'A Blok Santiyesi',
    'B Blok Santiyesi',
    'Merkez Ofis',
  ];

  late String _selectedLocation = _locations.first;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      showTopBar: widget.showTopBar,
      body: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: widget.navigationShell,
      ),
      currentIndex: widget.navigationShell.currentIndex,
      onTabSelected: (index) {
        widget.navigationShell.goBranch(
          index,
          initialLocation: index == widget.navigationShell.currentIndex,
        );
      },
      locations: _locations,
      selectedLocation: _selectedLocation,
      onLocationChanged: (value) {
        setState(() => _selectedLocation = value);
      },
    );
  }
}
