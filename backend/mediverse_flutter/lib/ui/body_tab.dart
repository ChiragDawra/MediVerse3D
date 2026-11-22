import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import 'anatomy_host.dart';
import 'organ_charts.dart';
import 'report_sheet.dart';
import 'state.dart';
import 'theme.dart';

/// Main tab: filter rail · persistent 3D viewer with timeline · organ cards.
class BodyTab extends ConsumerWidget {
  const BodyTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pid = ref.watch(activePatientIdProvider);
    if (pid == null) return const SizedBox.shrink();
    final bs = ref.watch(bodyStateProvider(pid));
    final mode = ref.watch(modeProvider);
    final filters = ref.watch(filtersProvider);
    final cutoff = ref.watch(cutoffProvider);
    final focus = ref.watch(focusProvider);
    final state = bs.value;

    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 1000;
        final viewer = Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _TimelineBar(state: state, cutoff: cutoff, wide: wide),
              const Divider(height: 1),
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: AnatomyHost(
                        state: state == null
                            ? null
                            : viewerStateJson(
                                state,
                                mode: mode,
                                filters: filters,
                                cutoff: cutoff,
                                focusFindingId: focus,
                              ),
                        onHotspot: (id) =>
                            _showMarker(context, ref, pid, state, id),
                      ),
                    ),
                    if ((state?.pendingReviewCount ?? 0) > 0)
                      Positioned(
                        right: 12,
                        top: 12,
                        child: ActionChip(
                          avatar: const Icon(
                            Icons.rate_review_outlined,
                            size: 16,
                            color: MV.amber,
                          ),
                          label: Text(
                            '${state!.pendingReviewCount} report(s) waiting for review',
                          ),
                          onPressed: () =>
                              ref.read(tabProvider.notifier).set(1),
                        ),
                      ),
                    if (!wide)
                      Positioned(
                        right: 12,
                        bottom: 40,
                        child: FloatingActionButton.small(
                          heroTag: 'filters',
                          backgroundColor: MV.surface2,
                          onPressed: () => showModalBottomSheet<void>(
                            context: context,
                            builder: (_) => const SizedBox(
                              height: 460,
                              child: FilterRail(),
                            ),
                          ),
                          child: const Icon(Icons.tune),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (wide)
                      const SizedBox(
                        width: 232,
                        child: Card(child: FilterRail()),
                      ),
                    if (wide) const SizedBox(width: 12),
                    Expanded(child: viewer),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: wide ? 168 : 156,
                child: OrganCards(patientId: pid),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showMarker(
    BuildContext context,
    WidgetRef ref,
    int pid,
    BodyState? state,
    int findingId,
  ) {
    SceneLayer? layer;
    SceneMarker? marker;
    for (final l in state?.layers ?? const <SceneLayer>[]) {
      for (final m in l.markers) {
        if (m.findingId == findingId) {
          layer = l;
          marker = m;
        }
      }
    }
    if (marker == null || layer == null) return;
    final m = marker, l = layer;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    m.label,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                ),
                Pill(
                  l.role == 'current' ? 'Current report' : 'Past report',
                  color: l.role == 'current' ? MV.current : MV.past,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${l.title} · ${fmtDate(l.reportDate)}',
              style: const TextStyle(color: MV.muted),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: MV.surface2,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '“${m.quote}”',
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Illustrative anatomy — not a patient-specific reconstruction.',
              style: TextStyle(color: MV.muted, fontSize: 12),
            ),
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.description_outlined),
              label: const Text('Open full report'),
              onPressed: () {
                Navigator.pop(ctx);
                showReportSheet(context, ref, pid, l.reportId);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineBar extends ConsumerWidget {
  const _TimelineBar({
    required this.state,
    required this.cutoff,
    required this.wide,
  });
  final BodyState? state;
  final int? cutoff;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layers = state?.layers ?? const <SceneLayer>[];
    void select(int? i) {
      ref.read(focusProvider.notifier).set(null);
      ref.read(cutoffProvider.notifier).set(i);
    }

    return SizedBox(
      height: 52,
      child: Row(
        children: [
          const SizedBox(width: 12),
          const Icon(Icons.history, size: 18, color: MV.muted),
          const SizedBox(width: 8),
          if (wide)
            const Text(
              'Timeline',
              style: TextStyle(color: MV.muted, fontWeight: FontWeight.w600),
            ),
          const SizedBox(width: 8),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                ChoiceChip(
                  label: Text('All ${layers.length} reports'),
                  selected: cutoff == null,
                  onSelected: (_) => select(null),
                ),
                for (var i = 0; i < layers.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: ChoiceChip(
                      avatar: Icon(
                        reportTypeIcon(layers[i].reportType),
                        size: 15,
                      ),
                      label: Text(fmtShort(layers[i].reportDate)),
                      tooltip:
                          '${layers[i].title} · ${fmtDate(layers[i].reportDate)}',
                      selected: cutoff == i,
                      onSelected: (_) => select(i),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }
}

/// Left rail: layers, view and body-system filters.
class FilterRail extends ConsumerWidget {
  const FilterRail({super.key});

  static const _systems = {
    'skeletal': 'Skeleton',
    'muscular': 'Muscles',
    'cardiovascular': 'Heart & vessels',
    'respiratory': 'Lungs',
    'digestive': 'Digestive',
    'nervous': 'Nervous',
    'urinary': 'Urinary',
    'endocrine': 'Endocrine',
    'lymphatic': 'Lymphatic',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(filtersProvider);
    final mode = ref.watch(modeProvider);
    // Read the latest filters at tap time: two taps can land before a rebuild.
    void update(ViewerFilters Function(ViewerFilters) change) => ref
        .read(filtersProvider.notifier)
        .set(change(ref.read(filtersProvider)));
    Widget toggle(
      String label,
      IconData icon,
      bool value,
      ValueChanged<bool> on, {
      Color? color,
    }) => SwitchListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      secondary: Icon(icon, size: 18, color: color ?? MV.muted),
      title: Text(label, style: const TextStyle(fontSize: 13)),
      value: value,
      onChanged: on,
    );
    Widget header(String t) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(
        t.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          letterSpacing: 1.1,
          color: MV.muted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
    return ListView(
      padding: const EdgeInsets.only(bottom: 12),
      children: [
        header('Reports shown'),
        toggle(
          'Current report',
          Icons.circle,
          f.showCurrent,
          (v) => update((x) => x.copyWith(showCurrent: v)),
          color: MV.current,
        ),
        toggle(
          'Past reports',
          Icons.circle,
          f.showPast,
          (v) => update((x) => x.copyWith(showPast: v)),
          color: MV.past,
        ),
        toggle(
          'Labels',
          Icons.label_outline,
          f.labels,
          (v) => update((x) => x.copyWith(labels: v)),
        ),
        header('View'),
        toggle(
          'See-through skin',
          Icons.blur_on,
          f.xray,
          (v) => update((x) => x.copyWith(xray: v)),
        ),
        if (mode == 'body') ...[
          header('Body systems'),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              'Heart and liver always stay visible inside the see-through body.',
              style: TextStyle(color: MV.muted, fontSize: 11, height: 1.3),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final e in _systems.entries)
                  FilterChip(
                    label: Text(e.value, style: const TextStyle(fontSize: 12)),
                    selected: f.systems.contains(e.key),
                    onSelected: (on) => update(
                      (x) => x.copyWith(
                        systems: on
                            ? {...x.systems, e.key}
                            : ({...x.systems}..remove(e.key)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ] else ...[
          if (mode == 'liver')
            toggle(
              'Compare earliest vs latest',
              Icons.compare,
              f.compare,
              (v) => update((x) => x.copyWith(compare: v)),
            ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Detailed organs are illustrative models refined in Blender. Hover a part to see its name; click dots to see the report sentence.',
              style: TextStyle(color: MV.muted, fontSize: 12, height: 1.4),
            ),
          ),
        ],
      ],
    );
  }
}
