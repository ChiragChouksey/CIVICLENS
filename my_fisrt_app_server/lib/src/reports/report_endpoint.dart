import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    show AuthenticationInfoAuthUserId;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';

/// CivicLens report endpoints: create, browse, and inspect campus issue
/// reports backed by PostgreSQL through the Serverpod ORM.
class ReportEndpoint extends Endpoint {
  static const _maxTitleLength = 120;
  static const _maxDescriptionLength = 4000;
  static const _maxLocationLength = 200;

  /// Creates a new campus issue report.
  ///
  /// Requires an authenticated session. The reporter's account id and email
  /// are attached server-side so they cannot be spoofed by the client.
  Future<Report> createReport(
    Session session, {
    required String title,
    required String description,
    required ReportCategory category,
    required String location,
  }) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw NotAuthenticatedException();
    }

    final trimmedTitle = title.trim();
    final trimmedDescription = description.trim();
    final trimmedLocation = location.trim();

    if (trimmedTitle.isEmpty || trimmedTitle.length > _maxTitleLength) {
      throw ValidationException(
        message: 'Title must be between 1 and $_maxTitleLength characters.',
      );
    }
    if (trimmedDescription.isEmpty ||
        trimmedDescription.length > _maxDescriptionLength) {
      throw ValidationException(
        message:
            'Description must be between 1 and $_maxDescriptionLength characters.',
      );
    }
    if (trimmedLocation.isEmpty ||
        trimmedLocation.length > _maxLocationLength) {
      throw ValidationException(
        message:
            'Location must be between 1 and $_maxLocationLength characters.',
      );
    }

    final reporterEmail = await _reporterEmail(session, authInfo.authUserId);

    final report = Report(
      title: trimmedTitle,
      description: trimmedDescription,
      category: category,
      status: ReportStatus.open,
      location: trimmedLocation,
      reporterId: authInfo.authUserId,
      reporterEmail: reporterEmail,
    );
    return Report.db.insertRow(session, report);
  }

  /// Returns a paginated, optionally filtered list of reports.
  Future<List<Report>> getReports(
    Session session, {
    ReportCategory? category,
    ReportStatus? status,
    String? search,
    int offset = 0,
    int limit = 20,
  }) async {
    final safeLimit = limit.clamp(1, 100);
    final safeOffset = offset < 0 ? 0 : offset;

    return Report.db.find(
      session,
      where: (t) {
        Expression? expr;
        void add(Expression e) => expr = expr == null ? e : expr! & e;
        if (category != null) {
          add(t.category.equals(category));
        }
        if (status != null) {
          add(t.status.equals(status));
        }
        if (search != null && search.trim().isNotEmpty) {
          final pattern = '%${_escapeLike(search.trim())}%';
          add(
            t.title.ilike(pattern) |
                t.description.ilike(pattern) |
                t.location.ilike(pattern),
          );
        }
        return expr ?? Constant.bool(true);
      },
      orderBy: (t) => t.createdAt.desc(),

      offset: safeOffset,
      limit: safeLimit,
    );
  }

  /// Returns a single report by id, or null when it does not exist.
  Future<Report?> getReport(Session session, int id) async {
    return Report.db.findById(session, id);
  }

  /// Returns the reports created by the currently authenticated user.
  Future<List<Report>> getMyReports(Session session) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw NotAuthenticatedException();
    }
    return Report.db.find(
      session,
      where: (t) => t.reporterId.equals(authInfo.authUserId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Aggregate counts used by the dashboard. All numbers come from real rows.
  Future<ReportStats> getReportStats(Session session) async {
    final reports = await Report.db.find(session);
    var open = 0;
    var inProgress = 0;
    var resolved = 0;
    final byCategory = <ReportCategory, int>{};
    for (final report in reports) {
      switch (report.status) {
        case ReportStatus.open:
          open++;
        case ReportStatus.inProgress:
          inProgress++;
        case ReportStatus.resolved:
          resolved++;
      }
      byCategory.update(
        report.category,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }
    return ReportStats(
      total: reports.length,
      open: open,
      inProgress: inProgress,
      resolved: resolved,
      byCategory: byCategory,
    );
  }

  /// Advances a report's status. Currently restricted to the report owner so
  /// reporters can follow progress; administration tooling can extend this.
  Future<Report> updateReportStatus(
    Session session,
    int id,
    ReportStatus status,
  ) async {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw NotAuthenticatedException();
    }
    final report = await Report.db.findById(session, id);
    if (report == null) {
      throw ReportNotFoundException(reportId: id);
    }
    if (report.reporterId != authInfo.authUserId) {
      throw ReportAccessDeniedException(
        message: 'Only the reporter can update this report.',
      );
    }
    final updated = report.copyWith(
      status: status,
      updatedAt: DateTime.now().toUtc(),
    );
    return Report.db.updateRow(session, updated);
  }

  Future<String?> _reporterEmail(Session session, UuidValue authUserId) async {
    final account = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    return account?.email;
  }

  /// Escapes LIKE wildcards so user search text is matched literally.
  static String _escapeLike(String input) {
    return input
        .replaceAll(r'\', r'\\')
        .replaceAll('%', r'\%')
        .replaceAll('_', r'\_');
  }
}
