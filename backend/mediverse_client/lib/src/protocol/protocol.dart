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
import 'package:mediverse_client/src/protocol/demo_report_item.dart'
    as _ictmb9kx;
import 'package:mediverse_client/src/protocol/finding_review.dart' as _iksp7rq0;
import 'package:mediverse_client/src/protocol/guidance_message.dart'
    as _ilmdnv19;
import 'package:mediverse_client/src/protocol/medical_report.dart' as _ikfqprxa;
import 'package:mediverse_client/src/protocol/organ_trend.dart' as _idrizhut;
import 'package:mediverse_client/src/protocol/patient.dart' as _i9ny15s9;
import 'package:mediverse_client/src/protocol/report_detail.dart' as _i2wn413f;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'body_state.dart' as _iyj5a4i4;
import 'clinical_observation.dart' as _ij3minqe;
import 'comparison_item.dart' as _im0xv5t3;
import 'demo_report_item.dart' as _ii1ntg11;
import 'descriptor_point.dart' as _i3pf416q;
import 'finding_review.dart' as _i09884od;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'guidance_answer.dart' as _iiyrwisq;
import 'guidance_citation.dart' as _ivfjs9al;
import 'guidance_message.dart' as _irvtw2fc;
import 'medical_finding.dart' as _i7uknqwb;
import 'medical_report.dart' as _ij2xcwyg;
import 'mediverse_exception.dart' as _iwhb2ofj;
import 'organ_trend.dart' as _ikpepa9l;
import 'patient.dart' as _ius4lr2t;
import 'patient_condition.dart' as _i34amkqw;
import 'patient_history.dart' as _io24adnk;
import 'patient_profile.dart' as _i0hjmjfd;
import 'report_comparison.dart' as _i6kg8s2y;
import 'report_detail.dart' as _igx8r3v4;
import 'scene_contract.dart' as _io1az0a1;
import 'scene_layer.dart' as _iy12ewra;
import 'scene_marker.dart' as _i5cmiq9d;
import 'trend_point.dart' as _iuhrp527;
import 'trend_series.dart' as _ieaeh1j1;
import 'upload_target.dart' as _iuig8n4i;
import 'visualization_state.dart' as _i7pvfv7g;
export 'body_state.dart';
export 'clinical_observation.dart';
export 'comparison_item.dart';
export 'demo_report_item.dart';
export 'descriptor_point.dart';
export 'finding_review.dart';
export 'greetings/greeting.dart';
export 'guidance_answer.dart';
export 'guidance_citation.dart';
export 'guidance_message.dart';
export 'medical_finding.dart';
export 'medical_report.dart';
export 'mediverse_exception.dart';
export 'organ_trend.dart';
export 'patient.dart';
export 'patient_condition.dart';
export 'patient_history.dart';
export 'patient_profile.dart';
export 'report_comparison.dart';
export 'report_detail.dart';
export 'scene_contract.dart';
export 'scene_layer.dart';
export 'scene_marker.dart';
export 'trend_point.dart';
export 'trend_series.dart';
export 'upload_target.dart';
export 'visualization_state.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iyj5a4i4.BodyState>,
          _isc.getType<_ij3minqe.ClinicalObservation>,
          _isc.getType<_im0xv5t3.ComparisonItem>,
          _isc.getType<_ii1ntg11.DemoReportItem>,
          _isc.getType<_i3pf416q.DescriptorPoint>,
          _isc.getType<_i09884od.FindingReview>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iiyrwisq.GuidanceAnswer>,
          _isc.getType<_ivfjs9al.GuidanceCitation>,
          _isc.getType<_irvtw2fc.GuidanceMessage>,
          _isc.getType<_i7uknqwb.MedicalFinding>,
          _isc.getType<_ij2xcwyg.MedicalReport>,
          _isc.getType<_iwhb2ofj.MediverseException>,
          _isc.getType<_ikpepa9l.OrganTrend>,
          _isc.getType<_ius4lr2t.Patient>,
          _isc.getType<_i34amkqw.PatientCondition>,
          _isc.getType<_io24adnk.PatientHistory>,
          _isc.getType<_i0hjmjfd.PatientProfile>,
          _isc.getType<_i6kg8s2y.ReportComparison>,
          _isc.getType<_igx8r3v4.ReportDetail>,
          _isc.getType<_io1az0a1.SceneContract>,
          _isc.getType<_iy12ewra.SceneLayer>,
          _isc.getType<_i5cmiq9d.SceneMarker>,
          _isc.getType<_iuhrp527.TrendPoint>,
          _isc.getType<_ieaeh1j1.TrendSeries>,
          _isc.getType<_iuig8n4i.UploadTarget>,
          _isc.getType<_i7pvfv7g.VisualizationState>,
          _isc.getType<_iyj5a4i4.BodyState?>,
          _isc.getType<_ij3minqe.ClinicalObservation?>,
          _isc.getType<_im0xv5t3.ComparisonItem?>,
          _isc.getType<_ii1ntg11.DemoReportItem?>,
          _isc.getType<_i3pf416q.DescriptorPoint?>,
          _isc.getType<_i09884od.FindingReview?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iiyrwisq.GuidanceAnswer?>,
          _isc.getType<_ivfjs9al.GuidanceCitation?>,
          _isc.getType<_irvtw2fc.GuidanceMessage?>,
          _isc.getType<_i7uknqwb.MedicalFinding?>,
          _isc.getType<_ij2xcwyg.MedicalReport?>,
          _isc.getType<_iwhb2ofj.MediverseException?>,
          _isc.getType<_ikpepa9l.OrganTrend?>,
          _isc.getType<_ius4lr2t.Patient?>,
          _isc.getType<_i34amkqw.PatientCondition?>,
          _isc.getType<_io24adnk.PatientHistory?>,
          _isc.getType<_i0hjmjfd.PatientProfile?>,
          _isc.getType<_i6kg8s2y.ReportComparison?>,
          _isc.getType<_igx8r3v4.ReportDetail?>,
          _isc.getType<_io1az0a1.SceneContract?>,
          _isc.getType<_iy12ewra.SceneLayer?>,
          _isc.getType<_i5cmiq9d.SceneMarker?>,
          _isc.getType<_iuhrp527.TrendPoint?>,
          _isc.getType<_ieaeh1j1.TrendSeries?>,
          _isc.getType<_iuig8n4i.UploadTarget?>,
          _isc.getType<_i7pvfv7g.VisualizationState?>,
          _isc.getType<List<_iy12ewra.SceneLayer>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ivfjs9al.GuidanceCitation>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_ieaeh1j1.TrendSeries>>,
          _isc.getType<List<_i3pf416q.DescriptorPoint>>,
          _isc.getType<List<_ij3minqe.ClinicalObservation>>,
          _isc.getType<List<_i34amkqw.PatientCondition>>,
          _isc.getType<List<_ij2xcwyg.MedicalReport>>,
          _isc.getType<List<_im0xv5t3.ComparisonItem>>,
          _isc.getType<List<_i7uknqwb.MedicalFinding>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_i5cmiq9d.SceneMarker>>,
          _isc.getType<List<_iuhrp527.TrendPoint>>,
          _isc.getType<List<_idrizhut.OrganTrend>>,
          _isc.getType<List<_ilmdnv19.GuidanceMessage>>,
          _isc.getType<List<_i2wn413f.ReportDetail>>,
          _isc.getType<List<_i9ny15s9.Patient>>,
          _isc.getType<List<_ikfqprxa.MedicalReport>>,
          _isc.getType<List<_ictmb9kx.DemoReportItem>>,
          _isc.getType<List<_iksp7rq0.FindingReview>>,
        ],
        modules: const [],
        classNames: const [
          'BodyState',
          'ClinicalObservation',
          'ComparisonItem',
          'DemoReportItem',
          'DescriptorPoint',
          'FindingReview',
          'Greeting',
          'GuidanceAnswer',
          'GuidanceCitation',
          'GuidanceMessage',
          'MedicalFinding',
          'MedicalReport',
          'MediverseException',
          'OrganTrend',
          'Patient',
          'PatientCondition',
          'PatientHistory',
          'PatientProfile',
          'ReportComparison',
          'ReportDetail',
          'SceneContract',
          'SceneLayer',
          'SceneMarker',
          'TrendPoint',
          'TrendSeries',
          'UploadTarget',
          'VisualizationState',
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

    if (t == _iyj5a4i4.BodyState) {
      return _iyj5a4i4.BodyState.fromJson(data) as T;
    }
    if (t == _ij3minqe.ClinicalObservation) {
      return _ij3minqe.ClinicalObservation.fromJson(data) as T;
    }
    if (t == _im0xv5t3.ComparisonItem) {
      return _im0xv5t3.ComparisonItem.fromJson(data) as T;
    }
    if (t == _ii1ntg11.DemoReportItem) {
      return _ii1ntg11.DemoReportItem.fromJson(data) as T;
    }
    if (t == _i3pf416q.DescriptorPoint) {
      return _i3pf416q.DescriptorPoint.fromJson(data) as T;
    }
    if (t == _i09884od.FindingReview) {
      return _i09884od.FindingReview.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iiyrwisq.GuidanceAnswer) {
      return _iiyrwisq.GuidanceAnswer.fromJson(data) as T;
    }
    if (t == _ivfjs9al.GuidanceCitation) {
      return _ivfjs9al.GuidanceCitation.fromJson(data) as T;
    }
    if (t == _irvtw2fc.GuidanceMessage) {
      return _irvtw2fc.GuidanceMessage.fromJson(data) as T;
    }
    if (t == _i7uknqwb.MedicalFinding) {
      return _i7uknqwb.MedicalFinding.fromJson(data) as T;
    }
    if (t == _ij2xcwyg.MedicalReport) {
      return _ij2xcwyg.MedicalReport.fromJson(data) as T;
    }
    if (t == _iwhb2ofj.MediverseException) {
      return _iwhb2ofj.MediverseException.fromJson(data) as T;
    }
    if (t == _ikpepa9l.OrganTrend) {
      return _ikpepa9l.OrganTrend.fromJson(data) as T;
    }
    if (t == _ius4lr2t.Patient) {
      return _ius4lr2t.Patient.fromJson(data) as T;
    }
    if (t == _i34amkqw.PatientCondition) {
      return _i34amkqw.PatientCondition.fromJson(data) as T;
    }
    if (t == _io24adnk.PatientHistory) {
      return _io24adnk.PatientHistory.fromJson(data) as T;
    }
    if (t == _i0hjmjfd.PatientProfile) {
      return _i0hjmjfd.PatientProfile.fromJson(data) as T;
    }
    if (t == _i6kg8s2y.ReportComparison) {
      return _i6kg8s2y.ReportComparison.fromJson(data) as T;
    }
    if (t == _igx8r3v4.ReportDetail) {
      return _igx8r3v4.ReportDetail.fromJson(data) as T;
    }
    if (t == _io1az0a1.SceneContract) {
      return _io1az0a1.SceneContract.fromJson(data) as T;
    }
    if (t == _iy12ewra.SceneLayer) {
      return _iy12ewra.SceneLayer.fromJson(data) as T;
    }
    if (t == _i5cmiq9d.SceneMarker) {
      return _i5cmiq9d.SceneMarker.fromJson(data) as T;
    }
    if (t == _iuhrp527.TrendPoint) {
      return _iuhrp527.TrendPoint.fromJson(data) as T;
    }
    if (t == _ieaeh1j1.TrendSeries) {
      return _ieaeh1j1.TrendSeries.fromJson(data) as T;
    }
    if (t == _iuig8n4i.UploadTarget) {
      return _iuig8n4i.UploadTarget.fromJson(data) as T;
    }
    if (t == _i7pvfv7g.VisualizationState) {
      return _i7pvfv7g.VisualizationState.fromJson(data) as T;
    }
    if (t == _isc.getType<_iyj5a4i4.BodyState?>()) {
      return (data != null ? _iyj5a4i4.BodyState.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij3minqe.ClinicalObservation?>()) {
      return (data != null
              ? _ij3minqe.ClinicalObservation.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_im0xv5t3.ComparisonItem?>()) {
      return (data != null ? _im0xv5t3.ComparisonItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ii1ntg11.DemoReportItem?>()) {
      return (data != null ? _ii1ntg11.DemoReportItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3pf416q.DescriptorPoint?>()) {
      return (data != null ? _i3pf416q.DescriptorPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i09884od.FindingReview?>()) {
      return (data != null ? _i09884od.FindingReview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iiyrwisq.GuidanceAnswer?>()) {
      return (data != null ? _iiyrwisq.GuidanceAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivfjs9al.GuidanceCitation?>()) {
      return (data != null ? _ivfjs9al.GuidanceCitation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irvtw2fc.GuidanceMessage?>()) {
      return (data != null ? _irvtw2fc.GuidanceMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7uknqwb.MedicalFinding?>()) {
      return (data != null ? _i7uknqwb.MedicalFinding.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij2xcwyg.MedicalReport?>()) {
      return (data != null ? _ij2xcwyg.MedicalReport.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwhb2ofj.MediverseException?>()) {
      return (data != null ? _iwhb2ofj.MediverseException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikpepa9l.OrganTrend?>()) {
      return (data != null ? _ikpepa9l.OrganTrend.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ius4lr2t.Patient?>()) {
      return (data != null ? _ius4lr2t.Patient.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i34amkqw.PatientCondition?>()) {
      return (data != null ? _i34amkqw.PatientCondition.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io24adnk.PatientHistory?>()) {
      return (data != null ? _io24adnk.PatientHistory.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0hjmjfd.PatientProfile?>()) {
      return (data != null ? _i0hjmjfd.PatientProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6kg8s2y.ReportComparison?>()) {
      return (data != null ? _i6kg8s2y.ReportComparison.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igx8r3v4.ReportDetail?>()) {
      return (data != null ? _igx8r3v4.ReportDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_io1az0a1.SceneContract?>()) {
      return (data != null ? _io1az0a1.SceneContract.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iy12ewra.SceneLayer?>()) {
      return (data != null ? _iy12ewra.SceneLayer.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5cmiq9d.SceneMarker?>()) {
      return (data != null ? _i5cmiq9d.SceneMarker.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuhrp527.TrendPoint?>()) {
      return (data != null ? _iuhrp527.TrendPoint.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieaeh1j1.TrendSeries?>()) {
      return (data != null ? _ieaeh1j1.TrendSeries.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuig8n4i.UploadTarget?>()) {
      return (data != null ? _iuig8n4i.UploadTarget.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7pvfv7g.VisualizationState?>()) {
      return (data != null ? _i7pvfv7g.VisualizationState.fromJson(data) : null)
          as T;
    }
    if (t == List<_iy12ewra.SceneLayer>) {
      return (data as List)
              .map((e) => deserialize<_iy12ewra.SceneLayer>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ivfjs9al.GuidanceCitation>) {
      return (data as List)
              .map((e) => deserialize<_ivfjs9al.GuidanceCitation>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_ieaeh1j1.TrendSeries>) {
      return (data as List)
              .map((e) => deserialize<_ieaeh1j1.TrendSeries>(e))
              .toList()
          as T;
    }
    if (t == List<_i3pf416q.DescriptorPoint>) {
      return (data as List)
              .map((e) => deserialize<_i3pf416q.DescriptorPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_ij3minqe.ClinicalObservation>) {
      return (data as List)
              .map((e) => deserialize<_ij3minqe.ClinicalObservation>(e))
              .toList()
          as T;
    }
    if (t == List<_i34amkqw.PatientCondition>) {
      return (data as List)
              .map((e) => deserialize<_i34amkqw.PatientCondition>(e))
              .toList()
          as T;
    }
    if (t == List<_ij2xcwyg.MedicalReport>) {
      return (data as List)
              .map((e) => deserialize<_ij2xcwyg.MedicalReport>(e))
              .toList()
          as T;
    }
    if (t == List<_im0xv5t3.ComparisonItem>) {
      return (data as List)
              .map((e) => deserialize<_im0xv5t3.ComparisonItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i7uknqwb.MedicalFinding>) {
      return (data as List)
              .map((e) => deserialize<_i7uknqwb.MedicalFinding>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_i5cmiq9d.SceneMarker>) {
      return (data as List)
              .map((e) => deserialize<_i5cmiq9d.SceneMarker>(e))
              .toList()
          as T;
    }
    if (t == List<_iuhrp527.TrendPoint>) {
      return (data as List)
              .map((e) => deserialize<_iuhrp527.TrendPoint>(e))
              .toList()
          as T;
    }
    if (t == List<_idrizhut.OrganTrend>) {
      return (data as List)
              .map((e) => deserialize<_idrizhut.OrganTrend>(e))
              .toList()
          as T;
    }
    if (t == List<_ilmdnv19.GuidanceMessage>) {
      return (data as List)
              .map((e) => deserialize<_ilmdnv19.GuidanceMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i2wn413f.ReportDetail>) {
      return (data as List)
              .map((e) => deserialize<_i2wn413f.ReportDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i9ny15s9.Patient>) {
      return (data as List)
              .map((e) => deserialize<_i9ny15s9.Patient>(e))
              .toList()
          as T;
    }
    if (t == List<_ikfqprxa.MedicalReport>) {
      return (data as List)
              .map((e) => deserialize<_ikfqprxa.MedicalReport>(e))
              .toList()
          as T;
    }
    if (t == List<_ictmb9kx.DemoReportItem>) {
      return (data as List)
              .map((e) => deserialize<_ictmb9kx.DemoReportItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iksp7rq0.FindingReview>) {
      return (data as List)
              .map((e) => deserialize<_iksp7rq0.FindingReview>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iyj5a4i4.BodyState => 'BodyState',
      _ij3minqe.ClinicalObservation => 'ClinicalObservation',
      _im0xv5t3.ComparisonItem => 'ComparisonItem',
      _ii1ntg11.DemoReportItem => 'DemoReportItem',
      _i3pf416q.DescriptorPoint => 'DescriptorPoint',
      _i09884od.FindingReview => 'FindingReview',
      _izw8z7ou.Greeting => 'Greeting',
      _iiyrwisq.GuidanceAnswer => 'GuidanceAnswer',
      _ivfjs9al.GuidanceCitation => 'GuidanceCitation',
      _irvtw2fc.GuidanceMessage => 'GuidanceMessage',
      _i7uknqwb.MedicalFinding => 'MedicalFinding',
      _ij2xcwyg.MedicalReport => 'MedicalReport',
      _iwhb2ofj.MediverseException => 'MediverseException',
      _ikpepa9l.OrganTrend => 'OrganTrend',
      _ius4lr2t.Patient => 'Patient',
      _i34amkqw.PatientCondition => 'PatientCondition',
      _io24adnk.PatientHistory => 'PatientHistory',
      _i0hjmjfd.PatientProfile => 'PatientProfile',
      _i6kg8s2y.ReportComparison => 'ReportComparison',
      _igx8r3v4.ReportDetail => 'ReportDetail',
      _io1az0a1.SceneContract => 'SceneContract',
      _iy12ewra.SceneLayer => 'SceneLayer',
      _i5cmiq9d.SceneMarker => 'SceneMarker',
      _iuhrp527.TrendPoint => 'TrendPoint',
      _ieaeh1j1.TrendSeries => 'TrendSeries',
      _iuig8n4i.UploadTarget => 'UploadTarget',
      _i7pvfv7g.VisualizationState => 'VisualizationState',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('mediverse.', '');
    }

    switch (data) {
      case _iyj5a4i4.BodyState():
        return 'BodyState';
      case _ij3minqe.ClinicalObservation():
        return 'ClinicalObservation';
      case _im0xv5t3.ComparisonItem():
        return 'ComparisonItem';
      case _ii1ntg11.DemoReportItem():
        return 'DemoReportItem';
      case _i3pf416q.DescriptorPoint():
        return 'DescriptorPoint';
      case _i09884od.FindingReview():
        return 'FindingReview';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iiyrwisq.GuidanceAnswer():
        return 'GuidanceAnswer';
      case _ivfjs9al.GuidanceCitation():
        return 'GuidanceCitation';
      case _irvtw2fc.GuidanceMessage():
        return 'GuidanceMessage';
      case _i7uknqwb.MedicalFinding():
        return 'MedicalFinding';
      case _ij2xcwyg.MedicalReport():
        return 'MedicalReport';
      case _iwhb2ofj.MediverseException():
        return 'MediverseException';
      case _ikpepa9l.OrganTrend():
        return 'OrganTrend';
      case _ius4lr2t.Patient():
        return 'Patient';
      case _i34amkqw.PatientCondition():
        return 'PatientCondition';
      case _io24adnk.PatientHistory():
        return 'PatientHistory';
      case _i0hjmjfd.PatientProfile():
        return 'PatientProfile';
      case _i6kg8s2y.ReportComparison():
        return 'ReportComparison';
      case _igx8r3v4.ReportDetail():
        return 'ReportDetail';
      case _io1az0a1.SceneContract():
        return 'SceneContract';
      case _iy12ewra.SceneLayer():
        return 'SceneLayer';
      case _i5cmiq9d.SceneMarker():
        return 'SceneMarker';
      case _iuhrp527.TrendPoint():
        return 'TrendPoint';
      case _ieaeh1j1.TrendSeries():
        return 'TrendSeries';
      case _iuig8n4i.UploadTarget():
        return 'UploadTarget';
      case _i7pvfv7g.VisualizationState():
        return 'VisualizationState';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'BodyState') {
      return deserialize<_iyj5a4i4.BodyState>(data['data']);
    }
    if (dataClassName == 'ClinicalObservation') {
      return deserialize<_ij3minqe.ClinicalObservation>(data['data']);
    }
    if (dataClassName == 'ComparisonItem') {
      return deserialize<_im0xv5t3.ComparisonItem>(data['data']);
    }
    if (dataClassName == 'DemoReportItem') {
      return deserialize<_ii1ntg11.DemoReportItem>(data['data']);
    }
    if (dataClassName == 'DescriptorPoint') {
      return deserialize<_i3pf416q.DescriptorPoint>(data['data']);
    }
    if (dataClassName == 'FindingReview') {
      return deserialize<_i09884od.FindingReview>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'GuidanceAnswer') {
      return deserialize<_iiyrwisq.GuidanceAnswer>(data['data']);
    }
    if (dataClassName == 'GuidanceCitation') {
      return deserialize<_ivfjs9al.GuidanceCitation>(data['data']);
    }
    if (dataClassName == 'GuidanceMessage') {
      return deserialize<_irvtw2fc.GuidanceMessage>(data['data']);
    }
    if (dataClassName == 'MedicalFinding') {
      return deserialize<_i7uknqwb.MedicalFinding>(data['data']);
    }
    if (dataClassName == 'MedicalReport') {
      return deserialize<_ij2xcwyg.MedicalReport>(data['data']);
    }
    if (dataClassName == 'MediverseException') {
      return deserialize<_iwhb2ofj.MediverseException>(data['data']);
    }
    if (dataClassName == 'OrganTrend') {
      return deserialize<_ikpepa9l.OrganTrend>(data['data']);
    }
    if (dataClassName == 'Patient') {
      return deserialize<_ius4lr2t.Patient>(data['data']);
    }
    if (dataClassName == 'PatientCondition') {
      return deserialize<_i34amkqw.PatientCondition>(data['data']);
    }
    if (dataClassName == 'PatientHistory') {
      return deserialize<_io24adnk.PatientHistory>(data['data']);
    }
    if (dataClassName == 'PatientProfile') {
      return deserialize<_i0hjmjfd.PatientProfile>(data['data']);
    }
    if (dataClassName == 'ReportComparison') {
      return deserialize<_i6kg8s2y.ReportComparison>(data['data']);
    }
    if (dataClassName == 'ReportDetail') {
      return deserialize<_igx8r3v4.ReportDetail>(data['data']);
    }
    if (dataClassName == 'SceneContract') {
      return deserialize<_io1az0a1.SceneContract>(data['data']);
    }
    if (dataClassName == 'SceneLayer') {
      return deserialize<_iy12ewra.SceneLayer>(data['data']);
    }
    if (dataClassName == 'SceneMarker') {
      return deserialize<_i5cmiq9d.SceneMarker>(data['data']);
    }
    if (dataClassName == 'TrendPoint') {
      return deserialize<_iuhrp527.TrendPoint>(data['data']);
    }
    if (dataClassName == 'TrendSeries') {
      return deserialize<_ieaeh1j1.TrendSeries>(data['data']);
    }
    if (dataClassName == 'UploadTarget') {
      return deserialize<_iuig8n4i.UploadTarget>(data['data']);
    }
    if (dataClassName == 'VisualizationState') {
      return deserialize<_i7pvfv7g.VisualizationState>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'mediverse';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
