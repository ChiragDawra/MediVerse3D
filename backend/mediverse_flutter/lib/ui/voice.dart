/// Voice for the assistant: dictate a question and read an answer aloud.
///
/// Uses the browser's Web Speech API on web (no key needed). Other
/// platforms get a stub that reports voice as unavailable.
library;

export 'voice_stub.dart' if (dart.library.js_interop) 'voice_web.dart';
