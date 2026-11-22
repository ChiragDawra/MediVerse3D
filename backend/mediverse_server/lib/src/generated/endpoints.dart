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
import 'package:mediverse_server/src/generated/finding_review.dart'
    as _ik7fudoj;
import 'package:mediverse_server/src/generated/patient_profile.dart'
    as _ild8pvz7;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/body_endpoint.dart' as _iiefhjza;
import '../endpoints/guidance_endpoint.dart' as _i5o6q0z1;
import '../endpoints/history_endpoint.dart' as _inbipg11;
import '../endpoints/patient_endpoint.dart' as _iq9ib001;
import '../endpoints/profile_endpoint.dart' as _i2cx2pww;
import '../endpoints/report_endpoint.dart' as _i90z2r7i;
import '../endpoints/scene_endpoint.dart' as _imyfe8nm;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'body': _iiefhjza.BodyEndpoint()
        ..initialize(
          server,
          'body',
          null,
        ),
      'guidance': _i5o6q0z1.GuidanceEndpoint()
        ..initialize(
          server,
          'guidance',
          null,
        ),
      'history': _inbipg11.HistoryEndpoint()
        ..initialize(
          server,
          'history',
          null,
        ),
      'patient': _iq9ib001.PatientEndpoint()
        ..initialize(
          server,
          'patient',
          null,
        ),
      'profile': _i2cx2pww.ProfileEndpoint()
        ..initialize(
          server,
          'profile',
          null,
        ),
      'report': _i90z2r7i.ReportEndpoint()
        ..initialize(
          server,
          'report',
          null,
        ),
      'scene': _imyfe8nm.SceneEndpoint()
        ..initialize(
          server,
          'scene',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['body'] = _is.EndpointConnector(
      name: 'body',
      endpoint: endpoints['body']!,
      methodConnectors: {
        'getBodyState': _is.MethodConnector(
          name: 'getBodyState',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['body'] as _iiefhjza.BodyEndpoint).getBodyState(
                    session,
                    params['patientId'],
                  ),
        ),
        'getOrganTrends': _is.MethodConnector(
          name: 'getOrganTrends',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['body'] as _iiefhjza.BodyEndpoint).getOrganTrends(
                    session,
                    params['patientId'],
                  ),
        ),
      },
    );
    connectors['guidance'] = _is.EndpointConnector(
      name: 'guidance',
      endpoint: endpoints['guidance']!,
      methodConnectors: {
        'askAboutReport': _is.MethodConnector(
          name: 'askAboutReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'question': _is.ParameterDescription(
              name: 'question',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _i5o6q0z1.GuidanceEndpoint)
                  .askAboutReport(
                    session,
                    params['reportId'],
                    params['question'],
                  ),
        ),
        'getConversation': _is.MethodConnector(
          name: 'getConversation',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['guidance'] as _i5o6q0z1.GuidanceEndpoint)
                  .getConversation(
                    session,
                    params['reportId'],
                  ),
        ),
      },
    );
    connectors['history'] = _is.EndpointConnector(
      name: 'history',
      endpoint: endpoints['history']!,
      methodConnectors: {
        'getTimeline': _is.MethodConnector(
          name: 'getTimeline',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['history'] as _inbipg11.HistoryEndpoint)
                  .getTimeline(
                    session,
                    params['patientId'],
                  ),
        ),
        'compareReports': _is.MethodConnector(
          name: 'compareReports',
          params: {
            'reportIdA': _is.ParameterDescription(
              name: 'reportIdA',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reportIdB': _is.ParameterDescription(
              name: 'reportIdB',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['history'] as _inbipg11.HistoryEndpoint)
                  .compareReports(
                    session,
                    params['reportIdA'],
                    params['reportIdB'],
                  ),
        ),
      },
    );
    connectors['patient'] = _is.EndpointConnector(
      name: 'patient',
      endpoint: endpoints['patient']!,
      methodConnectors: {
        'listPatients': _is.MethodConnector(
          name: 'listPatients',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['patient'] as _iq9ib001.PatientEndpoint)
                  .listPatients(session),
        ),
        'getPatientHistory': _is.MethodConnector(
          name: 'getPatientHistory',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['patient'] as _iq9ib001.PatientEndpoint)
                  .getPatientHistory(
                    session,
                    params['patientId'],
                  ),
        ),
      },
    );
    connectors['profile'] = _is.EndpointConnector(
      name: 'profile',
      endpoint: endpoints['profile']!,
      methodConnectors: {
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .getProfile(
                    session,
                    params['patientId'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'profile': _is.ParameterDescription(
              name: 'profile',
              type: _is.getType<_ild8pvz7.PatientProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['profile'] as _i2cx2pww.ProfileEndpoint)
                  .updateProfile(
                    session,
                    params['profile'],
                  ),
        ),
      },
    );
    connectors['report'] = _is.EndpointConnector(
      name: 'report',
      endpoint: endpoints['report']!,
      methodConnectors: {
        'loadDemoReports': _is.MethodConnector(
          name: 'loadDemoReports',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .loadDemoReports(
                    session,
                    params['patientId'],
                  ),
        ),
        'listReports': _is.MethodConnector(
          name: 'listReports',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i90z2r7i.ReportEndpoint).listReports(
                    session,
                    params['patientId'],
                  ),
        ),
        'getReport': _is.MethodConnector(
          name: 'getReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['report'] as _i90z2r7i.ReportEndpoint).getReport(
                    session,
                    params['reportId'],
                  ),
        ),
        'listDemoLibrary': _is.MethodConnector(
          name: 'listDemoLibrary',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .listDemoLibrary(
                    session,
                    params['patientId'],
                  ),
        ),
        'addDemoReport': _is.MethodConnector(
          name: 'addDemoReport',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fixtureKey': _is.ParameterDescription(
              name: 'fixtureKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .addDemoReport(
                    session,
                    params['patientId'],
                    params['fixtureKey'],
                  ),
        ),
        'resetDemoLibrary': _is.MethodConnector(
          name: 'resetDemoLibrary',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .resetDemoLibrary(
                    session,
                    params['patientId'],
                  ),
        ),
        'createUploadTarget': _is.MethodConnector(
          name: 'createUploadTarget',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'sizeBytes': _is.ParameterDescription(
              name: 'sizeBytes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .createUploadTarget(
                    session,
                    params['patientId'],
                    params['mimeType'],
                    params['sizeBytes'],
                  ),
        ),
        'finalizeUpload': _is.MethodConnector(
          name: 'finalizeUpload',
          params: {
            'patientId': _is.ParameterDescription(
              name: 'patientId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'storagePath': _is.ParameterDescription(
              name: 'storagePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'mimeType': _is.ParameterDescription(
              name: 'mimeType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reportDate': _is.ParameterDescription(
              name: 'reportDate',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
            'consentVersion': _is.ParameterDescription(
              name: 'consentVersion',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .finalizeUpload(
                    session,
                    params['patientId'],
                    params['storagePath'],
                    params['mimeType'],
                    params['reportDate'],
                    params['consentVersion'],
                  ),
        ),
        'analyzeReport': _is.MethodConnector(
          name: 'analyzeReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .analyzeReport(
                    session,
                    params['reportId'],
                  ),
        ),
        'reviewFindings': _is.MethodConnector(
          name: 'reviewFindings',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reviews': _is.ParameterDescription(
              name: 'reviews',
              type: _is.getType<List<_ik7fudoj.FindingReview>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .reviewFindings(
                    session,
                    params['reportId'],
                    params['reviews'],
                  ),
        ),
        'deleteReport': _is.MethodConnector(
          name: 'deleteReport',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['report'] as _i90z2r7i.ReportEndpoint)
                  .deleteReport(
                    session,
                    params['reportId'],
                  ),
        ),
      },
    );
    connectors['scene'] = _is.EndpointConnector(
      name: 'scene',
      endpoint: endpoints['scene']!,
      methodConnectors: {
        'getSceneConfig': _is.MethodConnector(
          name: 'getSceneConfig',
          params: {
            'reportId': _is.ParameterDescription(
              name: 'reportId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['scene'] as _imyfe8nm.SceneEndpoint)
                  .getSceneConfig(
                    session,
                    params['reportId'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
