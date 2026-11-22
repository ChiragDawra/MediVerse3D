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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:mediverse_client/src/protocol/body_state.dart' as _ik2q4zdm;
import 'package:mediverse_client/src/protocol/demo_report_item.dart'
    as _ictmb9kx;
import 'package:mediverse_client/src/protocol/finding_review.dart' as _iksp7rq0;
import 'package:mediverse_client/src/protocol/greetings/greeting.dart'
    as _i0mnmnlo;
import 'package:mediverse_client/src/protocol/guidance_answer.dart'
    as _ivuoa7wm;
import 'package:mediverse_client/src/protocol/guidance_message.dart'
    as _ilmdnv19;
import 'package:mediverse_client/src/protocol/medical_report.dart' as _ikfqprxa;
import 'package:mediverse_client/src/protocol/organ_trend.dart' as _idrizhut;
import 'package:mediverse_client/src/protocol/patient.dart' as _i9ny15s9;
import 'package:mediverse_client/src/protocol/patient_history.dart'
    as _i5c6whvx;
import 'package:mediverse_client/src/protocol/patient_profile.dart'
    as _it8jg42b;
import 'package:mediverse_client/src/protocol/report_comparison.dart'
    as _idahhwe2;
import 'package:mediverse_client/src/protocol/report_detail.dart' as _i2wn413f;
import 'package:mediverse_client/src/protocol/scene_contract.dart' as _iyito3gh;
import 'package:mediverse_client/src/protocol/upload_target.dart' as _iyws3hf3;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Layered body state (all reviewed reports; past vs current) and organ
/// measurement trends for the Body tab.
/// {@category Endpoint}
class EndpointBody extends _isc.EndpointRef {
  EndpointBody(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'body';

  _ida.Future<_ik2q4zdm.BodyState> getBodyState(int patientId) =>
      caller.callServerEndpoint<_ik2q4zdm.BodyState>(
        'body',
        'getBodyState',
        {'patientId': patientId},
      );

  _ida.Future<List<_idrizhut.OrganTrend>> getOrganTrends(int patientId) =>
      caller.callServerEndpoint<List<_idrizhut.OrganTrend>>(
        'body',
        'getOrganTrends',
        {'patientId': patientId},
      );
}

/// Grounded educational explainer (PRD F4). Uses only the caller's selected
/// report, its reviewed findings and the previous comparable report.
/// {@category Endpoint}
class EndpointGuidance extends _isc.EndpointRef {
  EndpointGuidance(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'guidance';

  _ida.Future<_ivuoa7wm.GuidanceAnswer> askAboutReport(
    int reportId,
    String question,
  ) => caller.callServerEndpoint<_ivuoa7wm.GuidanceAnswer>(
    'guidance',
    'askAboutReport',
    {
      'reportId': reportId,
      'question': question,
    },
  );

  /// Previous turns for a report (oldest first).
  _ida.Future<List<_ilmdnv19.GuidanceMessage>> getConversation(int reportId) =>
      caller.callServerEndpoint<List<_ilmdnv19.GuidanceMessage>>(
        'guidance',
        'getConversation',
        {'reportId': reportId},
      );
}

/// Report timeline and compatible-only comparison (PRD F3, section 15).
/// {@category Endpoint}
class EndpointHistory extends _isc.EndpointRef {
  EndpointHistory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'history';

  /// Reports sorted by clinical report date; reports without a stated date
  /// sort by upload date (and are labeled as such in the UI).
  _ida.Future<List<_i2wn413f.ReportDetail>> getTimeline(int patientId) =>
      caller.callServerEndpoint<List<_i2wn413f.ReportDetail>>(
        'history',
        'getTimeline',
        {'patientId': patientId},
      );

  /// Compares two reports of the same patient, older first.
  _ida.Future<_idahhwe2.ReportComparison> compareReports(
    int reportIdA,
    int reportIdB,
  ) => caller.callServerEndpoint<_idahhwe2.ReportComparison>(
    'history',
    'compareReports',
    {
      'reportIdA': reportIdA,
      'reportIdB': reportIdB,
    },
  );
}

/// Patient profile and chronological observation history.
/// {@category Endpoint}
class EndpointPatient extends _isc.EndpointRef {
  EndpointPatient(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'patient';

  /// Patients owned by the caller.
  _ida.Future<List<_i9ny15s9.Patient>> listPatients() =>
      caller.callServerEndpoint<List<_i9ny15s9.Patient>>(
        'patient',
        'listPatients',
        {},
      );

  /// Profile + observations (oldest first) + conditions + reports.
  _ida.Future<_i5c6whvx.PatientHistory> getPatientHistory(int patientId) =>
      caller.callServerEndpoint<_i5c6whvx.PatientHistory>(
        'patient',
        'getPatientHistory',
        {'patientId': patientId},
      );
}

/// Personal details and measurements (profile sheet). Never alters 3D anatomy.
/// {@category Endpoint}
class EndpointProfile extends _isc.EndpointRef {
  EndpointProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'profile';

  _ida.Future<_it8jg42b.PatientProfile> getProfile(int patientId) =>
      caller.callServerEndpoint<_it8jg42b.PatientProfile>(
        'profile',
        'getProfile',
        {'patientId': patientId},
      );

  _ida.Future<_it8jg42b.PatientProfile> updateProfile(
    _it8jg42b.PatientProfile profile,
  ) => caller.callServerEndpoint<_it8jg42b.PatientProfile>(
    'profile',
    'updateProfile',
    {'profile': profile},
  );
}

/// Report ingestion, extraction drafts and user review (PRD F1, section 14).
/// {@category Endpoint}
class EndpointReport extends _isc.EndpointRef {
  EndpointReport(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'report';

  /// Creates (idempotently) the synthetic demo reports assigned to a patient.
  _ida.Future<List<_i2wn413f.ReportDetail>> loadDemoReports(int patientId) =>
      caller.callServerEndpoint<List<_i2wn413f.ReportDetail>>(
        'report',
        'loadDemoReports',
        {'patientId': patientId},
      );

  _ida.Future<List<_ikfqprxa.MedicalReport>> listReports(int patientId) =>
      caller.callServerEndpoint<List<_ikfqprxa.MedicalReport>>(
        'report',
        'listReports',
        {'patientId': patientId},
      );

  _ida.Future<_i2wn413f.ReportDetail> getReport(int reportId) =>
      caller.callServerEndpoint<_i2wn413f.ReportDetail>(
        'report',
        'getReport',
        {'reportId': reportId},
      );

  /// Pre-generated synthetic reports that can be added live (demo).
  _ida.Future<List<_ictmb9kx.DemoReportItem>> listDemoLibrary(int patientId) =>
      caller.callServerEndpoint<List<_ictmb9kx.DemoReportItem>>(
        'report',
        'listDemoLibrary',
        {'patientId': patientId},
      );

  /// Adds a demo-library report as a draft for review.
  _ida.Future<_i2wn413f.ReportDetail> addDemoReport(
    int patientId,
    String fixtureKey,
  ) => caller.callServerEndpoint<_i2wn413f.ReportDetail>(
    'report',
    'addDemoReport',
    {
      'patientId': patientId,
      'fixtureKey': fixtureKey,
    },
  );

  /// Demo only: removes the demo-library reports added for a synthetic
  /// patient (owner-checked) so the live demo can be run again.
  _ida.Future<int> resetDemoLibrary(int patientId) =>
      caller.callServerEndpoint<int>(
        'report',
        'resetDemoLibrary',
        {'patientId': patientId},
      );

  /// Step 1 of upload: validate type/size and get a private upload target.
  _ida.Future<_iyws3hf3.UploadTarget> createUploadTarget(
    int patientId,
    String mimeType,
    int sizeBytes,
  ) => caller.callServerEndpoint<_iyws3hf3.UploadTarget>(
    'report',
    'createUploadTarget',
    {
      'patientId': patientId,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
    },
  );

  /// Step 2: verify the upload and record the report (status `uploaded`).
  /// [reportDate] is the clinical date written on the report, if known.
  _ida.Future<_ikfqprxa.MedicalReport> finalizeUpload(
    int patientId,
    String storagePath,
    String mimeType,
    DateTime? reportDate,
    String consentVersion,
  ) => caller.callServerEndpoint<_ikfqprxa.MedicalReport>(
    'report',
    'finalizeUpload',
    {
      'patientId': patientId,
      'storagePath': storagePath,
      'mimeType': mimeType,
      'reportDate': reportDate,
      'consentVersion': consentVersion,
    },
  );

  /// Step 3: run extraction + validation; result is a draft for review.
  _ida.Future<_i2wn413f.ReportDetail> analyzeReport(int reportId) =>
      caller.callServerEndpoint<_i2wn413f.ReportDetail>(
        'report',
        'analyzeReport',
        {'reportId': reportId},
      );

  /// Applies explicit user review decisions to draft findings.
  _ida.Future<_i2wn413f.ReportDetail> reviewFindings(
    int reportId,
    List<_iksp7rq0.FindingReview> reviews,
  ) => caller.callServerEndpoint<_i2wn413f.ReportDetail>(
    'report',
    'reviewFindings',
    {
      'reportId': reportId,
      'reviews': reviews,
    },
  );

  /// Deletes a report, its findings, scene state and stored file.
  _ida.Future<bool> deleteReport(int reportId) =>
      caller.callServerEndpoint<bool>(
        'report',
        'deleteReport',
        {'reportId': reportId},
      );
}

/// Converts reviewed findings into an allowlisted scene contract v1.
/// {@category Endpoint}
class EndpointScene extends _isc.EndpointRef {
  EndpointScene(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'scene';

  _ida.Future<_iyito3gh.SceneContract> getSceneConfig(int reportId) =>
      caller.callServerEndpoint<_iyito3gh.SceneContract>(
        'scene',
        'getSceneConfig',
        {'reportId': reportId},
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i0mnmnlo.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i0mnmnlo.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    body = EndpointBody(this);
    guidance = EndpointGuidance(this);
    history = EndpointHistory(this);
    patient = EndpointPatient(this);
    profile = EndpointProfile(this);
    report = EndpointReport(this);
    scene = EndpointScene(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointBody body;

  late final EndpointGuidance guidance;

  late final EndpointHistory history;

  late final EndpointPatient patient;

  late final EndpointProfile profile;

  late final EndpointReport report;

  late final EndpointScene scene;

  late final EndpointGreeting greeting;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'body': body,
    'guidance': guidance,
    'history': history,
    'patient': patient,
    'profile': profile,
    'report': report,
    'scene': scene,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
