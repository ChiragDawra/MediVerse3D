import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

/// Web Speech API wrapper (SpeechRecognition + speechSynthesis).
class Voice {
  JSObject? _recognition;
  bool _listening = false;
  bool _speaking = false;

  JSFunction? get _recognitionCtor {
    final g = globalContext;
    final ctor = g.has('SpeechRecognition')
        ? g['SpeechRecognition']
        : (g.has('webkitSpeechRecognition')
              ? g['webkitSpeechRecognition']
              : null);
    return (ctor != null && ctor.isA<JSFunction>()) ? ctor as JSFunction : null;
  }

  bool get canListen => _recognitionCtor != null;
  bool get canSpeak => globalContext.has('speechSynthesis');
  bool get listening => _listening;
  bool get speaking => _speaking;

  void listen({
    required void Function(String text) onText,
    required void Function() onEnd,
    required void Function(String message) onError,
  }) {
    final ctor = _recognitionCtor;
    if (ctor == null) {
      onError('Voice input is not supported in this browser.');
      return;
    }
    stopSpeaking();
    final rec = ctor.callAsConstructor<JSObject>();
    rec['lang'] = 'en-US'.toJS;
    rec['interimResults'] = false.toJS;
    rec['maxAlternatives'] = 1.toJS;
    rec['onresult'] = ((JSObject event) {
      final results = event['results'] as JSObject?;
      final first = results?['0'] as JSObject?;
      final alt = first?['0'] as JSObject?;
      final transcript = (alt?['transcript'] as JSString?)?.toDart ?? '';
      if (transcript.trim().isNotEmpty) onText(transcript.trim());
    }).toJS;
    rec['onerror'] = ((JSObject event) {
      final code = (event['error'] as JSString?)?.toDart ?? 'unknown';
      onError(switch (code) {
        'not-allowed' || 'service-not-allowed' =>
          'Microphone access was blocked. Allow it in the browser to use voice.',
        'no-speech' => 'No speech was heard. Try again.',
        'audio-capture' => 'No microphone was found.',
        'network' =>
          'Voice input needs an internet connection in this browser.',
        _ => 'Voice input stopped ($code).',
      });
    }).toJS;
    rec['onend'] = (() {
      _listening = false;
      _recognition = null;
      onEnd();
    }).toJS;
    _recognition = rec;
    _listening = true;
    rec.callMethod('start'.toJS);
  }

  void stopListening() {
    _recognition?.callMethod('stop'.toJS);
  }

  void speak(String text, {void Function()? onEnd}) {
    if (!canSpeak || text.trim().isEmpty) return;
    stopSpeaking();
    final utterance = web.SpeechSynthesisUtterance(text)
      ..lang = 'en-US'
      ..rate = 1.0;
    utterance.onend = ((web.Event _) {
      _speaking = false;
      onEnd?.call();
    }).toJS;
    utterance.onerror = ((web.Event _) {
      _speaking = false;
      onEnd?.call();
    }).toJS;
    _speaking = true;
    web.window.speechSynthesis.speak(utterance);
  }

  void stopSpeaking() {
    if (!canSpeak) return;
    web.window.speechSynthesis.cancel();
    _speaking = false;
  }
}
