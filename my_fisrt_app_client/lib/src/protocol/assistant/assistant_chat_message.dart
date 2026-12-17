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

/// A single chat message exchanged with the CivicLens Campus Companion.
abstract class AssistantChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssistantChatMessage._({
    required this.role,
    required this.content,
  });

  factory AssistantChatMessage({
    required String role,
    required String content,
  }) = _AssistantChatMessageImpl;

  factory AssistantChatMessage.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssistantChatMessage(
      role: jsonSerialization['role'] as String,
      content: jsonSerialization['content'] as String,
    );
  }

  String role;

  String content;

  /// Returns a shallow copy of this [AssistantChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssistantChatMessage copyWith({
    String? role,
    String? content,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssistantChatMessage',
      'role': role,
      'content': content,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssistantChatMessage',
      'role': role,
      'content': content,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AssistantChatMessageImpl extends AssistantChatMessage {
  _AssistantChatMessageImpl({
    required String role,
    required String content,
  }) : super._(
         role: role,
         content: content,
       );

  /// Returns a shallow copy of this [AssistantChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssistantChatMessage copyWith({
    String? role,
    String? content,
  }) {
    return AssistantChatMessage(
      role: role ?? this.role,
      content: content ?? this.content,
    );
  }
}
