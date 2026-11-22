import 'package:serverpod/serverpod.dart';

/// Serves the Flutter web app's `assets/config.json` at runtime with this
/// server's public API URL, so the same web build works locally and on
/// Serverpod Cloud (`getServerUrl()` in serverpod_flutter reads `apiUrl`).
/// Mirrors the Serverpod 4.1.2 project template.
class AppConfigWidget extends JsonWidget {
  final String apiUrl;

  AppConfigWidget({required this.apiUrl}) : super(object: {'apiUrl': apiUrl});
}

class AppConfigRoute extends WidgetRoute {
  AppConfigWidget widget;

  AppConfigRoute({required final ServerConfig apiConfig})
    : widget = AppConfigWidget(apiUrl: apiConfig.apiUrl.toString());

  @override
  Future<WebWidget> build(Session session, Request request) async => widget;
}

extension on ServerConfig {
  Uri get apiUrl => Uri(scheme: publicScheme, host: publicHost, port: publicPort);
}
