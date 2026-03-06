import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class AssetDetailView extends StatelessWidget {
  const AssetDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Equipment Details'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Info'),
              Tab(text: 'Maintenance History'),
              Tab(text: 'Documents'),
            ],
          ),
        ),
        body: RefreshWrapper(
          onRefresh: () async {},
          accentColor: AppPageGradients.assetDetail,
          child: const TabBarView(
            children: [
              _InfoTab(),
              _MaintenanceTab(),
              _DocumentsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTab extends StatelessWidget {
  const _InfoTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.all(AppSpacing.md),
      children: const [
        ListTile(title: Text('Model'), subtitle: Text('EX-4500')),
        ListTile(title: Text('Serial No'), subtitle: Text('SN-4500-22')),
        ListTile(title: Text('Status'), subtitle: Text('Active')),
      ],
    );
  }
}

class _MaintenanceTab extends StatelessWidget {
  const _MaintenanceTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.all(AppSpacing.md),
      children: const [
        ListTile(title: Text('12.01.2026'), subtitle: Text('Periodic maintenance')),
        ListTile(title: Text('10.12.2025'), subtitle: Text('Part replacement')),
      ],
    );
  }
}

class _DocumentsTab extends StatelessWidget {
  const _DocumentsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      padding: const EdgeInsets.all(AppSpacing.md),
      children: const [
        ListTile(title: Text('User Manual'), trailing: Icon(Icons.download_outlined)),
        ListTile(title: Text('Calibration Report'), trailing: Icon(Icons.download_outlined)),
      ],
    );
  }
}
