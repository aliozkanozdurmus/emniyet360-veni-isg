import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/widgets/refresh_wrapper.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_page_gradients.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_theme_tokens.dart';

final _selectedFilterProvider = StateProvider<int>((ref) => 1);
final _cctvToggleProvider = StateProvider<bool>((ref) => true);
final _wifiToggleProvider = StateProvider<bool>((ref) => true);
final _lightsToggleProvider = StateProvider<bool>((ref) => false);
final _lockToggleProvider = StateProvider<bool>((ref) => true);

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: RefreshWrapper(
        onRefresh: () async {},
        accentColor: AppPageGradients.dashboard,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverToBoxAdapter(
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SizedBox(height: AppSpacing.md),
                      _GreetingHeader(),
                      SizedBox(height: AppSpacing.lg),
                      _HomeSummaryCard(),
                    ],
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverToBoxAdapter(child: _FilterChipsRow()),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 0.78,
                ),
                delegate: SliverChildListDelegate(
                  [
                    const _RoomCard(
                      name: 'Living Room',
                      devices: '5 Devices Active',
                      power: '14 kWh',
                      imageUrl:
                          'https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=800&q=80',
                      heroTag: 'room-living',
                    ),
                    const _RoomCard(
                      name: 'Kid\'s Room',
                      devices: '3 Devices Active',
                      power: '9 kWh',
                      imageUrl:
                          'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=800&q=80',
                      heroTag: 'room-kids',
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
            const SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverToBoxAdapter(child: _QuickActionsHeader()),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: AppSpacing.md,
                  mainAxisSpacing: AppSpacing.md,
                  childAspectRatio: 1.42,
                ),
                delegate: SliverChildListDelegate(
                  [
                    _QuickActionCard(
                      icon: Icons.videocam_outlined,
                      title: 'CCTV Cameras',
                      subtitle: '4 Devices On',
                      provider: _cctvToggleProvider,
                    ),
                    _QuickActionCard(
                      icon: Icons.wifi,
                      title: 'Wi-Fi Network',
                      subtitle: '2 Routers On',
                      provider: _wifiToggleProvider,
                    ),
                    _QuickActionCard(
                      icon: Icons.lightbulb_outline,
                      title: 'Smart Lights',
                      subtitle: '7 Lights Active',
                      provider: _lightsToggleProvider,
                    ),
                    _QuickActionCard(
                      icon: Icons.lock_outline,
                      title: 'Door Locks',
                      subtitle: 'All Secured',
                      provider: _lockToggleProvider,
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxxl)),
          ],
        ),
      ),
    );
  }
}

class _GreetingHeader extends StatelessWidget {
  const _GreetingHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _AvatarCircle(
          imageUrl:
              'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=200&q=80',
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hey, Lina',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: context.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Veniai Smart Habitat',
                style: TextStyle(
                  fontSize: 12,
                  color: context.textSecondary,
                ),
              ),
            ],
          ),
        ),
        _GlassIconButton(
          icon: Icons.search,
          onTap: () {
            HapticFeedback.selectionClick();
          },
        ),
        const SizedBox(width: AppSpacing.sm),
        _GlassIconButton(
          icon: Icons.add,
          onTap: () {
            HapticFeedback.selectionClick();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add new device')),
            );
          },
        ),
      ],
    );
  }
}

class _HomeSummaryCard extends StatelessWidget {
  const _HomeSummaryCard();

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      radius: 26,
      padding: const EdgeInsets.all(AppSpacing.lg),
      gradient: _GlassGradient.primary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Lina\'s Home',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: context.textPrimary,
                  ),
                ),
              ),
              const _LocationPill(),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              const _AvatarStack(),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '3 Users',
                style: TextStyle(color: context.textSecondary, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _MetricChip(
                icon: Icons.thermostat,
                label: 'Temp',
                value: '23\u00B0C',
              ),
              _MetricChip(
                icon: Icons.water_drop_outlined,
                label: 'Humidity',
                value: '54%',
              ),
              _MetricChip(
                icon: Icons.air_outlined,
                label: 'Air',
                value: 'AQI 42',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocationPill extends StatelessWidget {
  const _LocationPill();

  @override
  Widget build(BuildContext context) {
    return _GlassPill(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: [
          Icon(Icons.location_on_outlined, size: 14, color: context.textSecondary),
          const SizedBox(width: 4),
          Text(
            'San Francisco, USA',
            style: TextStyle(fontSize: 11, color: context.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 84,
      height: 28,
      child: Stack(
        children: const [
          Positioned(
            left: 0,
            child: _AvatarCircle(
              imageUrl:
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=200&q=80',
              size: 28,
            ),
          ),
          Positioned(
            left: 18,
            child: _AvatarCircle(
              imageUrl:
                  'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=200&q=80',
              size: 28,
            ),
          ),
          Positioned(
            left: 36,
            child: _AvatarCircle(
              imageUrl:
                  'https://images.unsplash.com/photo-1527980965255-d3b416303d12?auto=format&fit=crop&w=200&q=80',
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipsRow extends ConsumerWidget {
  const _FilterChipsRow();

  static const _filters = [
    'Add +',
    'All',
    'Kid\'s Room',
    'Living Room',
    'Kitchen',
    'Studio',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(_selectedFilterProvider);

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) {
          final isPrimary = index == 0;
          final isSelected = index == selected;
          final label = _filters[index];

          return _ScaleTap(
            onTap: () {
              HapticFeedback.selectionClick();
              if (isPrimary) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add room')),
                );
                return;
              }
              ref.read(_selectedFilterProvider.notifier).state = index;
            },
            child: _GlassPill(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              gradient: isPrimary
                  ? _GlassGradient.accent
                  : (isSelected ? _GlassGradient.primary : _GlassGradient.secondary),
              borderColor: isPrimary
                  ? AppColors.primary.withValues(alpha: 0.6)
                  : Colors.white.withValues(alpha: 0.08),
              child: Row(
                children: [
                  if (isPrimary) ...[
                    const Icon(Icons.add, size: 16, color: Colors.black),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isPrimary ? Colors.black : context.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
          separatorBuilder: (_, index) => const SizedBox(width: AppSpacing.sm),
        itemCount: _filters.length,
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.name,
    required this.devices,
    required this.power,
    required this.imageUrl,
    required this.heroTag,
  });

  final String name;
  final String devices;
  final String power;
  final String imageUrl;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    return _ScaleTap(
      onTap: () {
        HapticFeedback.selectionClick();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Open $name details')),
        );
      },
      child: Hero(
        tag: heroTag,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  color: Colors.black.withValues(alpha: 0.2),
                  colorBlendMode: BlendMode.darken,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.6),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: _GlassPill(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  gradient: _GlassGradient.secondary,
                  child: Text(
                    power,
                    style: TextStyle(fontSize: 11, color: context.textPrimary),
                  ),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Spacer(),
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: context.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        devices,
                        style: TextStyle(fontSize: 12, color: context.textSecondary),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: _GlassCircleButton(
                          icon: Icons.arrow_upward,
                          size: 34,
                          onTap: () {
                            HapticFeedback.selectionClick();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionsHeader extends StatelessWidget {
  const _QuickActionsHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Quick Actions',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: context.textPrimary),
        ),
        const Spacer(),
        _ScaleTap(
          onTap: () {
            HapticFeedback.lightImpact();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Add quick action')),
            );
          },
          child: _GlassPill(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            gradient: _GlassGradient.accent,
            borderColor: AppColors.primary.withValues(alpha: 0.6),
            child: const Text(
              'Add +',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}

typedef _BoolProvider = StateProvider<bool>;

class _QuickActionCard extends ConsumerWidget {
  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.provider,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final _BoolProvider provider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = ref.watch(provider);

    return _GlassCard(
      radius: 20,
      padding: const EdgeInsets.all(AppSpacing.md),
      gradient: _GlassGradient.secondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: context.textPrimary, size: 22),
          const Spacer(),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: context.textSecondary),
            ),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: Alignment.bottomRight,
            child: _GlassToggle(
              value: enabled,
              onChanged: (next) {
                HapticFeedback.selectionClick();
                ref.read(provider.notifier).state = next;
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      radius: 999,
      padding: EdgeInsets.zero,
      gradient: _GlassGradient.secondary,
      child: SizedBox(
        width: 72,
        height: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: context.textSecondary),
            const SizedBox(height: 6),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: context.textPrimary),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 10, color: context.textTertiary),
              ),
            ],
          ),
      ),
    );
  }
}

class _GlassToggle extends StatelessWidget {
  const _GlassToggle({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 46,
        height: 26,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          color: value
              ? AppColors.primary.withValues(alpha: 0.7)
              : Colors.white.withValues(alpha: 0.08),
          border: Border.all(
            color: value
                ? AppColors.primary.withValues(alpha: 0.7)
                : Colors.white.withValues(alpha: 0.12),
          ),
          boxShadow: value
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 12,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: value ? Colors.black : Colors.white.withValues(alpha: 0.9),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _ScaleTap(
      onTap: onTap,
      child: _GlassCircle(
        size: 40,
        child: Icon(icon, color: context.textPrimary, size: 20),
      ),
    );
  }
}

class _GlassCircleButton extends StatelessWidget {
  const _GlassCircleButton({required this.icon, required this.size, required this.onTap});

  final IconData icon;
  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _ScaleTap(
      onTap: onTap,
      child: _GlassCircle(
        size: size,
        gradient: _GlassGradient.accent,
        borderColor: AppColors.primary.withValues(alpha: 0.5),
        child: Icon(icon, color: Colors.black, size: 16),
      ),
    );
  }
}

class _GlassCircle extends StatelessWidget {
  const _GlassCircle({
    required this.size,
    required this.child,
    this.gradient,
    this.borderColor,
  });

  final double size;
  final Widget child;
  final List<Color>? gradient;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      radius: size / 2,
      padding: EdgeInsets.zero,
      gradient: gradient ?? _GlassGradient.secondary,
      borderColor: borderColor,
      child: SizedBox(
        width: size,
        height: size,
        child: Center(child: child),
      ),
    );
  }
}

class _GlassPill extends StatelessWidget {
  const _GlassPill({
    required this.child,
    required this.padding,
    this.gradient,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsets padding;
  final List<Color>? gradient;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return _GlassCard(
      radius: 999,
      padding: padding,
      gradient: gradient ?? _GlassGradient.secondary,
      borderColor: borderColor,
      child: child,
    );
  }
}

class _GlassCard extends StatelessWidget {
  const _GlassCard({
    required this.child,
    required this.radius,
    required this.padding,
    required this.gradient,
    this.borderColor,
  });

  final Widget child;
  final double radius;
  final EdgeInsets padding;
  final List<Color> gradient;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: borderColor ?? Colors.white.withValues(alpha: 0.08),
              width: 0.6,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradient,
            ),
          ),
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  const _AvatarCircle({required this.imageUrl, this.size = 36});

  final String imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 1.2),
        image: DecorationImage(
          image: NetworkImage(imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _ScaleTap extends StatefulWidget {
  const _ScaleTap({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  State<_ScaleTap> createState() => _ScaleTapState();
}

class _ScaleTapState extends State<_ScaleTap> {
  bool _pressed = false;

  void _setPressed(bool pressed) {
    if (_pressed == pressed) {
      return;
    }
    setState(() => _pressed = pressed);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapCancel: () => _setPressed(false),
      onTapUp: (_) => _setPressed(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class _GlassGradient {
  static final List<Color> primary = [
    const Color(0xFF0F2016).withValues(alpha: 0.78),
    const Color(0xFF0B1510).withValues(alpha: 0.62),
  ];

  static final List<Color> secondary = [
    const Color(0xFF0C1A13).withValues(alpha: 0.66),
    const Color(0xFF09120D).withValues(alpha: 0.48),
  ];

  static final List<Color> accent = [
    AppColors.primary.withValues(alpha: 0.92),
    AppColors.secondary.withValues(alpha: 0.7),
  ];
}
