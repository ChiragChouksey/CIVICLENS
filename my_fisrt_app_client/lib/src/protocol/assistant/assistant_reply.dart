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

/// Response returned by the CivicLens Campus Companion endpoint.
abstract class AssistantReply
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssistantReply._({
    required this.reply,
    required this.providerConfigured,
  });

  factory AssistantReply({
    required String reply,
    required bool providerConfigured,
  }) = _AssistantReplyImpl;

  factory AssistantReply.fromJson(Map<String, dynamic> jsonSerialization) {
    return AssistantReply(
      reply: jsonSerialization['reply'] as String,
      providerConfigured: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['providerConfigured'],
      ),
    );
  }

  String reply;

  bool providerConfigured;

  /// Returns a shallow copy of this [AssistantReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssistantReply copyWith({
    String? reply,
    bool? providerConfigured,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssistantReply',
      'reply': reply,
      'providerConfigured': providerConfigured,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssistantReply',
      'reply': reply,
      'providerConfigured': providerConfigured,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AssistantReplyImpl extends AssistantReply {
  _AssistantReplyImpl({
    required String reply,
    required bool providerConfigured,
  }) : super._(
         reply: reply,
         providerConfigured: providerConfigured,
       );

  /// Returns a shallow copy of this [AssistantReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssistantReply copyWith({
    String? reply,
    bool? providerConfigured,
  }) {
    return AssistantReply(
      reply: reply ?? this.reply,
      providerConfigured: providerConfigured ?? this.providerConfigured,
    );
  }
}
