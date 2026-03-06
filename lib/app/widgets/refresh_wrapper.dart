import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import '../../core/constants/app_colors.dart';
import 'gradient_background.dart';
import 'shimmer_loading.dart';

class RefreshWrapper extends StatefulWidget {
  const RefreshWrapper({
    super.key,
    required this.child,
    required this.onRefresh,
    required this.accentColor,
    this.enableShimmer = true,
  });

  final Widget child;
  final Future<void> Function() onRefresh;
  final Color accentColor;
  final bool enableShimmer;

  @override
  State<RefreshWrapper> createState() => _RefreshWrapperState();
}

class _RefreshWrapperState extends State<RefreshWrapper> {
  bool _showShimmer = false;

  @override
  void initState() {
    super.initState();
    if (widget.enableShimmer) {
      _showShimmer = true;
      _hideShimmerSoon();
    }
  }

  Future<void> _hideShimmerSoon() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) {
      return;
    }
    setState(() => _showShimmer = false);
  }

  Future<void> _handleRefresh() async {
    if (widget.enableShimmer) {
      setState(() => _showShimmer = true);
    }
    await Future.wait([
      widget.onRefresh(),
      Future<void>.delayed(const Duration(milliseconds: 500)),
    ]);
    if (mounted && widget.enableShimmer) {
      setState(() => _showShimmer = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: GradientLayer()),
        Positioned.fill(child: AccentGradientLayer(color: widget.accentColor)),
        LiquidPullToRefresh(
          color: AppColors.primary,
          backgroundColor: Theme.of(context).colorScheme.surface,
          height: 110,
          animSpeedFactor: 1.8,
          springAnimationDurationInMilliseconds: 320,
          borderWidth: 1.6,
          showChildOpacityTransition: false,
          onRefresh: _handleRefresh,
          child: widget.child,
        ),
        if (_showShimmer)
          Positioned.fill(
            child: AnimatedOpacity(
              opacity: _showShimmer ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              child: const AbsorbPointer(
                child: ShimmerLoading(),
              ),
            ),
          ),
      ],
    );
  }
}
