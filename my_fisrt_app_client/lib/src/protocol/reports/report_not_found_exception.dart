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

/// Raised when a referenced report does not exist.
abstract class ReportNotFoundException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  ReportNotFoundException._({required this.reportId});

  factory ReportNotFoundException({required int reportId}) =
      _ReportNotFoundExceptionImpl;

  factory ReportNotFoundException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReportNotFoundException(
      reportId: jsonSerialization['reportId'] as int,
    );
  }

  int reportId;

  /// Returns a shallow copy of this [ReportNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportNotFoundException copyWith({int? reportId});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportNotFoundException',
      'reportId': reportId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportNotFoundException',
      'reportId': reportId,
    };
  }

  @override
  String toString() {
    return 'ReportNotFoundException(reportId: $reportId)';
  }
}

class _ReportNotFoundExceptionImpl extends ReportNotFoundException {
  _ReportNotFoundExceptionImpl({required int reportId})
    : super._(reportId: reportId);

  /// Returns a shallow copy of this [ReportNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportNotFoundException copyWith({int? reportId}) {
    return ReportNotFoundException(reportId: reportId ?? this.reportId);
  }
}
