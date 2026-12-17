import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

import '../../core/providers/app_providers.dart';
import '../../core/utils/report_presentation.dart';
import '../../core/widgets/campus_companion.dart';
import '../../core/widgets/common.dart';

/// Reports explorer — search, category/status filters, sorting, pagination.
class ReportsPage extends ConsumerStatefulWidget {
  const ReportsPage({super.key});

  @override
  ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage> {
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _searchController.text = ref.read(reportsQueryProvider).search;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      final q = ref.read(reportsQueryProvider);
      ref.read(reportsQueryProvider.notifier).state = q.copyWith(
        search: value,
        offset: 0,
      );
    });
  }

  void _update(ReportsQuery Function(ReportsQuery) fn) {
    ref.read(reportsQueryProvider.notifier).state = fn(
      ref.read(reportsQueryProvider),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(reportsQueryProvider);
    final reports = ref.watch(reportsProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Reports',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Refresh',
                    onPressed: () {
                      ref.invalidate(reportsProvider);
                      ref.invalidate(reportStatsProvider);
                    },
                    icon: const Icon(Icons.refresh),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.go('/app/reports/new'),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('New'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _searchController,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Search title, description or location…',
                  prefixIcon: const Icon(Icons.search, size: 20),
                  suffixIcon: query.search.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            _update((q) => q.copyWith(search: '', offset: 0));
                          },
                        ),
                ),
              ),
              const SizedBox(height: 12),
              _FilterBar(
                query: query,
                onChanged: (fn) => _update(fn),
              ),
            ],
          ),
        ),
        Expanded(
          child: reports.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => CivicErrorView(
              message: 'Could not load reports.\n$e',
              onRetry: () => ref.invalidate(reportsProvider),
            ),
            data: (rawList) {
              final list = query.sortNewest
                  ? rawList
                  : rawList.reversed.toList();
              if (list.isEmpty) {
                return CivicEmptyState(
                  title: 'No reports found',
                  message:
                      query.search.isNotEmpty ||
                          query.category != null ||
                          query.status != null
                      ? 'Try adjusting your search or filters.'
                      : 'No campus issues reported yet. Be the first!',
                  pose: MascotPose.empty,
                  action: FilledButton.icon(
                    onPressed: () => context.go('/app/reports/new'),
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Report an Issue'),
                  ),
                );
              }
              return RefreshIndicator(
                onRefresh: () async => ref.invalidate(reportsProvider),
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                  itemCount: list.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    if (i == list.length) {
                      return _Pagination(
                        query: query,
                        count: list.length,
                        onPage: (offset) => _update(
                          (q) => q.copyWith(offset: offset),
                        ),
                      );
                    }
                    return _ReportCard(report: list[i]);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.query, required this.onChanged});

  final ReportsQuery query;
  final void Function(ReportsQuery Function(ReportsQuery)) onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _FilterDropdown<ReportCategory?>(
            label: 'Category',
            value: query.category,
            items: [
              const DropdownMenuItem(value: null, child: Text('All')),
              for (final c in ReportCategory.values)
                DropdownMenuItem(value: c, child: Text(c.label)),
            ],
            onChanged: (v) => onChanged(
              (q) => q.copyWith(
                category: () => v,
                offset: 0,
              ),
            ),
          ),
          const SizedBox(width: 10),
          _FilterDropdown<ReportStatus?>(
            label: 'Status',
            value: query.status,
            items: [
              const DropdownMenuItem(value: null, child: Text('All')),
              for (final s in ReportStatus.values)
                DropdownMenuItem(value: s, child: Text(s.label)),
            ],
            onChanged: (v) => onChanged(
              (q) => q.copyWith(
                status: () => v,
                offset: 0,
              ),
            ),
          ),
          const SizedBox(width: 10),
          ChoiceChip(
            label: Text(query.sortNewest ? 'Newest first' : 'Oldest first'),
            selected: query.sortNewest,
            onSelected: (_) => onChanged(
              (q) => q.copyWith(
                sortNewest: !q.sortNewest,
                offset: 0,
              ),
            ),
            avatar: const Icon(Icons.sort, size: 16),
          ),
        ],
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).dividerColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Text(label),
          items: items,
          onChanged: (v) => onChanged(v as T),
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({required this.report});

  final Report report;

  @override
  Widget build(BuildContext context) {
    return CivicCard(
      padding: const EdgeInsets.all(16),
      onTap: () => context.go('/app/reports/${report.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  report.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              StatusChip(status: report.status, compact: true),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            report.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              CategoryChip(category: report.category, compact: true),
              const Spacer(),
              Icon(
                Icons.place_outlined,
                size: 14,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  report.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                formatReportDate(report.createdAt),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pagination extends StatelessWidget {
  const _Pagination({
    required this.query,
    required this.count,
    required this.onPage,
  });

  final ReportsQuery query;
  final int count;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    final hasPrev = query.offset > 0;
    final hasNext = count >= query.limit;
    if (!hasPrev && !hasNext) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          OutlinedButton.icon(
            onPressed: hasPrev
                ? () => onPage(query.offset - query.limit)
                : null,
            icon: const Icon(Icons.chevron_left, size: 18),
            label: const Text('Previous'),
          ),
          const SizedBox(width: 12),
          Text(
            'Page ${query.offset ~/ query.limit + 1}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(width: 12),
          OutlinedButton.icon(
            onPressed: hasNext
                ? () => onPage(query.offset + query.limit)
                : null,
            icon: const Icon(Icons.chevron_right, size: 18),
            label: const Text('Next'),
          ),
        ],
      ),
    );
  }
}
