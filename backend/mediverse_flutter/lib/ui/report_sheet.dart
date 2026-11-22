import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import 'state.dart';
import 'theme.dart';

/// Report detail + one-card review. After confirming, the app flies to the
/// organ on the Body tab.
Future<void> showReportSheet(
  BuildContext context,
  WidgetRef ref,
  int patientId,
  int reportId,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.9,
    child: _ReportSheet(patientId: patientId, reportId: reportId),
  ),
);

void showOnBody(WidgetRef ref, ReportDetail d) {
  ref.read(cutoffProvider.notifier).set(null);
  ref.read(modeProvider.notifier).set(organOf(d.findings));
  ref.read(focusProvider.notifier).set(focusFindingFor(d.findings));
  ref.read(tabProvider.notifier).set(0);
}

class _ReportSheet extends ConsumerStatefulWidget {
  const _ReportSheet({required this.patientId, required this.reportId});
  final int patientId, reportId;
  @override
  ConsumerState<_ReportSheet> createState() => _ReportSheetState();
}

class _ReportSheetState extends ConsumerState<_ReportSheet> {
  bool _busy = false;
  String? _error;

  Future<void> _review(
    List<FindingReview> reviews, {
    bool goToBody = false,
  }) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final d = await ref
          .read(clientProvider)
          .report
          .reviewFindings(widget.reportId, reviews);
      ref.invalidate(reportDetailProvider(widget.reportId));
      refreshPatient(ref, widget.patientId);
      if (goToBody && d.report.processingStatus == 'scene_ready' && mounted) {
        showOnBody(ref, d);
        Navigator.of(context).pop();
      }
    } catch (e) {
      setState(() => _error = errorText(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete this report?'),
        content: const Text(
          'This permanently removes the report, its findings, its 3D layer, assistant history and the stored file. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(clientProvider).report.deleteReport(widget.reportId);
      refreshPatient(ref, widget.patientId);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() => _error = errorText(e));
    }
  }

  Future<void> _edit(MedicalFinding f) async {
    final grade = TextEditingController(text: f.reportedGrade ?? '');
    final value = TextEditingController(
      text: f.valueNumeric == null ? '' : fmtNum(f.valueNumeric!),
    );
    final unit = TextEditingController(text: f.unit ?? '');
    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Correct ${findingLabel(f)}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '“${f.evidenceQuote}”',
              style: const TextStyle(
                fontStyle: FontStyle.italic,
                color: MV.muted,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: grade,
              decoration: const InputDecoration(labelText: 'Reported grade'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: value,
              decoration: const InputDecoration(labelText: 'Value'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: unit,
              decoration: const InputDecoration(labelText: 'Unit'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Save as edited'),
          ),
        ],
      ),
    );
    if (save != true) return;
    await _review([
      FindingReview(
        findingId: f.id!,
        action: 'edit',
        reportedGrade: grade.text.trim().isEmpty ? null : grade.text.trim(),
        valueNumeric: double.tryParse(value.text.trim()),
        unit: unit.text.trim().isEmpty ? null : unit.text.trim(),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(reportDetailProvider(widget.reportId));
    return detail.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(errorText(e))),
      data: (d) {
        final r = d.report;
        final drafts = d.findings
            .where((f) => f.reviewStatus == 'draft')
            .toList();
        final organ = organOf(d.findings);
        return ListView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
          children: [
            Row(
              children: [
                Icon(reportTypeIcon(r.reportType), color: organColor(organ)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    r.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Delete report',
                  onPressed: _busy ? null : _delete,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              r.reportDate != null
                  ? 'Report date ${fmtDate(r.reportDate)} (as written on the report)'
                  : 'No report date · upload date ${fmtDate(r.uploadedAt)}',
              style: const TextStyle(color: MV.muted),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                Pill(switch (r.source) {
                  'synthetic_dataset' => 'Synthetic history',
                  'synthetic_fixture' => 'Demo report',
                  _ => 'Uploaded',
                }, icon: Icons.science_outlined),
                if (r.extractionAdapter != null)
                  Pill(
                    r.extractionAdapter == 'prelabelled-demo'
                        ? 'Pre-labelled demo extraction (no AI)'
                        : r.extractionAdapter == 'dataset-ground-truth'
                        ? 'Pre-reviewed synthetic data'
                        : 'Extraction: ${r.extractionAdapter}',
                  ),
                if (drafts.isNotEmpty)
                  Pill(
                    '${drafts.length} to review',
                    color: MV.amber,
                    icon: Icons.rate_review_outlined,
                  ),
              ],
            ),
            if (drafts.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: MV.current.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(MV.radius),
                  border: Border.all(color: MV.current.withValues(alpha: 0.35)),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Check the extracted findings against the quotes below. Nothing changes on the body until you confirm.',
                        style: TextStyle(height: 1.4),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.icon(
                      key: const Key('confirm-all'),
                      icon: const Icon(Icons.check),
                      label: Text('Confirm ${drafts.length}'),
                      onPressed: _busy
                          ? null
                          : () => _review([
                              for (final f in drafts)
                                FindingReview(
                                  findingId: f.id!,
                                  action: 'confirm',
                                ),
                            ], goToBody: true),
                    ),
                  ],
                ),
              ),
            ],
            if (_busy)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: LinearProgressIndicator(),
              ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_error!, style: const TextStyle(color: MV.amber)),
              ),
            const SizedBox(height: 16),
            for (final f in d.findings)
              _FindingTile(
                finding: f,
                busy: _busy,
                onReview: _review,
                onEdit: _edit,
              ),
            if (r.sourceText != null)
              Theme(
                data: Theme.of(
                  context,
                ).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: const Text('Source document text'),
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: MV.surface2,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SelectableText(
                        r.sourceText!,
                        style: const TextStyle(fontSize: 13, height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            if (r.processingStatus == 'scene_ready') ...[
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                icon: const Icon(Icons.view_in_ar),
                label: const Text('Show on body'),
                onPressed: () {
                  showOnBody(ref, d);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ],
        );
      },
    );
  }
}

class _FindingTile extends StatelessWidget {
  const _FindingTile({
    required this.finding,
    required this.busy,
    required this.onReview,
    required this.onEdit,
  });
  final MedicalFinding finding;
  final bool busy;
  final Future<void> Function(List<FindingReview>, {bool goToBody}) onReview;
  final Future<void> Function(MedicalFinding) onEdit;

  @override
  Widget build(BuildContext context) {
    final f = finding;
    final statusColor = switch (f.reviewStatus) {
      'confirmed' || 'edited' => MV.current,
      'draft' => MV.amber,
      _ => MV.muted,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      findingLabel(f),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  if (f.diagnosticStatus == 'suspected' ||
                      f.diagnosticStatus == 'indeterminate') ...[
                    Pill(f.diagnosticStatus, color: MV.amber),
                    const SizedBox(width: 6),
                  ],
                  Pill(f.reviewStatus, color: statusColor),
                  if (f.reviewStatus == 'draft')
                    PopupMenuButton<String>(
                      enabled: !busy,
                      tooltip: 'Review options',
                      onSelected: (a) => a == 'edit'
                          ? onEdit(f)
                          : onReview([
                              FindingReview(findingId: f.id!, action: a),
                            ]),
                      itemBuilder: (_) => const [
                        PopupMenuItem(value: 'confirm', child: Text('Confirm')),
                        PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit values'),
                        ),
                        PopupMenuItem(
                          value: 'unverified',
                          child: Text('Mark unverified'),
                        ),
                        PopupMenuItem(value: 'reject', child: Text('Reject')),
                      ],
                    ),
                ],
              ),
              if (f.evidenceQuote.isNotEmpty) ...[
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: MV.surface2,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '“${f.evidenceQuote}”${f.evidencePage != null ? '  · page ${f.evidencePage}' : ''}',
                        style: const TextStyle(
                          fontStyle: FontStyle.italic,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            f.quoteVerified
                                ? Icons.verified_outlined
                                : Icons.help_outline,
                            size: 14,
                            color: f.quoteVerified ? MV.current : MV.amber,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            f.quoteVerified
                                ? 'Found word-for-word in the document'
                                : 'Not verified automatically — check the document',
                            style: TextStyle(
                              fontSize: 11,
                              color: f.quoteVerified ? MV.current : MV.amber,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              for (final w in (f.warnings ?? const <String>[]).where(
                (w) => !w.startsWith('AI-proposed'),
              ))
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '• $w',
                    style: const TextStyle(color: MV.amber, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
