import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/app_providers.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/campus_scene.dart';
import '../../core/widgets/common.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(reportStatsProvider);
    final recent = ref.watch(reportsProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(reportStatsProvider);
        ref.invalidate(reportsProvider);
        ref.invalidate(myReportsProvider);
      },
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
        children: [
          _Greeting(),
          const SizedBox(height: 20),
          _ReportCta(),
          const SizedBox(height: 20),
          stats.when(
            loading: () => const _StatsSkeleton(),
            error: (e, _) => CivicErrorView(
              message: 'Could not load report statistics.\n$e',
              onRetry: () => ref.invalidate(reportStatsProvider),
            ),
            data: (s) => _StatsGrid(stats: s),
          ),
          const SizedBox(height: 20),
          _CampusCard(),
          const SizedBox(height: 20),
          _CategoryOverview(stats: stats.valueOrNull),
          const SizedBox(height: 20),
          _RecentReports(reports: recent),
        ],
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    final part = hour < 12
        ? 'Good morning'
        : hour < 17
        ? 'Good afternoon'
        : 'Good evening';
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$part, campus reporter',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Here is what is happening across your campus.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const CampusCompanion(pose: MascotPose.idle, size: 64),
      ],
    );
  }
}

class _ReportCta extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2E3E50), Color(0xFF46586E)],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Spotted a problem?',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Report it now — it takes under a minute.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.75),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton.icon(
                  onPressed: () => context.go('/app/reports/new'),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Report an Issue'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF2E3E50),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const Icon(
            Icons.report_problem_outlined,
            size: 56,
            color: Colors.white38,
          ),
        ],
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final ReportStats stats;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Total', stats.total, Icons.article_outlined, CivicColors.primary),
      ('Open', stats.open, Icons.fiber_new_outlined, CivicColors.statusOpen),
      (
        'In Progress',
        stats.inProgress,
        Icons.autorenew,
        CivicColors.statusInProgress,
      ),
      (
        'Resolved',
        stats.resolved,
        Icons.check_circle_outline,
        CivicColors.statusResolved,
      ),
    ];
    return GridView.count(
      crossAxisCount: MediaQuery.sizeOf(context).width >= 700 ? 4 : 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: [
        for (final (label, value, icon, color) in items)
          _StatCard(label: label, value: value, icon: icon, color: color),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const Spacer(),
          Text(
            '$value',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsSkeleton extends StatelessWidget {
  const _StatsSkeleton();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.7,
      children: List.generate(
        4,
        (_) => Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
        ),
      ),
    );
  }
}

class _CampusCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Campus overview',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          'Illustrative model — real reports are in the explorer.',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: CampusScene(height: 260),
        ),
      ],
    );
  }
}

class _CategoryOverview extends StatelessWidget {
  const _CategoryOverview({required this.stats});

  final ReportStats? stats;

  @override
  Widget build(BuildContext context) {
    final byCategory = stats?.byCategory ?? const {};
    if (byCategory.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('By category', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final entry in byCategory.entries)
              CategoryChip(category: entry.key),
          ],
        ),
      ],
    );
  }
}

class _RecentReports extends ConsumerWidget {
  const _RecentReports({required this.reports});

  final AsyncValue<List<Report>> reports;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Recent reports',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton(
              onPressed: () => context.go('/app/reports'),
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        reports.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => CivicErrorView(
            message: 'Could not load reports.',
            onRetry: () => ref.invalidate(reportsProvider),
          ),
          data: (list) {
            if (list.isEmpty) {
              return const CivicCard(
                child: CivicEmptyState(
                  title: 'No reports yet',
                  message:
                      'Be the first to report a campus issue — your report '
                      'helps everyone.',
                  pose: MascotPose.empty,
                ),
              );
            }
            return Column(
              children: [
                for (final report in list.take(5))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _ReportTile(report: report),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.report});

  final Report report;

  @override
  Widget build(BuildContext context) {
    return CivicCard(
      padding: const EdgeInsets.all(16),
      onTap: () => context.go('/app/reports/${report.id}'),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: report.category.icon == Icons.domain_outlined
                  ? CivicColors.primary.withValues(alpha: 0.1)
                  : Theme.of(
                      context,
                    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              report.category.icon,
              size: 20,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 14),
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
                const SizedBox(height: 3),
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
          const SizedBox(width: 10),
          StatusChip(status: report.status, compact: true),
        ],
      ),
    );
  }
}
