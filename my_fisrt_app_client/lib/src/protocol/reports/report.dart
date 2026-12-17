/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../reports/report_category.dart' as _iajhuix5;
import '../reports/report_status.dart' as _i5iav6pq;

/// A campus issue report submitted by a student through CivicLens.
abstract class Report
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Report._({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    _i5iav6pq.ReportStatus? status,
    required this.location,
    this.reporterId,
    this.reporterEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _i5iav6pq.ReportStatus.open,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Report({
    int? id,
    required String title,
    required String description,
    required _iajhuix5.ReportCategory category,
    _i5iav6pq.ReportStatus? status,
    required String location,
    _isc.UuidValue? reporterId,
    String? reporterEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ReportImpl;

  factory Report.fromJson(Map<String, dynamic> jsonSerialization) {
    return Report(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      category: _iajhuix5.ReportCategory.fromJson(
        (jsonSerialization['category'] as String),
      ),
      status: jsonSerialization['status'] == null
          ? null
          : _i5iav6pq.ReportStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      location: jsonSerialization['location'] as String,
      reporterId: jsonSerialization['reporterId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['reporterId'],
            ),
      reporterEmail: jsonSerialization['reporterEmail'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String description;

  _iajhuix5.ReportCategory category;

  _i5iav6pq.ReportStatus status;

  String location;

  _isc.UuidValue? reporterId;

  String? reporterEmail;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Report copyWith({
    int? id,
    String? title,
    String? description,
    _iajhuix5.ReportCategory? category,
    _i5iav6pq.ReportStatus? status,
    String? location,
    _isc.UuidValue? reporterId = const _isc.$UndefinedUuidValue(),
    String? reporterEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Report',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'status': status.toJson(),
      'location': location,
      if (reporterId != null) 'reporterId': reporterId?.toJson(),
      if (reporterEmail != null) 'reporterEmail': reporterEmail,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Report',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'category': category.toJson(),
      'status': status.toJson(),
      'location': location,
      if (reporterId != null) 'reporterId': reporterId?.toJson(),
      if (reporterEmail != null) 'reporterEmail': reporterEmail,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportImpl extends Report {
  _ReportImpl({
    int? id,
    required String title,
    required String description,
    required _iajhuix5.ReportCategory category,
    _i5iav6pq.ReportStatus? status,
    required String location,
    _isc.UuidValue? reporterId,
    String? reporterEmail,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         title: title,
         description: description,
         category: category,
         status: status,
         location: location,
         reporterId: reporterId,
         reporterEmail: reporterEmail,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Report copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    _iajhuix5.ReportCategory? category,
    _i5iav6pq.ReportStatus? status,
    String? location,
    _isc.UuidValue? reporterId = const _isc.$UndefinedUuidValue(),
    Object? reporterEmail = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Report(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
      location: location ?? this.location,
      reporterId: reporterId is _isc.UndefinedSentinel
          ? this.reporterId
          : reporterId,
      reporterEmail: reporterEmail is String?
          ? reporterEmail
          : this.reporterEmail,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
