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
import 'guidance_citation.dart' as _ivfjs9al;

/// Structured, report-grounded educational answer (PRD 16.3 template).
abstract class GuidanceAnswer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuidanceAnswer._({
    required this.reportId,
    required this.question,
    required this.refused,
    this.boundary,
    required this.whatReportSays,
    required this.whatItMeans,
    required this.whatItDoesNotTell,
    required this.questionsForClinician,
    required this.citations,
    required this.adapter,
    required this.disclaimer,
  });

  factory GuidanceAnswer({
    required int reportId,
    required String question,
    required bool refused,
    String? boundary,
    required List<String> whatReportSays,
    required List<String> whatItMeans,
    required List<String> whatItDoesNotTell,
    required List<String> questionsForClinician,
    required List<_ivfjs9al.GuidanceCitation> citations,
    required String adapter,
    required String disclaimer,
  }) = _GuidanceAnswerImpl;

  factory GuidanceAnswer.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuidanceAnswer(
      reportId: jsonSerialization['reportId'] as int,
      question: jsonSerialization['question'] as String,
      refused: _isc.BoolJsonExtension.fromJson(jsonSerialization['refused']),
      boundary: jsonSerialization['boundary'] as String?,
      whatReportSays: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['whatReportSays'],
      ),
      whatItMeans: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['whatItMeans'],
      ),
      whatItDoesNotTell: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['whatItDoesNotTell'],
      ),
      questionsForClinician: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['questionsForClinician'],
      ),
      citations: _imw1p0tc.Protocol()
          .deserialize<List<_ivfjs9al.GuidanceCitation>>(
            jsonSerialization['citations'],
          ),
      adapter: jsonSerialization['adapter'] as String,
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  int reportId;

  String question;

  /// True when the question asked for diagnosis, treatment, dosage,
  /// prognosis or emergency triage; then only [boundary] is meaningful.
  bool refused;

  String? boundary;

  List<String> whatReportSays;

  List<String> whatItMeans;

  List<String> whatItDoesNotTell;

  List<String> questionsForClinician;

  List<_ivfjs9al.GuidanceCitation> citations;

  /// `template-v1` (deterministic) or `gemini:<model>`.
  String adapter;

  String disclaimer;

  /// Returns a shallow copy of this [GuidanceAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuidanceAnswer copyWith({
    int? reportId,
    String? question,
    bool? refused,
    String? boundary,
    List<String>? whatReportSays,
    List<String>? whatItMeans,
    List<String>? whatItDoesNotTell,
    List<String>? questionsForClinician,
    List<_ivfjs9al.GuidanceCitation>? citations,
    String? adapter,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceAnswer',
      'reportId': reportId,
      'question': question,
      'refused': refused,
      if (boundary != null) 'boundary': boundary,
      'whatReportSays': whatReportSays.toJson(),
      'whatItMeans': whatItMeans.toJson(),
      'whatItDoesNotTell': whatItDoesNotTell.toJson(),
      'questionsForClinician': questionsForClinician.toJson(),
      'citations': citations.toJson(valueToJson: (v) => v.toJson()),
      'adapter': adapter,
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceAnswer',
      'reportId': reportId,
      'question': question,
      'refused': refused,
      if (boundary != null) 'boundary': boundary,
      'whatReportSays': whatReportSays.toJson(),
      'whatItMeans': whatItMeans.toJson(),
      'whatItDoesNotTell': whatItDoesNotTell.toJson(),
      'questionsForClinician': questionsForClinician.toJson(),
      'citations': citations.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'adapter': adapter,
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuidanceAnswerImpl extends GuidanceAnswer {
  _GuidanceAnswerImpl({
    required int reportId,
    required String question,
    required bool refused,
    String? boundary,
    required List<String> whatReportSays,
    required List<String> whatItMeans,
    required List<String> whatItDoesNotTell,
    required List<String> questionsForClinician,
    required List<_ivfjs9al.GuidanceCitation> citations,
    required String adapter,
    required String disclaimer,
  }) : super._(
         reportId: reportId,
         question: question,
         refused: refused,
         boundary: boundary,
         whatReportSays: whatReportSays,
         whatItMeans: whatItMeans,
         whatItDoesNotTell: whatItDoesNotTell,
         questionsForClinician: questionsForClinician,
         citations: citations,
         adapter: adapter,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [GuidanceAnswer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuidanceAnswer copyWith({
    int? reportId,
    String? question,
    bool? refused,
    Object? boundary = _Undefined,
    List<String>? whatReportSays,
    List<String>? whatItMeans,
    List<String>? whatItDoesNotTell,
    List<String>? questionsForClinician,
    List<_ivfjs9al.GuidanceCitation>? citations,
    String? adapter,
    String? disclaimer,
  }) {
    return GuidanceAnswer(
      reportId: reportId ?? this.reportId,
      question: question ?? this.question,
      refused: refused ?? this.refused,
      boundary: boundary is String? ? boundary : this.boundary,
      whatReportSays:
          whatReportSays ?? this.whatReportSays.map((e0) => e0).toList(),
      whatItMeans: whatItMeans ?? this.whatItMeans.map((e0) => e0).toList(),
      whatItDoesNotTell:
          whatItDoesNotTell ?? this.whatItDoesNotTell.map((e0) => e0).toList(),
      questionsForClinician:
          questionsForClinician ??
          this.questionsForClinician.map((e0) => e0).toList(),
      citations:
          citations ?? this.citations.map((e0) => e0.copyWith()).toList(),
      adapter: adapter ?? this.adapter,
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
