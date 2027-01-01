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

abstract class SupportQueue
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SupportQueue._({
    this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.slaFirstResponseMinutes,
    required this.slaResolutionMinutes,
    required this.createdAt,
  });

  factory SupportQueue({
    int? id,
    required String name,
    required String slug,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
    required DateTime createdAt,
  }) = _SupportQueueImpl;

  factory SupportQueue.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupportQueue(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String,
      slaFirstResponseMinutes:
          jsonSerialization['slaFirstResponseMinutes'] as int,
      slaResolutionMinutes: jsonSerialization['slaResolutionMinutes'] as int,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String slug;

  String description;

  int slaFirstResponseMinutes;

  int slaResolutionMinutes;

  DateTime createdAt;

  /// Returns a shallow copy of this [SupportQueue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SupportQueue copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    int? slaFirstResponseMinutes,
    int? slaResolutionMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportQueue',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'slaFirstResponseMinutes': slaFirstResponseMinutes,
      'slaResolutionMinutes': slaResolutionMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SupportQueue',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'slaFirstResponseMinutes': slaFirstResponseMinutes,
      'slaResolutionMinutes': slaResolutionMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupportQueueImpl extends SupportQueue {
  _SupportQueueImpl({
    int? id,
    required String name,
    required String slug,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         description: description,
         slaFirstResponseMinutes: slaFirstResponseMinutes,
         slaResolutionMinutes: slaResolutionMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SupportQueue]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SupportQueue copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? description,
    int? slaFirstResponseMinutes,
    int? slaResolutionMinutes,
    DateTime? createdAt,
  }) {
    return SupportQueue(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      slaFirstResponseMinutes:
          slaFirstResponseMinutes ?? this.slaFirstResponseMinutes,
      slaResolutionMinutes: slaResolutionMinutes ?? this.slaResolutionMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
