import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:mediverse_client/mediverse_client.dart';

const _mimeByExt = {
  'pdf': 'application/pdf',
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'png': 'image/png',
};

/// Must match the server's `currentConsentVersion`.
const consentVersion = 'ai-notice-v1';

/// PRD 17: explicit notice and consent before a report may be processed.
Future<bool> showConsentDialog(BuildContext context) async {
  var agreed = false;
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: const Text('Before you upload'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'The file is stored privately on the MediVerse server for this account. '
              'If an AI provider is configured on the server, the document is sent to it to '
              'extract findings. You review every finding before it is saved, and you can delete '
              'the report at any time.\n\n'
              'This prototype is for synthetic or de-identified reports only.',
            ),
            CheckboxListTile(
              key: const Key('consent-checkbox'),
              contentPadding: EdgeInsets.zero,
              value: agreed,
              onChanged: (v) => setState(() => agreed = v ?? false),
              title: const Text(
                'I confirm this report is synthetic or de-identified, and I agree.',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: agreed ? () => Navigator.pop(ctx, true) : null,
            child: const Text('Continue'),
          ),
        ],
      ),
    ),
  );
  return ok ?? false;
}

/// Consent → pick → private upload target → direct upload → finalize →
/// analyze. Returns the draft extraction, or null if the user cancelled.
Future<ReportDetail?> uploadReportFlow(
  BuildContext context,
  Client client,
  int patientId,
) async {
  if (!await showConsentDialog(context)) return null;
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: _mimeByExt.keys.toList(),
  );
  if (file == null) return null;
  final ext = (file.extension ?? '').toLowerCase();
  final mime = _mimeByExt[ext];
  if (mime == null) {
    throw MediverseException(
      code: 'invalid_upload',
      message: 'Only PDF, JPG or PNG files are supported.',
    );
  }
  final Uint8List bytes = await file.readAsBytes();

  if (!context.mounted) return null;
  final reportDate = await showDatePicker(
    context: context,
    helpText: 'Date written on the report (cancel if not stated)',
    firstDate: DateTime(1950),
    lastDate: DateTime.now(),
  );

  final target = await client.report.createUploadTarget(
    patientId,
    mime,
    bytes.length,
  );
  final ok = await FileUploader(
    target.uploadDescription,
  ).uploadByteData(ByteData.sublistView(bytes));
  if (!ok) {
    throw MediverseException(
      code: 'invalid_upload',
      message: 'Upload failed. Please retry.',
    );
  }
  final report = await client.report.finalizeUpload(
    patientId,
    target.storagePath,
    mime,
    reportDate == null
        ? null
        : DateTime.utc(reportDate.year, reportDate.month, reportDate.day),
    consentVersion,
  );
  return client.report.analyzeReport(report.id!);
}
