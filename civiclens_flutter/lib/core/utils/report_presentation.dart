import 'package:flutter/material.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

import '../theme/app_theme.dart';

extension ReportCategoryX on ReportCategory {
  String get label => switch (this) {
    ReportCategory.infrastructure => 'Infrastructure',
    ReportCategory.cleanliness => 'Cleanliness',
    ReportCategory.facilities => 'Facilities',
    ReportCategory.safety => 'Safety',
    ReportCategory.utilities => 'Utilities',
    ReportCategory.other => 'Other',
  };

  String get description => switch (this) {
    ReportCategory.infrastructure =>
      'Paths, buildings, roads and structural issues',
    ReportCategory.cleanliness => 'Waste, sanitation and cleanliness problems',
    ReportCategory.facilities => 'Classrooms, equipment and campus amenities',
    ReportCategory.safety => 'Hazards that could hurt someone on campus',
    ReportCategory.utilities => 'Water, electricity, lighting and plumbing',
    ReportCategory.other => 'Anything else on campus',
  };

  IconData get icon => switch (this) {
    ReportCategory.infrastructure => Icons.domain_outlined,
    ReportCategory.cleanliness => Icons.recycling_outlined,
    ReportCategory.facilities => Icons.chair_outlined,
    ReportCategory.safety => Icons.health_and_safety_outlined,
    ReportCategory.utilities => Icons.electric_bolt_outlined,
    ReportCategory.other => Icons.more_horiz,
  };
}

extension ReportStatusX on ReportStatus {
  String get label => switch (this) {
    ReportStatus.open => 'Open',
    ReportStatus.inProgress => 'In Progress',
    ReportStatus.resolved => 'Resolved',
  };

  Color get color => switch (this) {
    ReportStatus.open => CivicColors.statusOpen,
    ReportStatus.inProgress => CivicColors.statusInProgress,
    ReportStatus.resolved => CivicColors.statusResolved,
  };

  IconData get icon => switch (this) {
    ReportStatus.open => Icons.fiber_new_outlined,
    ReportStatus.inProgress => Icons.autorenew,
    ReportStatus.resolved => Icons.check_circle_outline,
  };
}

/// Chip showing a report status — icon + label + color, never color alone.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status, this.compact = false});

  final ReportStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 7,
      ),
      decoration: BoxDecoration(
        color: status.color.withValues(alpha: isDark ? 0.18 : 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: status.color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icon, size: compact ? 12 : 14, color: status.color),
          const SizedBox(width: 5),
          Text(
            status.label,
            style: TextStyle(
              fontSize: compact ? 11 : 12.5,
              fontWeight: FontWeight.w600,
              color: status.color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Chip for a report category.
class CategoryChip extends StatelessWidget {
  const CategoryChip({super.key, required this.category, this.compact = false});

  final ReportCategory category;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final secondary = Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 4 : 7,
      ),
      decoration: BoxDecoration(
        color: secondary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: secondary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(category.icon, size: compact ? 12 : 14, color: secondary),
          const SizedBox(width: 5),
          Text(
            category.label,
            style: TextStyle(
              fontSize: compact ? 11 : 12.5,
              fontWeight: FontWeight.w600,
              color: secondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Formats a DateTime as a short readable date.
String formatReportDate(DateTime date) {
  final local = date.toLocal();
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[local.month - 1]} ${local.day}, ${local.year}';
}
