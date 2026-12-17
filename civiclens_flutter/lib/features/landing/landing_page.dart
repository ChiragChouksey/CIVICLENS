import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart'
    show ReportCategory;
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/constants/app_info.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/campus_scene.dart';
import '../../core/widgets/common.dart';
import '../../core/providers/app_providers.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Navbar()),
          SliverToBoxAdapter(child: _Hero()),
          SliverToBoxAdapter(child: _Intro()),
          SliverToBoxAdapter(child: _Features()),
          SliverToBoxAdapter(child: _HowItWorks()),
          SliverToBoxAdapter(child: _CampusSection()),
          SliverToBoxAdapter(child: _DashboardPreview()),
          SliverToBoxAdapter(child: _AssistantSection()),
          SliverToBoxAdapter(child: _TrustSection()),
          SliverToBoxAdapter(child: _FaqSection()),
          SliverToBoxAdapter(child: _FinalCta()),
          SliverToBoxAdapter(child: _Footer()),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Navbar
// ---------------------------------------------------------------------------

class _Navbar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).scaffoldBackgroundColor.withValues(alpha: 0.85),
          border: Border(
            bottom: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.6),
            ),
          ),
        ),
        child: Row(
          children: [
            CivicLensLogo(onTap: () => context.go('/')),
            const Spacer(),
            if (wide)
              for (final item in const [
                ('Features', '/#features'),
                ('How It Works', '/#how'),
                ('Explore', '/app/reports'),
                ('About', '/about'),
                ('Contact', '/contact'),
              ])
                _NavLink(label: item.$1, route: item.$2),
            if (wide) const SizedBox(width: 12),
            _ThemeToggle(),
            const SizedBox(width: 8),
            if (client.auth.isAuthenticated)
              FilledButton.tonal(
                onPressed: () => context.go('/app'),
                child: const Text('Dashboard'),
              )
            else ...[
              TextButton(
                onPressed: () => context.go('/sign-in'),
                child: const Text('Sign In'),
              ),
              const SizedBox(width: 4),
              FilledButton(
                onPressed: () => context.go('/sign-in'),
                child: const Text('Get Started'),
              ),
            ],
            if (!wide) ...[
              const SizedBox(width: 4),
              _MobileMenu(),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.route});

  final String label;
  final String route;

  @override
  Widget build(BuildContext context) {
    final isAnchor = route.contains('#');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () {
          if (isAnchor) {
            // Navigate home then scroll is approximated by going to '/'.
            context.go('/');
          } else {
            context.go(route);
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeToggle extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: 'Toggle theme',
      onPressed: () {
        ref
            .read(themeModeProvider.notifier)
            .setMode(
              isDark ? ThemeMode.light : ThemeMode.dark,
            );
      },
      icon: Icon(
        mode == ThemeMode.system
            ? (isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined)
            : (isDark ? Icons.dark_mode : Icons.light_mode),
        size: 20,
      ),
    );
  }
}

class _MobileMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.menu),
      onSelected: (value) => context.go(value),
      itemBuilder: (_) => const [
        PopupMenuItem(value: '/', child: Text('Home')),
        PopupMenuItem(value: '/about', child: Text('About')),
        PopupMenuItem(value: '/contact', child: Text('Contact')),
        PopupMenuItem(value: '/app/reports', child: Text('Explore Reports')),
        PopupMenuItem(value: '/sign-in', child: Text('Sign In')),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Hero
// ---------------------------------------------------------------------------

class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 1000;
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: CivicColors.campusGreen.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: CivicColors.campusGreen.withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.school_outlined,
                size: 15,
                color: CivicColors.campusGreen,
              ),
              const SizedBox(width: 7),
              Text(
                'Built for college campuses',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: CivicColors.campusGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          CivicConfig.heroHeadline,
          style: GoogleFonts.sora(
            fontSize: wide ? 52 : 34,
            height: 1.08,
            fontWeight: FontWeight.w700,
            letterSpacing: -1.5,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            CivicConfig.heroDescription,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.6,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => context.go('/sign-in'),
              icon: const Icon(Icons.bolt_outlined, size: 18),
              label: const Text('Get Started'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 16,
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => context.go('/app/reports'),
              icon: const Icon(Icons.explore_outlined, size: 18),
              label: const Text('Explore CivicLens'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        const _HeroTrustRow(),
      ],
    );

    final scene = Column(
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: CampusScene(height: wide ? 420 : 300, hero: true),
            ),
            const Positioned(
              top: 16,
              right: 16,
              child: CampusCompanion(pose: MascotPose.welcome, size: 84),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          'Illustrative campus model — tap markers in Explore to see details.',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 64 : 20,
        vertical: wide ? 72 : 44,
      ),
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: text),
                const SizedBox(width: 48),
                Expanded(flex: 6, child: scene),
              ],
            )
          : Column(children: [scene, const SizedBox(height: 36), text]),
    );
  }
}

class _HeroTrustRow extends StatelessWidget {
  const _HeroTrustRow();

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.bolt_outlined, 'Real-time tracking'),
      (Icons.groups_outlined, 'Student powered'),
      (Icons.verified_outlined, 'Transparent statuses'),
    ];
    return Wrap(
      spacing: 22,
      runSpacing: 10,
      children: [
        for (final (icon, label) in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: CivicColors.campusGreen),
              const SizedBox(width: 7),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Intro
// ---------------------------------------------------------------------------

class _Intro extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Section(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          final content = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionTag('Your Campus. Your Voice. Your Impact.'),
              const SizedBox(height: 14),
              Text(
                'Campus problems are easy to see and hard to fix. CivicLens '
                'gives every student a simple way to report what is broken, '
                'track what happens next, and watch improvements land across '
                'the campus.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.7,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  _IntroPoint(
                    icon: Icons.visibility_outlined,
                    title: 'Spot issues',
                    body: 'Notice a broken light, a leak, or a blocked path?',
                  ),
                  _IntroPoint(
                    icon: Icons.send_outlined,
                    title: 'Report in seconds',
                    body: 'Title, description, category and location — done.',
                  ),
                  _IntroPoint(
                    icon: Icons.timeline_outlined,
                    title: 'Track progress',
                    body: 'Follow every report from Open to Resolved.',
                  ),
                ],
              ),
            ],
          );
          if (!wide) return content;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 5, child: content),
              const SizedBox(width: 56),
              Expanded(
                flex: 4,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Theme.of(context).dividerColor),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: CampusScene(height: 300),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _IntroPoint extends StatelessWidget {
  const _IntroPoint({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: CivicColors.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: CivicColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Features
// ---------------------------------------------------------------------------

class _Features extends StatelessWidget {
  static const _features = [
    (
      Icons.bolt_outlined,
      'Smart Issue Reporting',
      'Report problems in seconds with a guided form — title, description, '
          'category and campus location.',
      ReportCategory.infrastructure,
    ),
    (
      Icons.travel_explore_outlined,
      'Campus Issue Discovery',
      'Browse reports across the whole campus and see what your peers are '
          'already spotting.',
      ReportCategory.other,
    ),
    (
      Icons.timeline_outlined,
      'Transparent Status Tracking',
      'Every report moves through clear Open, In Progress and Resolved '
          'stages you can follow.',
      ReportCategory.facilities,
    ),
    (
      Icons.grid_view_outlined,
      'Organized Categories',
      'Infrastructure, cleanliness, facilities, safety, utilities — every '
          'issue lands in the right place.',
      ReportCategory.cleanliness,
    ),
    (
      Icons.groups_outlined,
      'Community Participation',
      'One report can fix a problem for hundreds of students. Your voice '
          'counts.',
      ReportCategory.safety,
    ),
    (
      Icons.rocket_launch_outlined,
      'Campus Improvement',
      'Turn scattered complaints into organized, trackable action that makes '
          'campus better.',
      ReportCategory.utilities,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _Section(
      id: 'features',
      child: Column(
        children: [
          const _SectionTag('Features'),
          const SizedBox(height: 14),
          Text(
            'Everything a campus needs to hear its students',
            style: GoogleFonts.sora(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 1000
                  ? 3
                  : constraints.maxWidth >= 600
                  ? 2
                  : 1;
              return GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 18,
                crossAxisSpacing: 18,
                childAspectRatio: 1.35,
                children: [
                  for (final f in _features)
                    RevealOnScroll(child: _FeatureCard(feature: f)),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature});

  final (IconData, String, String, ReportCategory) feature;

  @override
  Widget build(BuildContext context) {
    final (icon, title, body, category) = feature;
    return CivicCard(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: CivicColors.primary.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: CivicColors.primary, size: 21),
              ),
              const Spacer(),
              CategoryChip(category: category, compact: true),
            ],
          ),
          const SizedBox(height: 16),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Expanded(
            child: Text(
              body,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// How it works
// ---------------------------------------------------------------------------

class _HowItWorks extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final steps = [
      (
        '1',
        'Discover a campus problem',
        'Spot a broken streetlight, a water leak or a blocked pathway during '
            'your normal day on campus.',
        Icons.visibility_outlined,
      ),
      (
        '2',
        'Report it through CivicLens',
        'Open the app, describe the issue, pick a category and add the '
            'location. It takes under a minute.',
        Icons.edit_note_outlined,
      ),
      (
        '3',
        'Follow the progress',
        'Watch the status move from Open to In Progress to Resolved — and '
            'see your campus improve.',
        Icons.trending_up_outlined,
      ),
    ];
    return _Section(
      id: 'how',
      child: Column(
        children: [
          const _SectionTag('How It Works'),
          const SizedBox(height: 14),
          Text(
            'From spotting to solved in three steps',
            style: GoogleFonts.sora(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 48),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 900;
              final cards = [
                for (final s in steps)
                  Expanded(
                    child: _StepCard(
                      number: s.$1,
                      title: s.$2,
                      body: s.$3,
                      icon: s.$4,
                    ),
                  ),
              ];
              if (!wide) {
                return Column(
                  children: [
                    for (var i = 0; i < cards.length; i++) ...[
                      cards[i],
                      if (i < cards.length - 1) const SizedBox(height: 16),
                    ],
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cards[0],
                  const _StepConnector(),
                  cards[1],
                  const _StepConnector(),
                  cards[2],
                ],
              );
            },
          ),
          const SizedBox(height: 48),
          // Animated reporting journey visual.
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: CampusScene(height: 280),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.number,
    required this.title,
    required this.body,
    required this.icon,
  });

  final String number;
  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return CivicCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CivicColors.primary,
                ),
                alignment: Alignment.center,
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Icon(icon, color: CivicColors.primaryLight),
            ],
          ),
          const SizedBox(height: 18),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Text(
            body,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepConnector extends StatelessWidget {
  const _StepConnector();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Icon(
        Icons.arrow_forward,
        color: Theme.of(context).dividerColor,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Campus visualization
// ---------------------------------------------------------------------------

class _CampusSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _Section(
      child: Column(
        children: [
          const _SectionTag('Campus Visualization'),
          const SizedBox(height: 14),
          Text(
            'See issues across a miniature campus',
            style: GoogleFonts.sora(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              'This is an illustrative 3D model of a campus — not a real map. '
              'Markers show the kinds of issues students can report.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 36),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            clipBehavior: Clip.antiAlias,
            child: CampusScene(
              height: 340,
              showLabels: true,
              onMarkerTap: (marker) => _showMarkerSheet(context, marker),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _LegendDot(color: CivicColors.statusOpen, label: 'Open'),
              _LegendDot(
                color: CivicColors.statusInProgress,
                label: 'In Progress',
              ),
              _LegendDot(color: CivicColors.statusResolved, label: 'Resolved'),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => context.go('/app/reports'),
            icon: const Icon(Icons.explore_outlined),
            label: const Text('Explore real reports'),
          ),
        ],
      ),
    );
  }

  void _showMarkerSheet(BuildContext context, CampusIssueMarker marker) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryChip(category: marker.category),
                  const SizedBox(width: 10),
                  StatusChip(status: marker.status, compact: true),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                marker.label ?? 'Campus issue',
                style: Theme.of(sheetContext).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'This is a sample marker on an illustrative campus model. '
                'Real reports submitted by students appear in the Reports '
                'explorer.',
                style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(sheetContext).colorScheme.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    context.go('/app/reports');
                  },
                  child: const Text('View real reports'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.labelMedium),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Dashboard preview
// ---------------------------------------------------------------------------

class _DashboardPreview extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _Section(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          final preview = Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Theme.of(context).dividerColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 40,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: _DashboardMock(),
          );
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionTag('Dashboard'),
              const SizedBox(height: 14),
              Text(
                'Your campus at a glance',
                style: GoogleFonts.sora(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'The dashboard shows live counts from the backend — total '
                'reports, open issues, work in progress and resolved cases — '
                'plus your recent reports and the Campus Companion.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.7,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => context.go('/sign-in'),
                icon: const Icon(Icons.dashboard_outlined, size: 18),
                label: const Text('Open the dashboard'),
              ),
            ],
          );
          if (!wide) {
            return Column(
              children: [copy, const SizedBox(height: 32), preview],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 5, child: copy),
              const SizedBox(width: 48),
              Expanded(flex: 6, child: preview),
            ],
          );
        },
      ),
    );
  }
}

/// A static visual preview built from the app's real design components.
/// Numbers shown are placeholders for layout only — live data comes from
/// the backend inside the app.
class _DashboardMock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Widget stat(String label, String value, IconData icon, Color color) {
      return Expanded(
        child: Container(
          margin: const EdgeInsets.all(6),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isDark ? CivicColors.darkCard : CivicColors.lightSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark ? CivicColors.darkBorder : CivicColors.lightBorder,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(height: 8),
              Text(
                value,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CampusCompanion(
                pose: MascotPose.idle,
                size: 44,
                animate: false,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Good morning! Here is your campus overview.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              stat('Total', '—', Icons.article_outlined, CivicColors.primary),
              stat(
                'Open',
                '—',
                Icons.fiber_new_outlined,
                CivicColors.statusOpen,
              ),
              stat(
                'In Progress',
                '—',
                Icons.autorenew,
                CivicColors.statusInProgress,
              ),
              stat(
                'Resolved',
                '—',
                Icons.check_circle_outline,
                CivicColors.statusResolved,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark
                    ? CivicColors.darkBorder
                    : CivicColors.lightBorder,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: CampusScene(height: 120, hero: false),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Assistant section
// ---------------------------------------------------------------------------

class _AssistantSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final capabilities = [
      ('How do I report an issue?', 'Step-by-step reporting guidance.'),
      ('Which category fits?', 'Helps you pick the right category.'),
      ('What do statuses mean?', 'Explains Open, In Progress, Resolved.'),
      ('How do I navigate?', 'Points you to the right screen.'),
    ];
    return _Section(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 900;
          final mascot = Column(
            children: [
              const CampusCompanion(pose: MascotPose.help, size: 150),
              const SizedBox(height: 10),
              Text(
                'Campus Companion',
                style: GoogleFonts.sora(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              Text(
                'Your campus assistant',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          );
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _SectionTag('Assistant'),
              const SizedBox(height: 14),
              Text(
                'Meet your Campus Companion',
                style: GoogleFonts.sora(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'The Campus Companion guides you through reporting, helps '
                'choose categories and explains how tracking works. When an '
                'AI provider is configured it can answer naturally; otherwise '
                'it provides built-in guidance.',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.7,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              for (final (q, _) in capabilities)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 16,
                        color: CivicColors.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          q,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          );
          if (!wide) {
            return Column(children: [mascot, const SizedBox(height: 24), copy]);
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(flex: 4, child: mascot),
              const SizedBox(width: 48),
              Expanded(flex: 6, child: copy),
            ],
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Trust
// ---------------------------------------------------------------------------

class _TrustSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final points = [
      (
        Icons.fact_check_outlined,
        'Real data only',
        'Reports and statistics come straight from the backend database. '
            'No invented numbers, ever.',
      ),
      (
        Icons.lock_outline,
        'Your reports stay yours',
        'Report creation requires sign-in and each report is linked to your '
            'account on the server.',
      ),
      (
        Icons.visibility_outlined,
        'Transparent process',
        'Statuses are explicit and every report detail is inspectable — '
            'you always know where things stand.',
      ),
    ];
    return _Section(
      child: Column(
        children: [
          const _SectionTag('Trust & Transparency'),
          const SizedBox(height: 14),
          Text(
            'Built to be accountable',
            style: GoogleFonts.sora(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth >= 900;
              final cards = [
                for (final p in points) Expanded(child: _TrustCard(point: p)),
              ];
              if (!wide) {
                return Column(
                  children: [
                    for (var i = 0; i < cards.length; i++) ...[
                      cards[i],
                      if (i < cards.length - 1) const SizedBox(height: 14),
                    ],
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cards[0],
                  const SizedBox(width: 16),
                  cards[1],
                  const SizedBox(width: 16),
                  cards[2],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TrustCard extends StatelessWidget {
  const _TrustCard({required this.point});

  final (IconData, String, String) point;

  @override
  Widget build(BuildContext context) {
    final (icon, title, body) = point;
    return CivicCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 26, color: CivicColors.campusGreen),
          const SizedBox(height: 14),
          Text(title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            body,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// FAQ
// ---------------------------------------------------------------------------

class _FaqSection extends StatelessWidget {
  static const _faqs = [
    (
      'What is CivicLens?',
      'CivicLens is a campus issue reporting platform. Students discover '
          'problems on campus, report them through the app, and track them '
          'until they are resolved.',
    ),
    (
      'Do I need an account to report an issue?',
      'Yes — creating a report requires signing in so the report can be '
          'linked to your account. Browsing reports is possible without '
          'signing in.',
    ),
    (
      'What categories can I report?',
      'Infrastructure, cleanliness, facilities, safety, utilities and '
          'other. Pick the one that best matches the problem.',
    ),
    (
      'How do I know my report is being handled?',
      'Every report has a status: Open, In Progress or Resolved. You can '
          'follow the status on the report details screen.',
    ),
    (
      'Is the 3D campus a real map?',
      'No — it is an illustrative miniature model used to visualize the '
          'product. Real reports are listed in the Reports explorer.',
    ),
    (
      'Does the Campus Companion use AI?',
      'When an AI provider is configured on the server it answers '
          'naturally. Otherwise it provides built-in guidance about '
          'reporting and tracking.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _Section(
      child: Column(
        children: [
          const _SectionTag('FAQ'),
          const SizedBox(height: 14),
          Text(
            'Questions, answered',
            style: GoogleFonts.sora(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 36),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: CivicCard(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                children: [
                  for (final faq in _faqs)
                    Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 20),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          20,
                          0,
                          20,
                          18,
                        ),
                        title: Text(
                          faq.$1,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              faq.$2,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                                    height: 1.6,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Final CTA + Footer
// ---------------------------------------------------------------------------

class _FinalCta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E3E50), Color(0xFF46586E)],
        ),
      ),
      child: Column(
        children: [
          const CampusCompanion(pose: MascotPose.success, size: 90),
          const SizedBox(height: 20),
          Text(
            'Your Campus Deserves Better.',
            style: GoogleFonts.sora(
              fontSize: 34,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.8,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Text(
              'One report can fix a problem for hundreds of students. '
              'Start making your campus better today.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () => context.go('/sign-in'),
            icon: const Icon(Icons.bolt_outlined, size: 18),
            label: const Text('Get Started'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF2E3E50),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 16),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Widget link(String label, String route) {
      return InkWell(
        onTap: () => context.go(route),
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 800;
          final brand = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CivicLensLogo(),
              const SizedBox(height: 14),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: Text(
                  CivicConfig.tagline,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
              ),
            ],
          );
          final cols = [
            (
              'Product',
              [
                ('Features', '/'),
                ('How It Works', '/'),
                ('Explore', '/app/reports'),
                ('Dashboard', '/app'),
              ],
            ),
            (
              'Company',
              [
                ('About', '/about'),
                ('Contact', '/contact'),
              ],
            ),
            (
              'Legal',
              [
                ('Privacy', '/about'),
                ('Terms', '/about'),
              ],
            ),
          ];
          if (!wide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                brand,
                const SizedBox(height: 28),
                for (final col in cols) ...[
                  Text(
                    col.$1,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final l in col.$2) link(l.$1, l.$2),
                  const SizedBox(height: 18),
                ],
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: brand),
              for (final col in cols)
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        col.$1,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (final l in col.$2) link(l.$1, l.$2),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared section scaffold
// ---------------------------------------------------------------------------

class _Section extends StatelessWidget {
  const _Section({required this.child, this.id});

  final Widget child;
  final String? id;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: id != null ? Key('section-$id') : null,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: child,
        ),
      ),
    );
  }
}

class _SectionTag extends StatelessWidget {
  const _SectionTag(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: CivicColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: CivicColors.primary,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
