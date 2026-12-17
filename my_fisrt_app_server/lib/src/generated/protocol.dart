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
import 'package:my_fisrt_app_server/src/generated/assistant/assistant_chat_message.dart'
    as _ij7wttel;
import 'package:my_fisrt_app_server/src/generated/reports/report.dart'
    as _iez7ap3w;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iqvgdphr.AssistantChatMessage>,
          _is.getType<_i585l71o.AssistantReply>,
          _is.getType<_ig8dr4yu.ContactMessage>,
          _is.getType<_iovqx7ew.ContactValidationException>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i0roercy.NotAuthenticatedException>,
          _is.getType<_ihpzd5k3.Report>,
          _is.getType<_iuokmdl9.ReportAccessDeniedException>,
          _is.getType<_i9dgyj8s.ReportCategory>,
          _is.getType<_iozhfxv1.ReportNotFoundException>,
          _is.getType<_ii0fgowq.ReportStats>,
          _is.getType<_ie09c4o9.ReportStatus>,
          _is.getType<_i2yesjxu.ValidationException>,
          _is.getType<_iqvgdphr.AssistantChatMessage?>,
          _is.getType<_i585l71o.AssistantReply?>,
          _is.getType<_ig8dr4yu.ContactMessage?>,
          _is.getType<_iovqx7ew.ContactValidationException?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i0roercy.NotAuthenticatedException?>,
          _is.getType<_ihpzd5k3.Report?>,
          _is.getType<_iuokmdl9.ReportAccessDeniedException?>,
          _is.getType<_i9dgyj8s.ReportCategory?>,
          _is.getType<_iozhfxv1.ReportNotFoundException?>,
          _is.getType<_ii0fgowq.ReportStats?>,
          _is.getType<_ie09c4o9.ReportStatus?>,
          _is.getType<_i2yesjxu.ValidationException?>,
          _is.getType<Map<_i9dgyj8s.ReportCategory, int>>,
          _is.getType<List<_ij7wttel.AssistantChatMessage>>,
          _is.getType<List<_iez7ap3w.Report>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'contact_message',
      dartName: 'ContactMessage',
      schema: 'public',
      module: 'my_fisrt_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'subject',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'report',
      dartName: 'Report',
      schema: 'public',
      module: 'my_fisrt_app',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReportCategory',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ReportStatus',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'location',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reporterId',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'reporterEmail',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'report_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'report_category_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'category',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_iqvgdphr.AssistantChatMessage?>()) {
      return (data != null
              ? _iqvgdphr.AssistantChatMessage.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i585l71o.AssistantReply?>()) {
      return (data != null ? _i585l71o.AssistantReply.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ig8dr4yu.ContactMessage?>()) {
      return (data != null ? _ig8dr4yu.ContactMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iovqx7ew.ContactValidationException?>()) {
      return (data != null
              ? _iovqx7ew.ContactValidationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i0roercy.NotAuthenticatedException?>()) {
      return (data != null
              ? _i0roercy.NotAuthenticatedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihpzd5k3.Report?>()) {
      return (data != null ? _ihpzd5k3.Report.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuokmdl9.ReportAccessDeniedException?>()) {
      return (data != null
              ? _iuokmdl9.ReportAccessDeniedException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i9dgyj8s.ReportCategory?>()) {
      return (data != null ? _i9dgyj8s.ReportCategory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iozhfxv1.ReportNotFoundException?>()) {
      return (data != null
              ? _iozhfxv1.ReportNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii0fgowq.ReportStats?>()) {
      return (data != null ? _ii0fgowq.ReportStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie09c4o9.ReportStatus?>()) {
      return (data != null ? _ie09c4o9.ReportStatus.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2yesjxu.ValidationException?>()) {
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
    if (t == List<_ij7wttel.AssistantChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ij7wttel.AssistantChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_iez7ap3w.Report>) {
      return (data as List)
              .map((e) => deserialize<_iez7ap3w.Report>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('my_fisrt_app', this);
    _iacs.Protocol().registerHostProtocol('my_fisrt_app', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ig8dr4yu.ContactMessage:
        return _ig8dr4yu.ContactMessage.t;
      case _ihpzd5k3.Report:
        return _ihpzd5k3.Report.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
