import 'dart:convert';
import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

/// One persistent iframe running `web/anatomy/viewer.js`, driven by scene
/// contract v2 over an origin-checked postMessage bridge.
class AnatomyHost extends StatefulWidget {
  const AnatomyHost({super.key, required this.state, this.onHotspot});

  /// Viewer payload from `viewerStateJson` (no patient identifiers).
  final Map<String, Object?>? state;
  final void Function(int findingId)? onHotspot;

  @override
  State<AnatomyHost> createState() => _AnatomyHostState();
}

class _AnatomyHostState extends State<AnatomyHost> {
  static int _seq = 0;
  late final String _viewType = 'mediverse-anatomy-v2-${_seq++}';
  late final web.HTMLIFrameElement _frame;
  late final JSFunction _listener;
  bool _ready = false;
  String? _unavailable;
  String? _lastSent;

  String get _origin => web.window.location.origin;

  @override
  void initState() {
    super.initState();
    _frame = web.HTMLIFrameElement()
      ..src = 'anatomy/index.html'
      ..title = 'Illustrative 3D anatomy'
      ..style.border = '0'
      ..style.width = '100%'
      ..style.height = '100%';
    ui_web.platformViewRegistry.registerViewFactory(
      _viewType,
      (int _) => _frame,
    );
    _listener = ((web.MessageEvent e) => _onMessage(e)).toJS;
    web.window.addEventListener('message', _listener);
  }

  void _onMessage(web.MessageEvent e) {
    if (e.origin != _origin) return;
    final source = e.source, frameWindow = _frame.contentWindow;
    if (source == null ||
        frameWindow == null ||
        !source.strictEquals(frameWindow).toDart)
      return;
    final data = e.data;
    if (data == null || !data.isA<JSString>()) return;
    final Object? decoded;
    try {
      decoded = jsonDecode((data as JSString).toDart);
    } catch (_) {
      return;
    }
    if (decoded is! Map) return;
    final Map<dynamic, dynamic> msg = decoded;
    switch (msg['type']) {
      case 'VIEWER_READY':
        setState(() => _ready = true);
        _lastSent = null;
        _send();
      case 'VIEWER_UNAVAILABLE':
        setState(() => _unavailable = '${msg['reason']}');
      case 'HOTSPOT_SELECTED':
        final id = msg['findingId'];
        if (id is int) widget.onHotspot?.call(id);
    }
  }

  void _send() {
    final state = widget.state;
    if (!_ready || state == null) return;
    final json = jsonEncode({
      'type': 'MEDIVERSE_STATE',
      'version': '2.0',
      'state': state,
    });
    if (json == _lastSent) return;
    _lastSent = json;
    _frame.contentWindow?.postMessage(json.toJS, _origin.toJS);
  }

  @override
  void didUpdateWidget(covariant AnatomyHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    _send();
  }

  @override
  void dispose() {
    web.window.removeEventListener('message', _listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // A sheet, dialog or menu drawn over the iframe cannot receive clicks
    // inside its rectangle (the browser routes them to the iframe), so the
    // iframe ignores pointers while another route is on top.
    final covered = !(ModalRoute.of(context)?.isCurrent ?? true);
    _frame.style.pointerEvents = covered ? 'none' : 'auto';
    return _content(context);
  }

  Widget _content(BuildContext context) => Stack(
    children: [
      Positioned.fill(child: HtmlElementView(viewType: _viewType)),
      if (_unavailable != null)
        Positioned.fill(
          child: ColoredBox(
            color: Theme.of(context).colorScheme.surface,
            child: Center(
              child: Text(
                '3D view unavailable ($_unavailable). Findings remain available in Records.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
    ],
  );
}
