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

/// Private upload authorization returned by ReportEndpoint.createUploadTarget.
abstract class UploadTarget
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadTarget._({
    required this.uploadDescription,
    required this.storagePath,
    required this.maxBytes,
  });

  factory UploadTarget({
    required String uploadDescription,
    required String storagePath,
    required int maxBytes,
  }) = _UploadTargetImpl;

  factory UploadTarget.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadTarget(
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      maxBytes: jsonSerialization['maxBytes'] as int,
    );
  }

  String uploadDescription;

  String storagePath;

  int maxBytes;

  /// Returns a shallow copy of this [UploadTarget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadTarget copyWith({
    String? uploadDescription,
    String? storagePath,
    int? maxBytes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadTarget',
      'uploadDescription': uploadDescription,
      'storagePath': storagePath,
      'maxBytes': maxBytes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadTarget',
      'uploadDescription': uploadDescription,
      'storagePath': storagePath,
      'maxBytes': maxBytes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadTargetImpl extends UploadTarget {
  _UploadTargetImpl({
    required String uploadDescription,
    required String storagePath,
    required int maxBytes,
  }) : super._(
         uploadDescription: uploadDescription,
         storagePath: storagePath,
         maxBytes: maxBytes,
       );

  /// Returns a shallow copy of this [UploadTarget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadTarget copyWith({
    String? uploadDescription,
    String? storagePath,
    int? maxBytes,
  }) {
    return UploadTarget(
      uploadDescription: uploadDescription ?? this.uploadDescription,
      storagePath: storagePath ?? this.storagePath,
      maxBytes: maxBytes ?? this.maxBytes,
    );
  }
}
