import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import '../app/identity.dart';
import '../client.dart' as app;
import 'theme.dart';

final clientProvider = Provider<Client>((ref) => app.client);

/// Simple settable state holder.
class Value<T> extends Notifier<T> {
  Value(this._initial);
  final T _initial;
  @override
  T build() => _initial;
  void set(T v) => state = v;
}

NotifierProvider<Value<T>, T> valueProvider<T>(T initial) =>
    NotifierProvider<Value<T>, T>(() => Value<T>(initial));

final tabProvider = valueProvider<int>(0);

/// `body` | `heart` | `liver`.
final modeProvider = valueProvider<String>('body');

/// Index of the last layer shown (timeline), null = all reports.
final cutoffProvider = valueProvider<int?>(null);

/// Finding to fly the camera to.
final focusProvider = valueProvider<int?>(null);
final selectedPatientProvider = valueProvider<int?>(null);
final filtersProvider = valueProvider<ViewerFilters>(const ViewerFilters());

final patientsProvider = FutureProvider<List<Patient>>((ref) {
  ref.watch(identityProvider);
  return ref.watch(clientProvider).patient.listPatients();
});

final activePatientIdProvider = Provider<int?>((ref) {
  final selected = ref.watch(selectedPatientProvider);
  if (selected != null) return selected;
  final list = ref.watch(patientsProvider).value;
  return list == null || list.isEmpty ? null : list.first.id;
});

final activePatientProvider = Provider<Patient?>((ref) {
  final id = ref.watch(activePatientIdProvider);
  return ref
      .watch(patientsProvider)
      .value
      ?.where((p) => p.id == id)
      .firstOrNull;
});

final bodyStateProvider = FutureProvider.family<BodyState, int>(
  (ref, id) => ref.watch(clientProvider).body.getBodyState(id),
);
final trendsProvider = FutureProvider.family<List<OrganTrend>, int>(
  (ref, id) => ref.watch(clientProvider).body.getOrganTrends(id),
);
final timelineProvider = FutureProvider.family<List<ReportDetail>, int>(
  (ref, id) => ref.watch(clientProvider).history.getTimeline(id),
);
final demoLibraryProvider = FutureProvider.family<List<DemoReportItem>, int>(
  (ref, id) => ref.watch(clientProvider).report.listDemoLibrary(id),
);
final profileProvider = FutureProvider.family<PatientProfile, int>(
  (ref, id) => ref.watch(clientProvider).profile.getProfile(id),
);
final reportDetailProvider = FutureProvider.family<ReportDetail, int>(
  (ref, id) => ref.watch(clientProvider).report.getReport(id),
);

void refreshPatient(WidgetRef ref, int patientId) {
  ref.invalidate(bodyStateProvider(patientId));
  ref.invalidate(trendsProvider(patientId));
  ref.invalidate(timelineProvider(patientId));
  ref.invalidate(demoLibraryProvider(patientId));
}

/// Viewer filter rail state.
@immutable
class ViewerFilters {
  const ViewerFilters({
    this.showCurrent = true,
    this.showPast = true,
    this.labels = true,
    this.xray = true,
    this.compare = false,
    this.systems = const {},
  });
  final bool showCurrent, showPast, labels, xray;

  /// Liver mode: earliest and latest liver imaging report side by side.
  final bool compare;
  final Set<String> systems;

  ViewerFilters copyWith({
    bool? showCurrent,
    bool? showPast,
    bool? labels,
    bool? xray,
    bool? compare,
    Set<String>? systems,
  }) => ViewerFilters(
    showCurrent: showCurrent ?? this.showCurrent,
    showPast: showPast ?? this.showPast,
    labels: labels ?? this.labels,
    xray: xray ?? this.xray,
    compare: compare ?? this.compare,
    systems: systems ?? this.systems,
  );

  Map<String, Object?> toJson() => {
    'showCurrent': showCurrent,
    'showPast': showPast,
    'labels': labels,
    'xray': xray,
    'compare': compare,
    'systems': {for (final s in systems) s: true},
  };
}

/// Builds the viewer payload (scene contract v2). Layers after [cutoff] are
/// dropped and roles recomputed, so "current" is the latest shown report.
/// No patient identifiers or quotes are sent to the iframe.
Map<String, Object?> viewerStateJson(
  BodyState state, {
  required String mode,
  required ViewerFilters filters,
  int? cutoff,
  int? focusFindingId,
}) {
  final layers = cutoff == null
      ? state.layers
      : state.layers.take(cutoff + 1).toList();
  final n = layers.length;
  return {
    'mode': mode,
    'filters': filters.toJson(),
    'focusFindingId': focusFindingId,
    'disclaimer': state.disclaimer,
    'layers': [
      for (var i = 0; i < n; i++)
        {
          'role': i == n - 1 ? 'current' : 'past',
          'ageIndex': n - 1 - i,
          'reportType': layers[i].reportType,
          'sceneId': layers[i].sceneId,
          'parameters': layers[i].parameters,
          'labels': layers[i].labels,
          'warnings': layers[i].warnings,
          'markers': [
            for (final m in layers[i].markers)
              {
                'findingId': m.findingId,
                'kind': m.kind,
                'organPart': m.organPart,
                'anchor': m.anchor,
                'diagnosticStatus': m.diagnosticStatus,
                'label': m.label,
              },
          ],
        },
    ],
  };
}

// ---------- formatting helpers ----------

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];
const monthsLong = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String fmtDate(DateTime? d) {
  if (d == null) return '—';
  final u = d.toUtc();
  return '${u.day} ${_months[u.month - 1]} ${u.year}';
}

String fmtShort(DateTime? d) {
  if (d == null) return 'No date';
  final u = d.toUtc();
  return "${_months[u.month - 1]} '${(u.year % 100).toString().padLeft(2, '0')}";
}

String errorText(Object e) =>
    e is MediverseException ? e.message : 'Something went wrong. Please retry.';

String fmtNum(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

/// Organ a report belongs to (for colour, icon and "show on body").
String organOf(Iterable<MedicalFinding> findings) {
  if (findings.any((f) => f.category == 'liver')) return 'liver';
  if (findings.any((f) => f.category == 'heart')) return 'heart';
  return 'body';
}

Color organColor(String organ) => organ == 'liver'
    ? MV.liver
    : organ == 'heart'
    ? MV.heart
    : MV.body;

IconData organIcon(String organ) => organ == 'liver'
    ? Icons.water_drop_outlined
    : organ == 'heart'
    ? Icons.favorite_border
    : Icons.accessibility_new;

IconData reportTypeIcon(String type) => switch (type) {
  'ultrasound' => Icons.sensors,
  'lab_panel' => Icons.science_outlined,
  'echocardiogram' => Icons.monitor_heart_outlined,
  'angiography' => Icons.timeline,
  'ct' => Icons.blur_circular,
  'pathology' => Icons.biotech_outlined,
  _ => Icons.description_outlined,
};

/// Short display label for a finding, as reported (mirrors the server).
String findingLabel(MedicalFinding f) {
  final v = f.valueNumeric;
  switch (f.findingCode) {
    case 'hepatic_steatosis':
      return f.reportedGrade == null
          ? 'Fatty infiltration'
          : 'Grade ${f.reportedGrade} fatty infiltration';
    case 'cancer_primary_site':
      return 'Primary site${f.reportedStage != null ? ' · Stage ${f.reportedStage}' : ''}';
    case 'cancer_suspected':
      return 'Suspected (not confirmed)';
    case 'nonspecific_st_t_changes':
      return 'Non-specific ST-T changes';
    case 'unknown':
      return 'No supported finding';
  }
  if (v != null) {
    return '${f.measurementName ?? f.findingCode} ${fmtNum(v)}${f.unit == '%' ? '%' : ' ${f.unit ?? ''}'}'
        .trim();
  }
  return f.findingCode.replaceAll('_', ' ');
}

/// First finding worth flying to after confirming a report.
int? focusFindingFor(Iterable<MedicalFinding> findings) => findings
    .where(
      (f) =>
          const {
            'hepatic_steatosis',
            'coronary_stenosis',
            'cirrhotic_morphology',
            'cardiomegaly',
          }.contains(f.findingCode) ||
          f.category == 'cancer',
    )
    .map((f) => f.id)
    .firstOrNull;
