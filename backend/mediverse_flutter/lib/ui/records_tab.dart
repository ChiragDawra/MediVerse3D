import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import 'report_sheet.dart';
import 'state.dart';
import 'theme.dart';

/// Records: every report, newest first, grouped by month, filterable.
class RecordsTab extends ConsumerStatefulWidget {
  const RecordsTab({super.key});
  @override
  ConsumerState<RecordsTab> createState() => _RecordsTabState();
}

class _RecordsTabState extends ConsumerState<RecordsTab> {
  String _filter = 'all';
  String _query = '';

  bool _matches(ReportDetail d) {
    final organ = organOf(d.findings);
    final ok = switch (_filter) {
      'liver' || 'heart' => organ == _filter,
      'body' => organ == 'body',
      'review' => d.report.processingStatus == 'needs_review',
      _ => true,
    };
    if (!ok) return false;
    if (_query.isEmpty) return true;
    final q = _query.toLowerCase();
    return d.report.title.toLowerCase().contains(q) ||
        d.findings.any((f) => findingLabel(f).toLowerCase().contains(q));
  }

  @override
  Widget build(BuildContext context) {
    final pid = ref.watch(activePatientIdProvider);
    if (pid == null) return const SizedBox.shrink();
    final timeline = ref.watch(timelineProvider(pid));
    return timeline.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(errorText(e))),
      data: (all) {
        final list = all.reversed.where(_matches).toList();
        final pending = all
            .where((d) => d.report.processingStatus == 'needs_review')
            .length;
        final children = <Widget>[];
        String? month;
        for (final d in list) {
          final date = d.report.reportDate ?? d.report.uploadedAt;
          final m =
              '${monthsLong[date.toUtc().month - 1]} ${date.toUtc().year}';
          if (m != month) {
            month = m;
            children.add(
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 18, 4, 8),
                child: Text(
                  m,
                  style: const TextStyle(
                    color: MV.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }
          children.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _RecordCard(detail: d, patientId: pid),
            ),
          );
        }
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                Row(
                  children: [
                    Text(
                      'Records',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 10),
                    Pill('${all.length} reports'),
                    const Spacer(),
                    SizedBox(
                      width: 260,
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search, size: 18),
                          hintText: 'Search reports',
                          isDense: true,
                        ),
                        onChanged: (v) => setState(() => _query = v.trim()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (key, label) in [
                      ('all', 'All'),
                      ('liver', 'Liver'),
                      ('heart', 'Heart'),
                      ('body', 'Body & other'),
                      ('review', 'Needs review ($pending)'),
                    ])
                      ChoiceChip(
                        label: Text(label),
                        selected: _filter == key,
                        onSelected: (_) => setState(() => _filter = key),
                      ),
                  ],
                ),
                ...children,
                if (list.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: Text('No reports match.')),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RecordCard extends ConsumerWidget {
  const _RecordCard({required this.detail, required this.patientId});
  final ReportDetail detail;
  final int patientId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = detail.report;
    final organ = organOf(detail.findings);
    final color = organColor(organ);
    final status = switch (r.processingStatus) {
      'needs_review' => ('Needs review', MV.amber),
      'scene_ready' => ('Reviewed', MV.current),
      'unsupported_text_only' => ('Text only', MV.muted),
      _ => (r.processingStatus, MV.muted),
    };
    final labels = detail.findings
        .where((f) => f.findingCode != 'unknown')
        .map(findingLabel)
        .take(3)
        .toList();
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => showReportSheet(context, ref, patientId, r.id!),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(reportTypeIcon(r.reportType), color: color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      r.reportDate != null
                          ? fmtDate(r.reportDate)
                          : 'No report date · uploaded ${fmtDate(r.uploadedAt)}',
                      style: const TextStyle(color: MV.muted, fontSize: 12),
                    ),
                    if (labels.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final l in labels) Pill(l, color: color),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              Pill(status.$1, color: status.$2),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: MV.muted),
            ],
          ),
        ),
      ),
    );
  }
}
