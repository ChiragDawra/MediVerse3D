import 'package:mediverse_server/src/generated/protocol.dart';
import 'package:mediverse_server/src/services/dataset_seeder.dart';
import 'package:mediverse_server/src/services/synthea_seeder.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given the Synthea subset is seeded', (
    sessionBuilder,
    endpoints,
  ) {
    final alice = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'demo-user',
        {},
      ),
    );
    final guest = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        'demo-guest',
        {},
      ),
    );

    setUp(() async {
      await SyntheaSeeder().seed(sessionBuilder.build());
    });

    Future<Patient> patient(String prefix) async =>
        (await Patient.db.findFirstRow(
          sessionBuilder.build(),
          where: (t) => t.displayName.like('$prefix%'),
        ))!;

    Future<Map<String?, ReportDetail>> confirmAll(Patient p) async {
      final loaded = await endpoints.report.loadDemoReports(alice, p.id!);
      final out = <String?, ReportDetail>{};
      for (final d in loaded) {
        final r = await endpoints.report.reviewFindings(alice, d.report.id!, [
          for (final f in d.findings)
            FindingReview(findingId: f.id!, action: 'confirm'),
        ]);
        out[r.report.fixtureKey] = r;
      }
      return out;
    }

    test('seeding is idempotent', () async {
      final session = sessionBuilder.build();
      final before = await ClinicalObservation.db.count(session);
      await SyntheaSeeder().seed(session);
      expect(await ClinicalObservation.db.count(session), before);
      expect(await Patient.db.count(session), 3);
    });

    test('unauthenticated calls are rejected', () async {
      await expectLater(
        endpoints.patient.listPatients(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test(
      'patient history returns real dated observations oldest first',
      () async {
        final orval = await patient('Orval846');
        final history = await endpoints.patient.getPatientHistory(
          alice,
          orval.id!,
        );
        final dates = history.observations.map((o) => o.observedAt).toList();
        expect(dates, isNotEmpty);
        for (var i = 1; i < dates.length; i++) {
          expect(dates[i].isBefore(dates[i - 1]), isFalse);
        }
        // Verbatim CSV row: 2023-04-29T08:34:21Z ALT 57.7 U/L.
        final alt = history.observations.firstWhere(
          (o) =>
              o.code == '1742-6' &&
              o.observedAt == DateTime.utc(2023, 4, 29, 8, 34, 21),
        );
        expect(alt.valueNumeric, 57.7);
        expect(alt.unit, 'U/L');
        expect(alt.source, 'synthea:observations.csv');
      },
    );

    test('T11: another user cannot list or read these records', () async {
      expect(await endpoints.patient.listPatients(guest), isEmpty);
      final orval = await patient('Orval846');
      final byKey = await confirmAll(orval);
      final reportId = byKey['demo_liver_us_2025']!.report.id!;
      await expectLater(
        endpoints.patient.getPatientHistory(guest, orval.id!),
        throwsA(isA<MediverseException>()),
      );
      await expectLater(
        endpoints.report.getReport(guest, reportId),
        throwsA(isA<MediverseException>()),
      );
      await expectLater(
        endpoints.guidance.askAboutReport(guest, reportId, 'What is grade II?'),
        throwsA(isA<MediverseException>()),
      );
    });

    test('demo reports → review → scene → comparison', () async {
      final orval = await patient('Orval846');
      final loaded = await endpoints.report.loadDemoReports(alice, orval.id!);
      expect(loaded, hasLength(3));
      expect(
        loaded.every((d) => d.report.processingStatus == 'needs_review'),
        isTrue,
      );
      expect(
        await endpoints.report.loadDemoReports(alice, orval.id!),
        hasLength(3),
      );
      final byKey = await confirmAll(orval);
      expect(
        byKey['demo_liver_us_2025']!.scene!.sceneId,
        'LIVER_STEATOSIS_EDUCATIONAL',
      );
      expect(byKey['demo_liver_labs_2025']!.scene!.sceneId, 'LIVER_NEUTRAL');

      final cmp = await endpoints.history.compareReports(
        alice,
        byKey['demo_liver_us_2025']!.report.id!,
        byKey['demo_liver_us_2024']!.report.id!,
      );
      expect(cmp.older.report.fixtureKey, 'demo_liver_us_2024');
      final items = {for (final i in cmp.items) i.findingCode: i.status};
      expect(items['hepatic_steatosis'], 'different_reported_descriptions');
      expect(items['liver_span'], 'increased');
    });

    test('oncology and LAD demo reports reach their scenes', () async {
      final larraine = await patient('Larraine124');
      final onc = await confirmAll(larraine);
      final breast = onc['demo_path_breast_2025']!.scene!;
      expect(breast.sceneId, 'CANCER_PRIMARY_SITE_MARKER');
      expect(breast.parameters['anchor'], 'left_breast');
      expect(breast.parameters.containsKey('secondaryAnchors'), isFalse);
      expect(
        onc['demo_ct_chest_2025']!.scene!.sceneId,
        'UNSUPPORTED_TEXT_ONLY',
      );

      final rolf = await patient('Rolf983');
      final heart = await confirmAll(rolf);
      expect(
        heart['demo_angio_lad_2020']!.scene!.sceneId,
        'HEART_LAD_STENOSIS_EDUCATIONAL',
      );
      expect(heart['demo_echo_2020']!.scene!.sceneId, 'HEART_EF_EDUCATIONAL');
    });

    test(
      'explainer answers with citations, compares, and refuses dosage',
      () async {
        final orval = await patient('Orval846');
        final byKey = await confirmAll(orval);
        final id = byKey['demo_liver_us_2025']!.report.id!;

        final a = await endpoints.guidance.askAboutReport(
          alice,
          id,
          'What does grade II mean and what changed since before?',
        );
        expect(a.refused, isFalse);
        expect(
          a.citations.map((c) => c.quote),
          contains('Impression: Grade II fatty infiltration of liver.'),
        );
        expect(
          a.whatReportSays.join(' '),
          contains('different reported descriptions'),
        );

        final r = await endpoints.guidance.askAboutReport(
          alice,
          id,
          'What medication dose should I take?',
        );
        expect(r.refused, isTrue);
        expect(r.citations, isEmpty);

        final convo = await endpoints.guidance.getConversation(alice, id);
        expect(convo, hasLength(4));
      },
    );

    test('upload finalize requires the current consent notice', () async {
      final orval = await patient('Orval846');
      await expectLater(
        endpoints.report.finalizeUpload(
          alice,
          orval.id!,
          'reports/x/${orval.id}/a.pdf',
          'application/pdf',
          null,
          'old-notice',
        ),
        throwsA(
          isA<MediverseException>().having(
            (e) => e.code,
            'code',
            'consent_required',
          ),
        ),
      );
    });

    test('v2: generated dataset → body layers, trends, demo library', () async {
      final summary = await GeneratedDatasetSeeder().seed(
        sessionBuilder.build(),
        limitPatients: 3,
      );
      expect(summary, contains('patients=3'));
      final listed = await endpoints.patient.listPatients(alice);
      expect(listed.first.syntheaId, 'GEN-0001');
      expect(listed.any((p) => p.dataSource == 'synthea_csv'), isFalse);

      final ava = listed.firstWhere((p) => p.syntheaId == 'GEN-0001');
      final state = await endpoints.body.getBodyState(alice, ava.id!);
      expect(state.layers, hasLength(6)); // 8 generated, 2 held for the demo
      expect(state.layers.last.role, 'current');
      expect(state.layers.where((l) => l.role == 'current'), hasLength(1));
      final steatosis = state.layers
          .expand((l) => l.markers)
          .where((m) => m.findingCode == 'hepatic_steatosis');
      expect(steatosis.every((m) => m.kind == 'surface'), isTrue);
      final labs = state.layers
          .expand((l) => l.markers)
          .where((m) => m.findingCode == 'alt_level');
      expect(labs.every((m) => m.kind == 'info'), isTrue);

      final trends = await endpoints.body.getOrganTrends(alice, ava.id!);
      final liver = trends.firstWhere((t) => t.organ == 'liver');
      final alt = liver.series.firstWhere((s) => s.code == 'alt_level');
      expect(alt.points.map((p) => p.value), [48, 61, 72]);
      expect(alt.refHigh, 56);
      expect(
        liver.descriptors.map((d) => d.label),
        contains('Grade II fatty infiltration'),
      );

      final library = await endpoints.report.listDemoLibrary(alice, ava.id!);
      expect(library, hasLength(2));
      final added = await endpoints.report.addDemoReport(
        alice,
        ava.id!,
        library.last.fixtureKey,
      );
      expect(added.report.processingStatus, 'needs_review');
      expect(added.report.extractionAdapter, 'prelabelled-demo');
      final again = await endpoints.report.listDemoLibrary(alice, ava.id!);
      expect(again.last.added, isTrue);

      // P7: reset removes only demo-library reports; owner-checked.
      await expectLater(
        endpoints.report.resetDemoLibrary(guest, ava.id!),
        throwsA(isA<MediverseException>()),
      );
      expect(await endpoints.report.resetDemoLibrary(alice, ava.id!), 1);
      final afterReset = await endpoints.report.listDemoLibrary(alice, ava.id!);
      expect(afterReset.every((i) => !i.added), isTrue);
      final stateAfter = await endpoints.body.getBodyState(alice, ava.id!);
      expect(stateAfter.layers, hasLength(6));
      expect(await endpoints.report.resetDemoLibrary(alice, ava.id!), 0);

      final profile = await endpoints.profile.getProfile(alice, ava.id!);
      expect(profile.heightCm, 166);
      await expectLater(
        endpoints.body.getBodyState(guest, ava.id!),
        throwsA(isA<MediverseException>()),
      );
    });
  });
}
