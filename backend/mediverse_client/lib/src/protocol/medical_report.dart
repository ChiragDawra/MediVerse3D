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

/// A medical report document (synthetic fixture or user upload).
/// `reportDate` is the clinical date written on the report and is kept
/// separate from `uploadedAt` and from Synthea observation dates.
abstract class MedicalReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MedicalReport._({
    this.id,
    required this.patientId,
    required this.ownerId,
    this.fixtureKey,
    required this.title,
    required this.reportType,
    this.reportDate,
    required this.reportDateStatus,
    required this.uploadedAt,
    this.storagePath,
    this.mimeType,
    this.fileSizeBytes,
    this.sha256,
    required this.processingStatus,
    required this.source,
    this.extractionAdapter,
    this.extractionVersion,
    this.sourceText,
    required this.isSynthetic,
    this.consentVersion,
  });

  factory MedicalReport({
    int? id,
    required int patientId,
    required String ownerId,
    String? fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required String reportDateStatus,
    required DateTime uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    required String processingStatus,
    required String source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    required bool isSynthetic,
    String? consentVersion,
  }) = _MedicalReportImpl;

  factory MedicalReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return MedicalReport(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      fixtureKey: jsonSerialization['fixtureKey'] as String?,
      title: jsonSerialization['title'] as String,
      reportType: jsonSerialization['reportType'] as String,
      reportDate: jsonSerialization['reportDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reportDate'],
            ),
      reportDateStatus: jsonSerialization['reportDateStatus'] as String,
      uploadedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['uploadedAt'],
      ),
      storagePath: jsonSerialization['storagePath'] as String?,
      mimeType: jsonSerialization['mimeType'] as String?,
      fileSizeBytes: jsonSerialization['fileSizeBytes'] as int?,
      sha256: jsonSerialization['sha256'] as String?,
      processingStatus: jsonSerialization['processingStatus'] as String,
      source: jsonSerialization['source'] as String,
      extractionAdapter: jsonSerialization['extractionAdapter'] as String?,
      extractionVersion: jsonSerialization['extractionVersion'] as String?,
      sourceText: jsonSerialization['sourceText'] as String?,
      isSynthetic: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSynthetic'],
      ),
      consentVersion: jsonSerialization['consentVersion'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String ownerId;

  /// Stable key for synthetic fixtures (idempotent seeding), else null.
  String? fixtureKey;

  String title;

  /// e.g. `ultrasound`, `echocardiogram`, `lab_panel`, `unknown`.
  String reportType;

  /// Date written on the report; null when not stated.
  DateTime? reportDate;

  /// `reported` | `missing` (then UI sorts by upload date, labeled as such).
  String reportDateStatus;

  DateTime uploadedAt;

  /// Private storage key (never a public URL).
  String? storagePath;

  String? mimeType;

  int? fileSizeBytes;

  String? sha256;

  /// selected | uploading | uploaded | analyzing | needs_review | confirmed
  /// | scene_ready | unsupported_text_only | failed
  String processingStatus;

  /// `synthetic_fixture` | `upload`.
  String source;

  /// Extraction adapter that produced the draft, e.g. `mock-v1`, `gemini`.
  String? extractionAdapter;

  String? extractionVersion;

  /// Plain-text body when available (fixtures / extracted text).
  String? sourceText;

  bool isSynthetic;

  /// Version of the AI-processing notice the user accepted before upload
  /// (`synthetic-fixture` for bundled demo reports).
  String? consentVersion;

  /// Returns a shallow copy of this [MedicalReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MedicalReport copyWith({
    int? id,
    int? patientId,
    String? ownerId,
    String? fixtureKey,
    String? title,
    String? reportType,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    String? reportDateStatus,
    DateTime? uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    String? processingStatus,
    String? source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    bool? isSynthetic,
    String? consentVersion,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MedicalReport',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (fixtureKey != null) 'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'uploadedAt': uploadedAt.toJson(),
      if (storagePath != null) 'storagePath': storagePath,
      if (mimeType != null) 'mimeType': mimeType,
      if (fileSizeBytes != null) 'fileSizeBytes': fileSizeBytes,
      if (sha256 != null) 'sha256': sha256,
      'processingStatus': processingStatus,
      'source': source,
      if (extractionAdapter != null) 'extractionAdapter': extractionAdapter,
      if (extractionVersion != null) 'extractionVersion': extractionVersion,
      if (sourceText != null) 'sourceText': sourceText,
      'isSynthetic': isSynthetic,
      if (consentVersion != null) 'consentVersion': consentVersion,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MedicalReport',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (fixtureKey != null) 'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'uploadedAt': uploadedAt.toJson(),
      if (storagePath != null) 'storagePath': storagePath,
      if (mimeType != null) 'mimeType': mimeType,
      if (fileSizeBytes != null) 'fileSizeBytes': fileSizeBytes,
      if (sha256 != null) 'sha256': sha256,
      'processingStatus': processingStatus,
      'source': source,
      if (extractionAdapter != null) 'extractionAdapter': extractionAdapter,
      if (extractionVersion != null) 'extractionVersion': extractionVersion,
      if (sourceText != null) 'sourceText': sourceText,
      'isSynthetic': isSynthetic,
      if (consentVersion != null) 'consentVersion': consentVersion,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MedicalReportImpl extends MedicalReport {
  _MedicalReportImpl({
    int? id,
    required int patientId,
    required String ownerId,
    String? fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required String reportDateStatus,
    required DateTime uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    required String processingStatus,
    required String source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    required bool isSynthetic,
    String? consentVersion,
  }) : super._(
         id: id,
         patientId: patientId,
         ownerId: ownerId,
         fixtureKey: fixtureKey,
         title: title,
         reportType: reportType,
         reportDate: reportDate,
         reportDateStatus: reportDateStatus,
         uploadedAt: uploadedAt,
         storagePath: storagePath,
         mimeType: mimeType,
         fileSizeBytes: fileSizeBytes,
         sha256: sha256,
         processingStatus: processingStatus,
         source: source,
         extractionAdapter: extractionAdapter,
         extractionVersion: extractionVersion,
         sourceText: sourceText,
         isSynthetic: isSynthetic,
         consentVersion: consentVersion,
       );

  /// Returns a shallow copy of this [MedicalReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MedicalReport copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? ownerId,
    Object? fixtureKey = _Undefined,
    String? title,
    String? reportType,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    String? reportDateStatus,
    DateTime? uploadedAt,
    Object? storagePath = _Undefined,
    Object? mimeType = _Undefined,
    Object? fileSizeBytes = _Undefined,
    Object? sha256 = _Undefined,
    String? processingStatus,
    String? source,
    Object? extractionAdapter = _Undefined,
    Object? extractionVersion = _Undefined,
    Object? sourceText = _Undefined,
    bool? isSynthetic,
    Object? consentVersion = _Undefined,
  }) {
    return MedicalReport(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      ownerId: ownerId ?? this.ownerId,
      fixtureKey: fixtureKey is String? ? fixtureKey : this.fixtureKey,
      title: title ?? this.title,
      reportType: reportType ?? this.reportType,
      reportDate: reportDate is _isc.UndefinedSentinel
          ? this.reportDate
          : reportDate,
      reportDateStatus: reportDateStatus ?? this.reportDateStatus,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      fileSizeBytes: fileSizeBytes is int? ? fileSizeBytes : this.fileSizeBytes,
      sha256: sha256 is String? ? sha256 : this.sha256,
      processingStatus: processingStatus ?? this.processingStatus,
      source: source ?? this.source,
      extractionAdapter: extractionAdapter is String?
          ? extractionAdapter
          : this.extractionAdapter,
      extractionVersion: extractionVersion is String?
          ? extractionVersion
          : this.extractionVersion,
      sourceText: sourceText is String? ? sourceText : this.sourceText,
      isSynthetic: isSynthetic ?? this.isSynthetic,
      consentVersion: consentVersion is String?
          ? consentVersion
          : this.consentVersion,
    );
  }
}
