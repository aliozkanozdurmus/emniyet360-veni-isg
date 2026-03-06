import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';

class PermitView extends StatefulWidget {
  const PermitView({super.key});

  @override
  State<PermitView> createState() => _PermitViewState();
}

class _PermitViewState extends State<PermitView> {
  DateTime? _date;
  TimeOfDay? _time;
  LatLng _location = const LatLng(41.015, 28.979);

  Future<void> _pickDate() async {
    HapticFeedback.selectionClick();
    final selected = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (selected != null) {
      setState(() => _date = selected);
    }
  }

  Future<void> _pickTime() async {
    HapticFeedback.selectionClick();
    final selected = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (selected != null) {
      setState(() => _time = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Work Permit')),
      body: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.permit,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Row(
              children: [
                Expanded(
                  child: _BentoTile(
                    title: 'Duration',
                    subtitle: 'Planned',
                    value: _date == null ? 'Select' : _date!.day.toString(),
                    unit: 'days',
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                const Expanded(
                  child: _BentoTile(
                    title: 'Risk',
                    subtitle: 'Pre-score',
                    value: 'Medium',
                    unit: '',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 220,
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: _location,
                  initialZoom: 14,
                  onTap: (tapPosition, latLng) => setState(() => _location = latLng),
                ),
                children: [
                  TileLayer(
                    urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'emniyet360_veni_isg',
                  ),
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _location,
                        width: 40,
                        height: 40,
                        child: const Icon(Icons.location_on, color: AppColors.primary, size: 36),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.date_range),
                    label: Text(_date == null ? 'Select Date' : _date!.toIso8601String().split('T').first),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.schedule),
                    label: Text(_time == null ? 'Select Time' : _time!.format(context)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const TextField(decoration: InputDecoration(labelText: 'Work Description')),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(onPressed: () {}, child: const Text('Create Permit')),
          ],
        ),
      ),
    );
  }
}

class _BentoTile extends StatelessWidget {
  const _BentoTile({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.unit,
  });

  final String title;
  final String subtitle;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          Text(subtitle, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7))),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(unit, style: TextStyle(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6))),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
