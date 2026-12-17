import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

import '../../client.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/common.dart';
import '../../core/providers/app_providers.dart';

class ReportDetailPage extends ConsumerWidget {
  const ReportDetailPage({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final report = ref.watch(reportDetailProvider(id));

    return report.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => CivicErrorView(
        message: 'Could not load this report.\n$e',
        onRetry: () => ref.invalidate(reportDetailProvider(id)),
      ),
      data: (r) {
        if (r == null) {
          return CivicEmptyState(
            title: 'Report not found',
            message: 'This report may have been removed.',
            pose: MascotPose.help,
            action: OutlinedButton(
              onPressed: () => context.go('/app/reports'),
              child: const Text('Back to reports'),
            ),
          );
        }
        return _DetailView(report: r, id: id);
      },
    );
  }
}

class _DetailView extends ConsumerStatefulWidget {
  const _DetailView({required this.report, required this.id});

  final Report report;
  final int id;

  @override
  ConsumerState<_DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends ConsumerState<_DetailView> {
  bool _updating = false;

  Future<void> _advanceStatus(ReportStatus next) async {
    setState(() => _updating = true);
    try {
      await client.report.updateReportStatus(widget.id, next);
      ref.invalidate(reportDetailProvider(widget.id));
      ref.invalidate(reportStatsProvider);
      ref.invalidate(reportsProvider);
      ref.invalidate(myReportsProvider);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update status: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _updating = false);
    }
  }

  ReportStatus? get _nextStatus => switch (widget.report.status) {
    ReportStatus.open => ReportStatus.inProgress,
    ReportStatus.inProgress => ReportStatus.resolved,
    ReportStatus.resolved => null,
  };

  @override
  Widget build(BuildContext context) {
    final report = widget.report;
    final next = _nextStatus;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => context.go('/app/reports'),
              icon: const Icon(Icons.arrow_back),
            ),
            Expanded(
              child: Text(
                'Report #${report.id}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            StatusChip(status: report.status),
          ],
        ),
        const SizedBox(height: 20),
        CivicCard(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CategoryChip(category: report.category),
                  const Spacer(),
                  Text(
                    formatReportDate(report.createdAt),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                report.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                report.description,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  height: 1.7,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isDark
                      ? CivicColors.darkSurface
                      : const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      size: 18,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        report.location,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              if (report.reporterEmail != null) ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Reported by ${report.reporterEmail}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        CivicCard(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Progress',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 18),
              _StatusTimeline(current: report.status),
              if (next != null) ...[
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _updating ? null : () => _advanceStatus(next),
                    icon: _updating
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Icon(next.icon, size: 18),
                    label: Text(
                      'Mark as ${next.label} (reporter only)',
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Only the account that created this report can advance '
                  'its status.',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            CampusCompanion(pose: MascotPose.help, size: 44),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Questions about this report? Ask the Campus Companion '
                'using the button at the bottom-right.',
                style: TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({required this.current});

  final ReportStatus current;

  static const _order = [
    ReportStatus.open,
    ReportStatus.inProgress,
    ReportStatus.resolved,
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = _order.indexOf(current);
    return Row(
      children: [
        for (var i = 0; i < _order.length; i++) ...[
          Expanded(
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i <= currentIndex
                        ? _order[i].color
                        : Theme.of(context).dividerColor,
                  ),
                  child: Icon(
                    i < currentIndex ? Icons.check : _order[i].icon,
                    size: 16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _order[i].label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: i == currentIndex
                        ? FontWeight.w700
                        : FontWeight.w500,
                    color: i <= currentIndex
                        ? _order[i].color
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          if (i < _order.length - 1)
            Container(
              width: 24,
              height: 2,
              color: i < currentIndex
                  ? _order[i + 1].color
                  : Theme.of(context).dividerColor,
            ),
        ],
      ],
    );
  }
}
