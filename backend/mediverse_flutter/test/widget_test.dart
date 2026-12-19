import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mediverse/ui/shell.dart';
import 'package:mediverse/ui/state.dart';
import 'package:mediverse_client/mediverse_client.dart';

const _disclaimer = 'Illustrative anatomy — not a patient-specific reconstruction.';

SceneLayer _layer(int reportId, DateTime date, String sceneId, {List<SceneMarker> markers = const []}) => SceneLayer(
  reportId: reportId,
  reportDate: date,
  reportDateStatus: 'reported',
  reportType: 'ultrasound',
  title: 'Abdominal ultrasound',
  role: 'past',
  ageIndex: 0,
  sceneId: sceneId,
  organ: 'liver',
  parameters: {'reportedGrade': 'II'},
  labels: const [],
  warnings: const [],
  markers: markers,
);

final _marker = SceneMarker(
  findingId: 31,
  findingKey: 'f1',
  findingCode: 'hepatic_steatosis',
  label: 'Grade II fatty infiltration',
  organPart: 'liver',
  kind: 'surface',
  diagnosticStatus: 'reported',
  quote: 'Impression: Grade II fatty infiltration of liver.',
);

final _bodyState = BodyState(
  patientId: 7,
  pendingReviewCount: 0,
  disclaimer: _disclaimer,
  layers: [
    _layer(1, DateTime.utc(2024, 6, 18), 'LIVER_STEATOSIS_EDUCATIONAL'),
    _layer(2, DateTime.utc(2025, 1, 27), 'LIVER_NEUTRAL'),
    _layer(3, DateTime.utc(2025, 7, 14), 'LIVER_STEATOSIS_EDUCATIONAL', markers: [_marker]),
  ],
);

final _patient = Patient(
  id: 7,
  ownerId: 'demo-user',
  syntheaId: 'GEN-0002',
  displayName: 'Rohan Iyer',
  dataSource: 'generated',
  isSynthetic: true,
  importedAt: DateTime.utc(2026, 11, 22),
);

final _trends = [
  OrganTrend(organ: 'body', reportCount: 0, series: const [], descriptors: const []),
  OrganTrend(
    organ: 'heart',
    reportCount: 2,
    lastReportDate: DateTime.utc(2025, 1, 27),
    // No LVEF reported: the card must fall back to the first reported series.
    series: [
      TrendSeries(
        code: 'ldl',
        label: 'LDL cholesterol',
        unit: 'mg/dL',
        refLow: 0,
        refHigh: 99,
        points: [
          TrendPoint(date: DateTime.utc(2023, 2, 10), value: 121, reportId: 1),
          TrendPoint(date: DateTime.utc(2025, 1, 27), value: 128, reportId: 2),
        ],
      ),
    ],
    descriptors: const [],
  ),
  OrganTrend(organ: 'liver', reportCount: 3, series: const [], descriptors: const []),
];

void main() {
  group('viewerStateJson', () {
    test('timeline cutoff drops later layers and makes the last shown one current', () {
      final json = viewerStateJson(_bodyState, mode: 'liver', filters: const ViewerFilters(), cutoff: 1);
      final layers = json['layers']! as List;
      expect(layers, hasLength(2));
      expect((layers[0] as Map)['role'], 'past');
      expect((layers[0] as Map)['ageIndex'], 1);
      expect((layers[1] as Map)['role'], 'current');
      expect((layers[1] as Map)['ageIndex'], 0);
      expect(json['disclaimer'], _disclaimer);
    });

    test('payload for the iframe carries no quotes or identifiers', () {
      final json = viewerStateJson(_bodyState, mode: 'body', filters: const ViewerFilters(systems: {'digestive'}), focusFindingId: 31);
      final text = json.toString();
      expect(text, isNot(contains('Impression:')));
      expect(text, isNot(contains('reportId')));
      expect(text, isNot(contains('patientId')));
      expect(json['focusFindingId'], 31);
      expect((json['filters']! as Map)['systems'], {'digestive': true});
      final marker = ((json['layers']! as List).last as Map)['markers'] as List;
      expect((marker.single as Map).keys, isNot(contains('quote')));
    });
  });

  testWidgets('shell shows tabs, organ cards and the demo report library', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Never called in this test; the sheet only needs an instance.
          clientProvider.overrideWithValue(Client('http://localhost:8180/')),
          patientsProvider.overrideWith((ref) async => [_patient]),
          bodyStateProvider.overrideWith((ref, id) async => _bodyState),
          trendsProvider.overrideWith((ref, id) async => _trends),
          timelineProvider.overrideWith((ref, id) async => const <ReportDetail>[]),
          demoLibraryProvider.overrideWith(
            (ref, id) async => [
              DemoReportItem(
                fixtureKey: 'hero2_echo_2025',
                title: 'Echocardiogram (synthetic demo)',
                reportType: 'echocardiogram',
                reportDate: DateTime.utc(2026, 3, 2),
                added: false,
              ),
            ],
          ),
        ],
        child: MaterialApp(theme: ThemeData.dark(useMaterial3: true), home: const HomeShell()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('Rohan Iyer'), findsOneWidget);
    expect(find.text('Records'), findsOneWidget);
    expect(find.text('Assistant'), findsOneWidget);
    expect(find.text('All 3 reports'), findsOneWidget);
    expect(find.textContaining('LDL cholesterol'), findsOneWidget, reason: 'heart card falls back to the reported series');
    expect(find.text('The 3D viewer runs in the web app.'), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-report')));
    await tester.pumpAndSettle();
    expect(find.text('Demo report library'), findsOneWidget);
    expect(find.text('Echocardiogram (synthetic demo)'), findsOneWidget);
    expect(find.text('Pre-labelled demo extraction (no AI)'), findsOneWidget);
  });

  testWidgets('phone width (375 px): app bar and assistant fit without overflow', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          clientProvider.overrideWithValue(Client('http://localhost:8180/')),
          patientsProvider.overrideWith((ref) async => [_patient]),
          bodyStateProvider.overrideWith((ref, id) async => _bodyState),
          trendsProvider.overrideWith((ref, id) async => _trends),
          timelineProvider.overrideWith((ref, id) async => const <ReportDetail>[]),
          demoLibraryProvider.overrideWith((ref, id) async => const <DemoReportItem>[]),
        ],
        child: MaterialApp(theme: ThemeData.dark(useMaterial3: true), home: const HomeShell()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    // Icon-only mode switch on phones.
    expect(find.byKey(const Key('mode-switch')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('mode-switch')), matching: find.text('Heart')), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Assistant'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Ask what a term in your report means.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
