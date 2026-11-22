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
import 'package:mediverse_server/src/generated/demo_report_item.dart'
    as _izt93jfq;
import 'package:mediverse_server/src/generated/finding_review.dart'
    as _ik7fudoj;
import 'package:mediverse_server/src/generated/guidance_message.dart'
    as _i8m1jyse;
import 'package:mediverse_server/src/generated/medical_report.dart'
    as _ipdiml36;
import 'package:mediverse_server/src/generated/organ_trend.dart' as _i75n2rkl;
import 'package:mediverse_server/src/generated/patient.dart' as _i7wsu5ms;
import 'package:mediverse_server/src/generated/report_detail.dart' as _ida14ap2;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_iyj5a4i4.BodyState>,
          _is.getType<_ij3minqe.ClinicalObservation>,
          _is.getType<_im0xv5t3.ComparisonItem>,
          _is.getType<_ii1ntg11.DemoReportItem>,
          _is.getType<_i3pf416q.DescriptorPoint>,
          _is.getType<_i09884od.FindingReview>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iiyrwisq.GuidanceAnswer>,
          _is.getType<_ivfjs9al.GuidanceCitation>,
          _is.getType<_irvtw2fc.GuidanceMessage>,
          _is.getType<_i7uknqwb.MedicalFinding>,
          _is.getType<_ij2xcwyg.MedicalReport>,
          _is.getType<_iwhb2ofj.MediverseException>,
          _is.getType<_ikpepa9l.OrganTrend>,
          _is.getType<_ius4lr2t.Patient>,
          _is.getType<_i34amkqw.PatientCondition>,
          _is.getType<_io24adnk.PatientHistory>,
          _is.getType<_i0hjmjfd.PatientProfile>,
          _is.getType<_i6kg8s2y.ReportComparison>,
          _is.getType<_igx8r3v4.ReportDetail>,
          _is.getType<_io1az0a1.SceneContract>,
          _is.getType<_iy12ewra.SceneLayer>,
          _is.getType<_i5cmiq9d.SceneMarker>,
          _is.getType<_iuhrp527.TrendPoint>,
          _is.getType<_ieaeh1j1.TrendSeries>,
          _is.getType<_iuig8n4i.UploadTarget>,
          _is.getType<_i7pvfv7g.VisualizationState>,
          _is.getType<_iyj5a4i4.BodyState?>,
          _is.getType<_ij3minqe.ClinicalObservation?>,
          _is.getType<_im0xv5t3.ComparisonItem?>,
          _is.getType<_ii1ntg11.DemoReportItem?>,
          _is.getType<_i3pf416q.DescriptorPoint?>,
          _is.getType<_i09884od.FindingReview?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iiyrwisq.GuidanceAnswer?>,
          _is.getType<_ivfjs9al.GuidanceCitation?>,
          _is.getType<_irvtw2fc.GuidanceMessage?>,
          _is.getType<_i7uknqwb.MedicalFinding?>,
          _is.getType<_ij2xcwyg.MedicalReport?>,
          _is.getType<_iwhb2ofj.MediverseException?>,
          _is.getType<_ikpepa9l.OrganTrend?>,
          _is.getType<_ius4lr2t.Patient?>,
          _is.getType<_i34amkqw.PatientCondition?>,
          _is.getType<_io24adnk.PatientHistory?>,
          _is.getType<_i0hjmjfd.PatientProfile?>,
          _is.getType<_i6kg8s2y.ReportComparison?>,
          _is.getType<_igx8r3v4.ReportDetail?>,
          _is.getType<_io1az0a1.SceneContract?>,
          _is.getType<_iy12ewra.SceneLayer?>,
          _is.getType<_i5cmiq9d.SceneMarker?>,
          _is.getType<_iuhrp527.TrendPoint?>,
          _is.getType<_ieaeh1j1.TrendSeries?>,
          _is.getType<_iuig8n4i.UploadTarget?>,
          _is.getType<_i7pvfv7g.VisualizationState?>,
          _is.getType<List<_iy12ewra.SceneLayer>>,
          _is.getType<List<String>>,
          _is.getType<List<_ivfjs9al.GuidanceCitation>>,
          _is.getType<List<String>?>,
          _is.getType<List<_ieaeh1j1.TrendSeries>>,
          _is.getType<List<_i3pf416q.DescriptorPoint>>,
          _is.getType<List<_ij3minqe.ClinicalObservation>>,
          _is.getType<List<_i34amkqw.PatientCondition>>,
          _is.getType<List<_ij2xcwyg.MedicalReport>>,
          _is.getType<List<_im0xv5t3.ComparisonItem>>,
          _is.getType<List<_i7uknqwb.MedicalFinding>>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_i5cmiq9d.SceneMarker>>,
          _is.getType<List<_iuhrp527.TrendPoint>>,
          _is.getType<List<_i75n2rkl.OrganTrend>>,
          _is.getType<List<_i8m1jyse.GuidanceMessage>>,
          _is.getType<List<_ida14ap2.ReportDetail>>,
          _is.getType<List<_i7wsu5ms.Patient>>,
          _is.getType<List<_ipdiml36.MedicalReport>>,
          _is.getType<List<_izt93jfq.DemoReportItem>>,
          _is.getType<List<_ik7fudoj.FindingReview>>,
        ],
        modules: const [_isp.Protocol.new],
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'clinical_observation',
      dartName: 'ClinicalObservation',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'observedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'codeSystem',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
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
          name: 'valueNumeric',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'valueText',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'encounterId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'encounterClass',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'encounterDescription',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'clinical_observation_fk_0',
          columns: ['patientId'],
          referenceTable: 'patient',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'clinical_observation_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'observedAt',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'clinical_observation_patient_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'guidance_message',
      dartName: 'GuidanceMessage',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'findingKeys',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'guidance_message_fk_0',
          columns: ['reportId'],
          referenceTable: 'medical_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'guidance_message_owner_report_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'medical_finding',
      dartName: 'MedicalFinding',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'findingKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organ',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'findingCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'diagnosticStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'laterality',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'siteDescription',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reportedGrade',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reportedStage',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'measurementName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'valueNumeric',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'valueText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'unit',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'referenceRange',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'method',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceQuote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidencePage',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'organPart',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'quoteVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'reviewStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'editedFields',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
        _isp.ColumnDefinition(
          name: 'warnings',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<String>?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'medical_finding_fk_0',
          columns: ['reportId'],
          referenceTable: 'medical_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'medical_report',
      dartName: 'MedicalReport',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fixtureKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reportType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reportDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'reportDateStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'uploadedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'storagePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mimeType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'fileSizeBytes',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'sha256',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'processingStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'extractionAdapter',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'extractionVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isSynthetic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'consentVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'medical_report_fk_0',
          columns: ['patientId'],
          referenceTable: 'patient',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'medical_report_owner_date_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'medical_report_fixture_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'fixtureKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient',
      dartName: 'Patient',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'syntheaId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'birthDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'deathDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'gender',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dataSource',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isSynthetic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'importedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_synthea_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'syntheaId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'patient_owner_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ownerId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient_condition',
      dartName: 'PatientCondition',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'startDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'stopDate',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'codeSystem',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'code',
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
          name: 'encounterId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'patient_condition_fk_0',
          columns: ['patientId'],
          referenceTable: 'patient',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_condition_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'startDate',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'code',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient_profile',
      dartName: 'PatientProfile',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'heightCm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'weightKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'bloodGroup',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'conditions',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'allergies',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'patient_profile_fk_0',
          columns: ['patientId'],
          referenceTable: 'patient',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_profile_patient_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'visualization_state',
      dartName: 'VisualizationState',
      schema: 'public',
      module: 'mediverse',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'reportId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sceneId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'schemaVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'organ',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'parametersJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'evidenceFindingIds',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'labels',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'warnings',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'illustrative',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'visualization_state_fk_0',
          columns: ['reportId'],
          referenceTable: 'medical_report',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'visualization_state_report_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'reportId',
            ),
          ],
          type: 'btree',
          isUnique: true,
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
    if (t == _is.getType<_iyj5a4i4.BodyState?>()) {
      return (data != null ? _iyj5a4i4.BodyState.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij3minqe.ClinicalObservation?>()) {
      return (data != null
              ? _ij3minqe.ClinicalObservation.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_im0xv5t3.ComparisonItem?>()) {
      return (data != null ? _im0xv5t3.ComparisonItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ii1ntg11.DemoReportItem?>()) {
      return (data != null ? _ii1ntg11.DemoReportItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3pf416q.DescriptorPoint?>()) {
      return (data != null ? _i3pf416q.DescriptorPoint.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i09884od.FindingReview?>()) {
      return (data != null ? _i09884od.FindingReview.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iiyrwisq.GuidanceAnswer?>()) {
      return (data != null ? _iiyrwisq.GuidanceAnswer.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivfjs9al.GuidanceCitation?>()) {
      return (data != null ? _ivfjs9al.GuidanceCitation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irvtw2fc.GuidanceMessage?>()) {
      return (data != null ? _irvtw2fc.GuidanceMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7uknqwb.MedicalFinding?>()) {
      return (data != null ? _i7uknqwb.MedicalFinding.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij2xcwyg.MedicalReport?>()) {
      return (data != null ? _ij2xcwyg.MedicalReport.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iwhb2ofj.MediverseException?>()) {
      return (data != null ? _iwhb2ofj.MediverseException.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikpepa9l.OrganTrend?>()) {
      return (data != null ? _ikpepa9l.OrganTrend.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ius4lr2t.Patient?>()) {
      return (data != null ? _ius4lr2t.Patient.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i34amkqw.PatientCondition?>()) {
      return (data != null ? _i34amkqw.PatientCondition.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io24adnk.PatientHistory?>()) {
      return (data != null ? _io24adnk.PatientHistory.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0hjmjfd.PatientProfile?>()) {
      return (data != null ? _i0hjmjfd.PatientProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6kg8s2y.ReportComparison?>()) {
      return (data != null ? _i6kg8s2y.ReportComparison.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_igx8r3v4.ReportDetail?>()) {
      return (data != null ? _igx8r3v4.ReportDetail.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_io1az0a1.SceneContract?>()) {
      return (data != null ? _io1az0a1.SceneContract.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iy12ewra.SceneLayer?>()) {
      return (data != null ? _iy12ewra.SceneLayer.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5cmiq9d.SceneMarker?>()) {
      return (data != null ? _i5cmiq9d.SceneMarker.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuhrp527.TrendPoint?>()) {
      return (data != null ? _iuhrp527.TrendPoint.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ieaeh1j1.TrendSeries?>()) {
      return (data != null ? _ieaeh1j1.TrendSeries.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iuig8n4i.UploadTarget?>()) {
      return (data != null ? _iuig8n4i.UploadTarget.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i7pvfv7g.VisualizationState?>()) {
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
    if (t == _is.getType<List<String>?>()) {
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
    if (t == List<_i75n2rkl.OrganTrend>) {
      return (data as List)
              .map((e) => deserialize<_i75n2rkl.OrganTrend>(e))
              .toList()
          as T;
    }
    if (t == List<_i8m1jyse.GuidanceMessage>) {
      return (data as List)
              .map((e) => deserialize<_i8m1jyse.GuidanceMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_ida14ap2.ReportDetail>) {
      return (data as List)
              .map((e) => deserialize<_ida14ap2.ReportDetail>(e))
              .toList()
          as T;
    }
    if (t == List<_i7wsu5ms.Patient>) {
      return (data as List)
              .map((e) => deserialize<_i7wsu5ms.Patient>(e))
              .toList()
          as T;
    }
    if (t == List<_ipdiml36.MedicalReport>) {
      return (data as List)
              .map((e) => deserialize<_ipdiml36.MedicalReport>(e))
              .toList()
          as T;
    }
    if (t == List<_izt93jfq.DemoReportItem>) {
      return (data as List)
              .map((e) => deserialize<_izt93jfq.DemoReportItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ik7fudoj.FindingReview>) {
      return (data as List)
              .map((e) => deserialize<_ik7fudoj.FindingReview>(e))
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
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ij3minqe.ClinicalObservation:
        return _ij3minqe.ClinicalObservation.t;
      case _irvtw2fc.GuidanceMessage:
        return _irvtw2fc.GuidanceMessage.t;
      case _i7uknqwb.MedicalFinding:
        return _i7uknqwb.MedicalFinding.t;
      case _ij2xcwyg.MedicalReport:
        return _ij2xcwyg.MedicalReport.t;
      case _ius4lr2t.Patient:
        return _ius4lr2t.Patient.t;
      case _i34amkqw.PatientCondition:
        return _i34amkqw.PatientCondition.t;
      case _i0hjmjfd.PatientProfile:
        return _i0hjmjfd.PatientProfile.t;
      case _i7pvfv7g.VisualizationState:
        return _i7pvfv7g.VisualizationState.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
