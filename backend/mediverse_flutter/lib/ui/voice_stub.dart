/// Non-web fallback: voice is unavailable.
class Voice {
  bool get canListen => false;
  bool get canSpeak => false;
  bool get listening => false;
  bool get speaking => false;

  /// Starts dictation. [onText] gets the final transcript; [onEnd] runs when
  /// listening stops for any reason; [onError] gets a readable message.
  void listen({
    required void Function(String text) onText,
    required void Function() onEnd,
    required void Function(String message) onError,
  }) {}

  void stopListening() {}

  void speak(String text, {void Function()? onEnd}) {}

  void stopSpeaking() {}
}
