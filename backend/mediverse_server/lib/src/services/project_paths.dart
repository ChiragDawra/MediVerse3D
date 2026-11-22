import 'dart:io';

/// Resolves monorepo folders (datasets, fixtures) from the server package.
///
/// Override with `MEDIVERSE_ROOT=/abs/path/to/MediVerse3D`. Locally the server
/// runs from `backend/mediverse_server`, two levels below the monorepo root.
/// On Serverpod Cloud only the server package is deployed, so the root falls
/// back to `./assets`, which `tool/bundle_assets.sh` fills with the same
/// sub-paths (`datasets/generated`, `fixtures/reports`).
class ProjectPaths {
  ProjectPaths._(this.root);

  final String root;

  static ProjectPaths? _instance;

  static ProjectPaths get instance =>
      _instance ??= ProjectPaths._(_resolveRoot());

  /// For tests.
  static void overrideRoot(String root) => _instance = ProjectPaths._(root);

  String get syntheaSubsetDir =>
      Platform.environment['MEDIVERSE_SYNTHEA_DIR'] ??
      '$root/datasets/synthea/subset';

  String get fixturesDir => '$root/fixtures/reports';

  static String _resolveRoot() {
    final env = Platform.environment['MEDIVERSE_ROOT'];
    if (env != null && env.isNotEmpty) return env;
    var dir = Directory.current.absolute;
    for (var i = 0; i < 5; i++) {
      if (File('${dir.path}/TECH_STACK.md').existsSync()) return dir.path;
      dir = dir.parent;
    }
    final bundled = Directory('${Directory.current.absolute.path}/assets');
    if (Directory('${bundled.path}/datasets/generated').existsSync()) {
      return bundled.path;
    }
    return Directory.current.absolute.parent.parent.path;
  }
}
