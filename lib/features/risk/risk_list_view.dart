import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

class RiskListView extends StatefulWidget {
  const RiskListView({super.key});

  @override
  State<RiskListView> createState() => _RiskListViewState();
}

class _RiskListViewState extends State<RiskListView> {
  final _controller = ScrollController();
  final List<String> _items = [];
  bool _isLoading = false;
  int _page = 0;

  @override
  void initState() {
    super.initState();
    _loadMore();
    _controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_controller.position.pixels >= _controller.position.maxScrollExtent - 200) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading) {
      return;
    }
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final start = _page * 20;
    final newItems = List.generate(20, (index) => 'Risk Record #${start + index + 1}');
    setState(() {
      _items.addAll(newItems);
      _page++;
      _isLoading = false;
    });
  }

  Future<void> _refresh() async {
    setState(() {
      _items.clear();
      _page = 0;
    });
    await _loadMore();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Risk List'),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: _RiskSearchDelegate(_items));
            },
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: RefreshWrapper(
        onRefresh: _refresh,
        accentColor: AppPageGradients.riskList,
        child: CustomScrollView(
          controller: _controller,
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: _RiskSummaryCard(),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  if (index == _items.length) {
                    return const Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  return ListTile(
                    title: Text(_items[index]),
                    subtitle: Text('Medium risk level', style: TextStyle(color: context.textSecondary)),
                    trailing: Icon(Icons.chevron_right, color: context.textSecondary),
                  );
                },
                childCount: _items.length + (_isLoading ? 1 : 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RiskSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sections = [
      PieChartSectionData(
        value: 12,
        radius: 36,
        color: scheme.error,
        showTitle: false,
      ),
      PieChartSectionData(
        value: 34,
        radius: 36,
        color: scheme.tertiary,
        showTitle: false,
      ),
      PieChartSectionData(
        value: 54,
        radius: 36,
        color: scheme.primary,
        showTitle: false,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.surfaceVariant,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Risk Distribution', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: PieChart(
                  PieChartData(
                    sections: sections,
                    centerSpaceRadius: 32,
                    sectionsSpace: 2,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LegendItem(label: 'High (12)', color: scheme.error),
                    const SizedBox(height: AppSpacing.xs),
                    _LegendItem(label: 'Medium (34)', color: scheme.tertiary),
                    const SizedBox(height: AppSpacing.xs),
                    _LegendItem(label: 'Low (54)', color: scheme.primary),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(label, style: TextStyle(color: context.textSecondary, fontSize: 12)),
      ],
    );
  }
}

class _RiskSearchDelegate extends SearchDelegate<String> {
  _RiskSearchDelegate(this.items);

  final List<String> items;

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () => query = '',
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, ''),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = items.where((item) => item.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) => ListTile(title: Text(results[index])),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = items.where((item) => item.toLowerCase().contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) => ListTile(title: Text(suggestions[index])),
    );
  }
}
