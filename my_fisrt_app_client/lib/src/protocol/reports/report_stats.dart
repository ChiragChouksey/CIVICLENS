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
import 'package:my_fisrt_app_client/src/protocol/protocol.dart' as _i3hzy8hc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../reports/report_category.dart' as _iajhuix5;

/// Aggregate dashboard statistics for campus reports.
abstract class ReportStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportStats._({
    required this.total,
    required this.open,
    required this.inProgress,
    required this.resolved,
    required this.byCategory,
  });

  factory ReportStats({
    required int total,
    required int open,
    required int inProgress,
    required int resolved,
    required Map<_iajhuix5.ReportCategory, int> byCategory,
  }) = _ReportStatsImpl;

  factory ReportStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportStats(
      total: jsonSerialization['total'] as int,
      open: jsonSerialization['open'] as int,
      inProgress: jsonSerialization['inProgress'] as int,
      resolved: jsonSerialization['resolved'] as int,
      byCategory: _i3hzy8hc.Protocol()
          .deserialize<Map<_iajhuix5.ReportCategory, int>>(
            jsonSerialization['byCategory'],
          ),
    );
  }

  int total;

  int open;

  int inProgress;

  int resolved;

  Map<_iajhuix5.ReportCategory, int> byCategory;

  /// Returns a shallow copy of this [ReportStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportStats copyWith({
    int? total,
    int? open,
    int? inProgress,
    int? resolved,
    Map<_iajhuix5.ReportCategory, int>? byCategory,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportStats',
      'total': total,
      'open': open,
      'inProgress': inProgress,
      'resolved': resolved,
      'byCategory': byCategory.toJson(keyToJson: (k) => k.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportStats',
      'total': total,
      'open': open,
      'inProgress': inProgress,
      'resolved': resolved,
      'byCategory': byCategory.toJson(keyToJson: (k) => k.toJson()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReportStatsImpl extends ReportStats {
  _ReportStatsImpl({
    required int total,
    required int open,
    required int inProgress,
    required int resolved,
    required Map<_iajhuix5.ReportCategory, int> byCategory,
  }) : super._(
         total: total,
         open: open,
         inProgress: inProgress,
         resolved: resolved,
         byCategory: byCategory,
       );

  /// Returns a shallow copy of this [ReportStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportStats copyWith({
    int? total,
    int? open,
    int? inProgress,
    int? resolved,
    Map<_iajhuix5.ReportCategory, int>? byCategory,
  }) {
    return ReportStats(
      total: total ?? this.total,
      open: open ?? this.open,
      inProgress: inProgress ?? this.inProgress,
      resolved: resolved ?? this.resolved,
      byCategory:
          byCategory ??
          this.byCategory.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
    );
  }
}
