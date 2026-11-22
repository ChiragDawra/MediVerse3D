// Flutter Web embeds the Three.js viewer (web/anatomy/) in one persistent
// iframe; other platforms and VM tests get a text fallback.
export 'anatomy_host_stub.dart'
    if (dart.library.js_interop) 'anatomy_host_web.dart';
