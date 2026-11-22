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
import 'package:mediverse_client/src/protocol/protocol.dart' as _imw1p0tc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'medical_finding.dart' as _i7uknqwb;
import 'medical_report.dart' as _ij2xcwyg;
import 'scene_contract.dart' as _io1az0a1;

/// A report with its findings and (when confirmed) its scene contract.
abstract class ReportDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportDetail._({
    required this.report,
    required this.findings,
    this.scene,
  });

  factory ReportDetail({
    required _ij2xcwyg.MedicalReport report,
    required List<_i7uknqwb.MedicalFinding> findings,
    _io1az0a1.SceneContract? scene,
  }) = _ReportDetailImpl;

  factory ReportDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportDetail(
      report: _imw1p0tc.Protocol().deserialize<_ij2xcwyg.MedicalReport>(
        jsonSerialization['report'],
      ),
      findings: _imw1p0tc.Protocol()
          .deserialize<List<_i7uknqwb.MedicalFinding>>(
            jsonSerialization['findings'],
          ),
      scene: jsonSerialization['scene'] == null
          ? null
          : _imw1p0tc.Protocol().deserialize<_io1az0a1.SceneContract>(
              jsonSerialization['scene'],
            ),
    );
  }

  _ij2xcwyg.MedicalReport report;

  List<_i7uknqwb.MedicalFinding> findings;

  _io1az0a1.SceneContract? scene;

  /// Returns a shallow copy of this [ReportDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportDetail copyWith({
    _ij2xcwyg.MedicalReport? report,
    List<_i7uknqwb.MedicalFinding>? findings,
    _io1az0a1.SceneContract? scene = const _UndefinedReportDetail$scene(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportDetail',
      'report': report.toJson(),
      'findings': findings.toJson(valueToJson: (v) => v.toJson()),
      if (scene != null) 'scene': scene?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportDetail',
      'report': report.toJsonForProtocol(),
      'findings': findings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (scene != null) 'scene': scene?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedReportDetail$scene extends _isc.UndefinedSentinel
    implements _io1az0a1.SceneContract {
  const _UndefinedReportDetail$scene();
}

class _ReportDetailImpl extends ReportDetail {
  _ReportDetailImpl({
    required _ij2xcwyg.MedicalReport report,
    required List<_i7uknqwb.MedicalFinding> findings,
    _io1az0a1.SceneContract? scene,
  }) : super._(
         report: report,
         findings: findings,
         scene: scene,
       );

  /// Returns a shallow copy of this [ReportDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportDetail copyWith({
    _ij2xcwyg.MedicalReport? report,
    List<_i7uknqwb.MedicalFinding>? findings,
    _io1az0a1.SceneContract? scene = const _UndefinedReportDetail$scene(),
  }) {
    return ReportDetail(
      report: report ?? this.report.copyWith(),
      findings: findings ?? this.findings.map((e0) => e0.copyWith()).toList(),
      scene: scene is _isc.UndefinedSentinel ? this.scene?.copyWith() : scene,
    );
  }
}
