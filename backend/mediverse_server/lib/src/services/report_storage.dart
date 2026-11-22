import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

/// Upload constraints (PRD F1): PDF/JPG/PNG, configurable size limit.
class UploadPolicy {
  const UploadPolicy({this.maxBytes = 10 * 1024 * 1024});

  final int maxBytes;

  static const allowedMimeTypes = {
    'application/pdf': 'pdf',
    'image/jpeg': 'jpg',
    'image/png': 'png',
  };

  /// Validates what the client declares before issuing an upload target.
  String? validateDeclared({required String mimeType, required int sizeBytes}) {
    if (!allowedMimeTypes.containsKey(mimeType)) {
      return 'Unsupported file type "$mimeType". Upload a PDF, JPG or PNG.';
    }
    if (sizeBytes <= 0) return 'The file is empty.';
    if (sizeBytes > maxBytes) {
      return 'File is ${(sizeBytes / 1048576).toStringAsFixed(1)} MB; the limit is ${maxBytes ~/ 1048576} MB.';
    }
    return null;
  }

  /// Checks the stored bytes' magic numbers against the declared type.
  String? validateContent(Uint8List bytes, String mimeType) {
    if (bytes.isEmpty) return 'The uploaded file is empty.';
    if (bytes.length > maxBytes) {
      return 'The uploaded file exceeds the size limit.';
    }
    bool starts(List<int> sig) =>
        bytes.length >= sig.length &&
        List.generate(sig.length, (i) => bytes[i] == sig[i]).every((x) => x);
    final ok = switch (mimeType) {
      'application/pdf' => starts([0x25, 0x50, 0x44, 0x46, 0x2D]), // %PDF-
      'image/jpeg' => starts([0xFF, 0xD8, 0xFF]),
      'image/png' => starts([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]),
      _ => false,
    };
    return ok
        ? null
        : 'File content does not match the declared type ($mimeType).';
  }
}

/// Storage abstraction for raw report files. Paths are private storage keys,
/// never public URLs.
abstract class ReportStorage {
  Future<String> createUploadDescription(
    Session session,
    String path,
    int sizeBytes,
  );
  Future<bool> verifyUpload(Session session, String path);
  Future<Uint8List> read(Session session, String path);
  Future<void> delete(Session session, String path);

  /// Owner- and patient-scoped key. The original filename is not stored.
  String newPath({
    required String ownerId,
    required int patientId,
    required String ext,
  }) {
    final rnd = Random.secure();
    final token = List.generate(
      16,
      (_) => rnd.nextInt(256),
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${ownerPrefix(ownerId, patientId)}$token.$ext';
  }

  String ownerPrefix(String ownerId, int patientId) {
    final ownerHash = sha256
        .convert(ownerId.codeUnits)
        .toString()
        .substring(0, 16);
    return 'reports/$ownerHash/$patientId/';
  }
}

/// Uses Serverpod's `private` cloud storage (DatabaseCloudStorage locally,
/// Serverpod Cloud storage when deployed) and its signed direct-upload flow.
class ServerpodPrivateReportStorage extends ReportStorage {
  ServerpodPrivateReportStorage({
    this.storageId = 'private',
    this.maxBytes = 10 * 1024 * 1024,
  });

  final String storageId;
  final int maxBytes;

  @override
  Future<String> createUploadDescription(
    Session session,
    String path,
    int sizeBytes,
  ) => session.storage.createUploadDescription(
    storageId: storageId,
    path: path,
    options: UploadOptions(
      maxFileSize: maxBytes,
      contentLength: sizeBytes,
      preventOverwrite: true,
    ),
  );

  @override
  Future<bool> verifyUpload(Session session, String path) =>
      session.storage.verifyUpload(storageId: storageId, path: path);

  @override
  Future<Uint8List> read(Session session, String path) async {
    final data = await session.storage.retrieveFile(
      storageId: storageId,
      path: path,
    );
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }

  @override
  Future<void> delete(Session session, String path) =>
      session.storage.deleteFile(storageId: storageId, path: path);
}
