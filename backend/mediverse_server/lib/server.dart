import 'dart:io';

import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/generated/serverpod.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/services/dataset_seeder.dart';
import 'src/services/demo_auth.dart';
import 'src/services/synthea_seeder.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  // Synthetic demo identities (see services/demo_auth.dart). Replace with
  // Serverpod's auth module before handling any real data.
  final pod = Serverpod(args, authenticationHandler: demoAuthenticationHandler);

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Serve the Flutter web app (built into web/app by `serverpod run
  // flutter_build`) plus its runtime config.json carrying this server's public
  // API URL, so the deployed app talks to the Serverpod Cloud API unchanged.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // JS build, not WASM: no COOP/COEP headers, which would also block the
    // 3D viewer's cross-origin three.js module imports.
    pod.webServer.addRoute(FlutterRoute(appDir, enableWasmHeaders: false), '/');
  }

  // Start the server.
  await pod.start();

  // Idempotent import of the Synthea subset (datasets/synthea/subset).
  // Disable with MEDIVERSE_SEED=0.
  if (Platform.environment['MEDIVERSE_SEED'] != '0') {
    final session = await pod.createSession();
    try {
      final generated = await GeneratedDatasetSeeder().seed(session);
      session.log('MediVerse seed (generated): $generated');
      if (Platform.environment['MEDIVERSE_SEED_SYNTHEA'] == '1') {
        final summary = await SyntheaSeeder().seed(session);
        session.log('MediVerse seed (synthea): $summary');
      }
    } catch (e, st) {
      session.log(
        'MediVerse seed failed: $e',
        level: LogLevel.error,
        stackTrace: st,
      );
    } finally {
      await session.close();
    }
  }
}
