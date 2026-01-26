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
          title: const Text('Ekipman Detayı'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Bilgiler'),
              Tab(text: 'Bakım Geçmişi'),
              Tab(text: 'Dokümanlar'),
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
        ListTile(title: Text('Seri No'), subtitle: Text('SN-4500-22')),
        ListTile(title: Text('Durum'), subtitle: Text('Aktif')),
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
        ListTile(title: Text('12.01.2026'), subtitle: Text('Periyodik bakım')),
        ListTile(title: Text('10.12.2025'), subtitle: Text('Parça değişimi')),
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
        ListTile(title: Text('Kullanım Kılavuzu'), trailing: Icon(Icons.download_outlined)),
        ListTile(title: Text('Kalibrasyon Raporu'), trailing: Icon(Icons.download_outlined)),
      ],
    );
  }
}
