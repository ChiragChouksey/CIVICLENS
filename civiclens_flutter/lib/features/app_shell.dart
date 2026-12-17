import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_theme.dart';

/// Authenticated app shell with bottom navigation on compact layouts and a
/// side rail on wide layouts.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const _destinations = [
    (
      icon: Icons.dashboard_outlined,
      active: Icons.dashboard,
      label: 'Home',
      path: '/app',
    ),
    (
      icon: Icons.explore_outlined,
      active: Icons.explore,
      label: 'Reports',
      path: '/app/reports',
    ),
    (
      icon: Icons.person_outline,
      active: Icons.person,
      label: 'Profile',
      path: '/app/profile',
    ),
  ];

  int _selectedIndex(BuildContext context) {
    final loc = GoRouterState.of(context).matchedLocation;
    if (loc.startsWith('/app/reports')) return 1;
    if (loc.startsWith('/app/profile') || loc.startsWith('/app/settings')) {
      return 2;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selectedIndex(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 900;
        if (wide) {
          return Scaffold(
            body: Row(
              children: [
                _SideRail(selected: selected, isDark: isDark),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            ),
          );
        }
        return Scaffold(
          body: SafeArea(child: child),
          bottomNavigationBar: NavigationBar(
            selectedIndex: selected,
            onDestinationSelected: (i) => context.go(_destinations[i].path),
            destinations: [
              for (final d in _destinations)
                NavigationDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.active),
                  label: d.label,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({required this.selected, required this.isDark});

  final int selected;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: isDark ? CivicColors.darkSurface : CivicColors.lightSurface,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: _RailLogo(),
          ),
          const SizedBox(height: 24),
          for (var i = 0; i < AppShell._destinations.length; i++)
            _RailItem(
              destination: AppShell._destinations[i],
              selected: selected == i,
              onTap: () => context.go(AppShell._destinations[i].path),
            ),
          const Spacer(),
          _RailItem(
            destination: (
              icon: Icons.settings_outlined,
              active: Icons.settings,
              label: 'Settings',
              path: '/app/settings',
            ),
            selected: GoRouterState.of(
              context,
            ).matchedLocation.startsWith('/app/settings'),
            onTap: () => context.go('/app/settings'),
          ),
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final ({IconData icon, IconData active, String label, String path})
  destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? CivicColors.primary
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Material(
        color: selected
            ? CivicColors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(
                  selected ? destination.active : destination.icon,
                  size: 20,
                  color: color,
                ),
                const SizedBox(width: 12),
                Text(
                  destination.label,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected
                        ? Theme.of(context).colorScheme.onSurface
                        : color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RailLogo extends StatelessWidget {
  const _RailLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _MiniMark(),
        const SizedBox(width: 10),
        Text(
          'CivicLens',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _MiniMark extends StatelessWidget {
  const _MiniMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(9),
        gradient: const LinearGradient(
          colors: [Color(0xFF5E7690), Color(0xFF2E3E50)],
        ),
      ),
      child: const Icon(
        Icons.center_focus_strong,
        size: 16,
        color: Colors.white,
      ),
    );
  }
}
