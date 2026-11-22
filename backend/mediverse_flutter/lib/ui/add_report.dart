import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/reports/upload_flow.dart';
import 'report_sheet.dart';
import 'state.dart';
import 'theme.dart';

/// "+" sheet: demo report library (for live demos) or file upload.
Future<void> showAddReport(
  BuildContext context,
  WidgetRef ref,
  int patientId,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.75,
    child: _AddReportSheet(patientId: patientId),
  ),
);

class _AddReportSheet extends ConsumerStatefulWidget {
  const _AddReportSheet({required this.patientId});
  final int patientId;
  @override
  ConsumerState<_AddReportSheet> createState() => _AddReportSheetState();
}

class _AddReportSheetState extends ConsumerState<_AddReportSheet> {
  String? _busyKey;
  String? _error;

  Future<void> _open(Future<int?> Function() action, String key) async {
    setState(() {
      _busyKey = key;
      _error = null;
    });
    try {
      final reportId = await action();
      refreshPatient(ref, widget.patientId);
      if (reportId != null && mounted) {
        final nav = Navigator.of(context);
        final outer = context;
        nav.pop();
        if (outer.mounted)
          await showReportSheet(outer, ref, widget.patientId, reportId);
      }
    } catch (e) {
      setState(() => _error = errorText(e));
    } finally {
      if (mounted) setState(() => _busyKey = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final library = ref.watch(demoLibraryProvider(widget.patientId));
    final client = ref.read(clientProvider);
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      children: [
        Text(
          'Add a report',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        const Text(
          'Findings are extracted with their source sentence; you review them before anything changes on the body.',
          style: TextStyle(color: MV.muted),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: MV.surface2,
              child: Icon(Icons.upload_file, color: MV.current),
            ),
            title: const Text(
              'Upload a file',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: const Text(
              'PDF, JPG or PNG up to 10 MB · synthetic or de-identified only',
            ),
            trailing: _busyKey == 'upload'
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.chevron_right),
            onTap: _busyKey != null
                ? null
                : () => _open(
                    () async => (await uploadReportFlow(
                      context,
                      client,
                      widget.patientId,
                    ))?.report.id,
                    'upload',
                  ),
          ),
        ),
        const SizedBox(height: 20),
        const Wrap(
          spacing: 8,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Icon(Icons.auto_awesome_outlined, size: 18, color: MV.amber),
            Text(
              'Demo report library',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            Pill('Pre-labelled demo extraction (no AI)', color: MV.amber),
          ],
        ),
        const SizedBox(height: 8),
        library.when(
          loading: () => const LinearProgressIndicator(),
          error: (e, _) => Text(errorText(e)),
          data: (items) => items.isEmpty
              ? const Text(
                  'No demo reports for this patient. Pick Ava Sterling, Rohan Iyer or Lena Ortiz in the profile menu.',
                  style: TextStyle(color: MV.muted),
                )
              : Column(
                  children: [
                    for (final it in items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Card(
                          child: ListTile(
                            leading: Icon(
                              reportTypeIcon(it.reportType),
                              color: it.added ? MV.muted : MV.current,
                            ),
                            title: Text(it.title),
                            subtitle: Text(fmtDate(it.reportDate)),
                            trailing: it.added
                                ? const Pill(
                                    'Added',
                                    color: MV.current,
                                    icon: Icons.check,
                                  )
                                : FilledButton.tonal(
                                    onPressed: _busyKey != null
                                        ? null
                                        : () => _open(
                                            () async =>
                                                (await client.report
                                                        .addDemoReport(
                                                          widget.patientId,
                                                          it.fixtureKey,
                                                        ))
                                                    .report
                                                    .id,
                                            it.fixtureKey,
                                          ),
                                    child: _busyKey == it.fixtureKey
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Text('Add'),
                                  ),
                          ),
                        ),
                      ),
                  ],
                ),
        ),
        if (_error != null)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(_error!, style: const TextStyle(color: MV.amber)),
          ),
      ],
    );
  }
}
