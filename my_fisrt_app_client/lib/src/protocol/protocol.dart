/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:my_fisrt_app_client/src/protocol/assistant/assistant_chat_message.dart'
    as _iazk8b6c;
import 'package:my_fisrt_app_client/src/protocol/reports/report.dart'
    as _i4t60bzu;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'assistant/assistant_chat_message.dart' as _iqvgdphr;
import 'assistant/assistant_reply.dart' as _i585l71o;
import 'contact/contact_message.dart' as _ig8dr4yu;
import 'contact/contact_validation_exception.dart' as _iovqx7ew;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'reports/not_authenticated_exception.dart' as _i0roercy;
import 'reports/report.dart' as _ihpzd5k3;
import 'reports/report_access_denied_exception.dart' as _iuokmdl9;
import 'reports/report_category.dart' as _i9dgyj8s;
import 'reports/report_not_found_exception.dart' as _iozhfxv1;
import 'reports/report_stats.dart' as _ii0fgowq;
import 'reports/report_status.dart' as _ie09c4o9;
import 'reports/validation_exception.dart' as _i2yesjxu;
export 'assistant/assistant_chat_message.dart';
export 'assistant/assistant_reply.dart';
export 'contact/contact_message.dart';
export 'contact/contact_validation_exception.dart';
export 'greetings/greeting.dart';
export 'reports/not_authenticated_exception.dart';
export 'reports/report.dart';
export 'reports/report_access_denied_exception.dart';
export 'reports/report_category.dart';
export 'reports/report_not_found_exception.dart';
export 'reports/report_stats.dart';
export 'reports/report_status.dart';
export 'reports/validation_exception.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iqvgdphr.AssistantChatMessage>,
          _isc.getType<_i585l71o.AssistantReply>,
          _isc.getType<_ig8dr4yu.ContactMessage>,
          _isc.getType<_iovqx7ew.ContactValidationException>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i0roercy.NotAuthenticatedException>,
          _isc.getType<_ihpzd5k3.Report>,
          _isc.getType<_iuokmdl9.ReportAccessDeniedException>,
          _isc.getType<_i9dgyj8s.ReportCategory>,
          _isc.getType<_iozhfxv1.ReportNotFoundException>,
          _isc.getType<_ii0fgowq.ReportStats>,
          _isc.getType<_ie09c4o9.ReportStatus>,
          _isc.getType<_i2yesjxu.ValidationException>,
          _isc.getType<_iqvgdphr.AssistantChatMessage?>,
          _isc.getType<_i585l71o.AssistantReply?>,
          _isc.getType<_ig8dr4yu.ContactMessage?>,
          _isc.getType<_iovqx7ew.ContactValidationException?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i0roercy.NotAuthenticatedException?>,
          _isc.getType<_ihpzd5k3.Report?>,
          _isc.getType<_iuokmdl9.ReportAccessDeniedException?>,
          _isc.getType<_i9dgyj8s.ReportCategory?>,
          _isc.getType<_iozhfxv1.ReportNotFoundException?>,
          _isc.getType<_ii0fgowq.ReportStats?>,
          _isc.getType<_ie09c4o9.ReportStatus?>,
          _isc.getType<_i2yesjxu.ValidationException?>,
          _isc.getType<Map<_i9dgyj8s.ReportCategory, int>>,
          _isc.getType<List<_iazk8b6c.AssistantChatMessage>>,
          _isc.getType<List<_i4t60bzu.Report>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AssistantChatMessage',
          'AssistantReply',
          'ContactMessage',
          'ContactValidationException',
          'Greeting',
          'NotAuthenticatedException',
          'Report',
          'ReportAccessDeniedException',
          'ReportCategory',
          'ReportNotFoundException',
          'ReportStats',
          'ReportStatus',
          'ValidationException',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iqvgdphr.AssistantChatMessage) {
      return _iqvgdphr.AssistantChatMessage.fromJson(data) as T;
    }
    if (t == _i585l71o.AssistantReply) {
      return _i585l71o.AssistantReply.fromJson(data) as T;
    }
    if (t == _ig8dr4yu.ContactMessage) {
      return _ig8dr4yu.ContactMessage.fromJson(data) as T;
    }
    if (t == _iovqx7ew.ContactValidationException) {
      return _iovqx7ew.ContactValidationException.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i0roercy.NotAuthenticatedException) {
      return _i0roercy.NotAuthenticatedException.fromJson(data) as T;
    }
    if (t == _ihpzd5k3.Report) {
      return _ihpzd5k3.Report.fromJson(data) as T;
    }
    if (t == _iuokmdl9.ReportAccessDeniedException) {
      return _iuokmdl9.ReportAccessDeniedException.fromJson(data) as T;
    }
    if (t == _i9dgyj8s.ReportCategory) {
      return _i9dgyj8s.ReportCategory.fromJson(data) as T;
    }
    if (t == _iozhfxv1.ReportNotFoundException) {
      return _iozhfxv1.ReportNotFoundException.fromJson(data) as T;
    }
    if (t == _ii0fgowq.ReportStats) {
      return _ii0fgowq.ReportStats.fromJson(data) as T;
    }
    if (t == _ie09c4o9.ReportStatus) {
      return _ie09c4o9.ReportStatus.fromJson(data) as T;
    }
    if (t == _i2yesjxu.ValidationException) {
      return _i2yesjxu.ValidationException.fromJson(data) as T;
    }
    if (t == _isc.getType<_iqvgdphr.AssistantChatMessage?>()) {
      return (data != null
              ? _iqvgdphr.AssistantChatMessage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i585l71o.AssistantReply?>()) {
      return (data != null ? _i585l71o.AssistantReply.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig8dr4yu.ContactMessage?>()) {
      return (data != null ? _ig8dr4yu.ContactMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iovqx7ew.ContactValidationException?>()) {
      return (data != null
              ? _iovqx7ew.ContactValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i0roercy.NotAuthenticatedException?>()) {
      return (data != null
              ? _i0roercy.NotAuthenticatedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihpzd5k3.Report?>()) {
      return (data != null ? _ihpzd5k3.Report.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuokmdl9.ReportAccessDeniedException?>()) {
      return (data != null
              ? _iuokmdl9.ReportAccessDeniedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9dgyj8s.ReportCategory?>()) {
      return (data != null ? _i9dgyj8s.ReportCategory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iozhfxv1.ReportNotFoundException?>()) {
      return (data != null
              ? _iozhfxv1.ReportNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii0fgowq.ReportStats?>()) {
      return (data != null ? _ii0fgowq.ReportStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ie09c4o9.ReportStatus?>()) {
      return (data != null ? _ie09c4o9.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2yesjxu.ValidationException?>()) {
      return (data != null
              ? _i2yesjxu.ValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == Map<_i9dgyj8s.ReportCategory, int>) {
      return Map.fromEntries(
            (data as List).map(
              (e) => MapEntry(
                deserialize<_i9dgyj8s.ReportCategory>(e['k']),
                deserialize<int>(e['v']),
              ),
            ),
          )
          as T;
    }
    if (t == List<_iazk8b6c.AssistantChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_iazk8b6c.AssistantChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i4t60bzu.Report>) {
      return (data as List)
              .map((e) => deserialize<_i4t60bzu.Report>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iqvgdphr.AssistantChatMessage => 'AssistantChatMessage',
      _i585l71o.AssistantReply => 'AssistantReply',
      _ig8dr4yu.ContactMessage => 'ContactMessage',
      _iovqx7ew.ContactValidationException => 'ContactValidationException',
      _izw8z7ou.Greeting => 'Greeting',
      _i0roercy.NotAuthenticatedException => 'NotAuthenticatedException',
      _ihpzd5k3.Report => 'Report',
      _iuokmdl9.ReportAccessDeniedException => 'ReportAccessDeniedException',
      _i9dgyj8s.ReportCategory => 'ReportCategory',
      _iozhfxv1.ReportNotFoundException => 'ReportNotFoundException',
      _ii0fgowq.ReportStats => 'ReportStats',
      _ie09c4o9.ReportStatus => 'ReportStatus',
      _i2yesjxu.ValidationException => 'ValidationException',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'my_fisrt_app.',
        '',
      );
    }

    switch (data) {
      case _iqvgdphr.AssistantChatMessage():
        return 'AssistantChatMessage';
      case _i585l71o.AssistantReply():
        return 'AssistantReply';
      case _ig8dr4yu.ContactMessage():
        return 'ContactMessage';
      case _iovqx7ew.ContactValidationException():
        return 'ContactValidationException';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i0roercy.NotAuthenticatedException():
        return 'NotAuthenticatedException';
      case _ihpzd5k3.Report():
        return 'Report';
      case _iuokmdl9.ReportAccessDeniedException():
        return 'ReportAccessDeniedException';
      case _i9dgyj8s.ReportCategory():
        return 'ReportCategory';
      case _iozhfxv1.ReportNotFoundException():
        return 'ReportNotFoundException';
      case _ii0fgowq.ReportStats():
        return 'ReportStats';
      case _ie09c4o9.ReportStatus():
        return 'ReportStatus';
      case _i2yesjxu.ValidationException():
        return 'ValidationException';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AssistantChatMessage') {
      return deserialize<_iqvgdphr.AssistantChatMessage>(data['data']);
    }
    if (dataClassName == 'AssistantReply') {
      return deserialize<_i585l71o.AssistantReply>(data['data']);
    }
    if (dataClassName == 'ContactMessage') {
      return deserialize<_ig8dr4yu.ContactMessage>(data['data']);
    }
    if (dataClassName == 'ContactValidationException') {
      return deserialize<_iovqx7ew.ContactValidationException>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'NotAuthenticatedException') {
      return deserialize<_i0roercy.NotAuthenticatedException>(data['data']);
    }
    if (dataClassName == 'Report') {
      return deserialize<_ihpzd5k3.Report>(data['data']);
    }
    if (dataClassName == 'ReportAccessDeniedException') {
      return deserialize<_iuokmdl9.ReportAccessDeniedException>(data['data']);
    }
    if (dataClassName == 'ReportCategory') {
      return deserialize<_i9dgyj8s.ReportCategory>(data['data']);
    }
    if (dataClassName == 'ReportNotFoundException') {
      return deserialize<_iozhfxv1.ReportNotFoundException>(data['data']);
    }
    if (dataClassName == 'ReportStats') {
      return deserialize<_ii0fgowq.ReportStats>(data['data']);
    }
    if (dataClassName == 'ReportStatus') {
      return deserialize<_ie09c4o9.ReportStatus>(data['data']);
    }
    if (dataClassName == 'ValidationException') {
      return deserialize<_i2yesjxu.ValidationException>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('my_fisrt_app', this);
    _iacc.Protocol().registerHostProtocol('my_fisrt_app', this);
  }

  @override
  String getModuleName() => 'my_fisrt_app';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
