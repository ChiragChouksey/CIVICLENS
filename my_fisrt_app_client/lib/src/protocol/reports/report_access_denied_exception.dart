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

/// Raised when the caller is authenticated but not allowed to perform the
/// requested action on a report.
abstract class ReportAccessDeniedException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  ReportAccessDeniedException._({required this.message});

  factory ReportAccessDeniedException({required String message}) =
      _ReportAccessDeniedExceptionImpl;

  factory ReportAccessDeniedException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ReportAccessDeniedException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [ReportAccessDeniedException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportAccessDeniedException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportAccessDeniedException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportAccessDeniedException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'ReportAccessDeniedException(message: $message)';
  }
}

class _ReportAccessDeniedExceptionImpl extends ReportAccessDeniedException {
  _ReportAccessDeniedExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [ReportAccessDeniedException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportAccessDeniedException copyWith({String? message}) {
    return ReportAccessDeniedException(message: message ?? this.message);
  }
}
