import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/campus_scene.dart';
import '../../core/widgets/common.dart';

/// Public About page — mission, vision and the reporting journey.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.canPop() ? context.pop() : context.go('/'),
        ),
        title: const Text('About CivicLens'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: Column(
                children: [
                  const CampusCompanion(
                    pose: MascotPose.welcome,
                    size: 120,
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'See the issue. Report the problem. Improve your campus.',
                    style: GoogleFonts.sora(
                      fontSize: wide ? 36 : 26,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.8,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'CivicLens is a campus issue reporting platform built for '
                    'students. It turns everyday observations — a flickering '
                    'light, a blocked path, an overflowing bin — into '
                    'organized, trackable reports that campus communities '
                    'can act on.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.7,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: Column(
                children: [
                  _AboutBlock(
                    icon: Icons.flag_outlined,
                    title: 'Mission',
                    body:
                        'Give every student a simple, honest way to report '
                        'campus problems and see them resolved — building '
                        'campuses that listen.',
                  ),
                  const SizedBox(height: 16),
                  _AboutBlock(
                    icon: Icons.visibility_outlined,
                    title: 'Vision',
                    body:
                        'A campus where issues are spotted early, reported '
                        'easily and fixed transparently — where every '
                        'student feels their voice matters.',
                  ),
                  const SizedBox(height: 16),
                  _AboutBlock(
                    icon: Icons.route_outlined,
                    title: 'The reporting journey',
                    body:
                        'Spot an issue, report it with a category and '
                        'location, then follow it through Open, In Progress '
                        'and Resolved until the campus is better.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Theme.of(context).dividerColor),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: CampusScene(height: 300, hero: true),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Illustrative campus model used across CivicLens.',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 860),
              child: Column(
                children: [
                  const CampusCompanion(
                    pose: MascotPose.help,
                    size: 90,
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Questions or feedback?',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.icon(
                        onPressed: () => context.go('/contact'),
                        icon: const Icon(Icons.mail_outline, size: 18),
                        label: const Text('Contact us'),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => context.go('/app/reports/new'),
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Report an issue'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _AboutBlock extends StatelessWidget {
  const _AboutBlock({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return CivicCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: CivicColors.primary.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: CivicColors.primary, size: 22),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(
                  body,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    height: 1.65,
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
