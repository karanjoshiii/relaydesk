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

abstract class CannedReply
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CannedReply._({
    this.id,
    required this.title,
    required this.category,
    required this.body,
    required this.authorName,
    required this.usageCount,
    required this.updatedAt,
  });

  factory CannedReply({
    int? id,
    required String title,
    required String category,
    required String body,
    required String authorName,
    required int usageCount,
    required DateTime updatedAt,
  }) = _CannedReplyImpl;

  factory CannedReply.fromJson(Map<String, dynamic> jsonSerialization) {
    return CannedReply(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      body: jsonSerialization['body'] as String,
      authorName: jsonSerialization['authorName'] as String,
      usageCount: jsonSerialization['usageCount'] as int,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String category;

  String body;

  String authorName;

  int usageCount;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CannedReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CannedReply copyWith({
    int? id,
    String? title,
    String? category,
    String? body,
    String? authorName,
    int? usageCount,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CannedReply',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'body': body,
      'authorName': authorName,
      'usageCount': usageCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CannedReply',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'body': body,
      'authorName': authorName,
      'usageCount': usageCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CannedReplyImpl extends CannedReply {
  _CannedReplyImpl({
    int? id,
    required String title,
    required String category,
    required String body,
    required String authorName,
    required int usageCount,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         title: title,
         category: category,
         body: body,
         authorName: authorName,
         usageCount: usageCount,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CannedReply]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CannedReply copyWith({
    Object? id = _Undefined,
    String? title,
    String? category,
    String? body,
    String? authorName,
    int? usageCount,
    DateTime? updatedAt,
  }) {
    return CannedReply(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      body: body ?? this.body,
      authorName: authorName ?? this.authorName,
      usageCount: usageCount ?? this.usageCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
