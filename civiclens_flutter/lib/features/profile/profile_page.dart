import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../../client.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/common.dart';
import '../../core/providers/app_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myReports = ref.watch(myReportsProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 30,
              child: Icon(Icons.person, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Campus Reporter',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Signed in with your campus email',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _MenuTile(
          icon: Icons.article_outlined,
          title: 'My Reports',
          subtitle: 'Reports you have submitted',
          onTap: () => context.go('/app/reports'),
        ),
        _MenuTile(
          icon: Icons.settings_outlined,
          title: 'Settings',
          subtitle: 'Theme, account and preferences',
          onTap: () => context.go('/app/settings'),
        ),
        _MenuTile(
          icon: Icons.info_outline,
          title: 'About CivicLens',
          onTap: () => context.go('/about'),
        ),
        _MenuTile(
          icon: Icons.mail_outline,
          title: 'Contact Us',
          onTap: () => context.go('/contact'),
        ),
        const SizedBox(height: 16),
        Text(
          'My reports',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        myReports.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => CivicErrorView(
            message: 'Could not load your reports.',
            onRetry: () => ref.invalidate(myReportsProvider),
          ),
          data: (list) {
            if (list.isEmpty) {
              return const CivicEmptyState(
                title: 'No reports yet',
                message:
                    'Reports you submit will show up here so you can track '
                    'their progress.',
                pose: MascotPose.empty,
              );
            }
            return Column(
              children: [
                for (final r in list.take(10))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _MyReportTile(report: r),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () async {
              await client.auth.signOutDevice();
              ref.read(isAuthenticatedProvider.notifier).state = false;
              if (context.mounted) context.go('/');
            },
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Sign out'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
              side: BorderSide(
                color: Theme.of(
                  context,
                ).colorScheme.error.withValues(alpha: 0.4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CivicCard(
        padding: EdgeInsets.zero,
        onTap: onTap,
        child: ListTile(
          leading: Icon(icon, color: CivicColors.primary),
          title: Text(title, style: Theme.of(context).textTheme.titleSmall),
          subtitle: subtitle == null
              ? null
              : Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}

class _MyReportTile extends StatelessWidget {
  const _MyReportTile({required this.report});

  final Report report;

  @override
  Widget build(BuildContext context) {
    return CivicCard(
      padding: const EdgeInsets.all(14),
      onTap: () => context.go('/app/reports/${report.id}'),
      child: Row(
        children: [
          Icon(
            report.category.icon,
            size: 20,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  report.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  '${report.location} · ${formatReportDate(report.createdAt)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          StatusChip(status: report.status, compact: true),
        ],
      ),
    );
  }
}
