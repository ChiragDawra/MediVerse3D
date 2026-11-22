import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

/// Synthetic demo identities (must match the server's `demo_auth.dart`).
/// Demo mode only: this is not real sign-in.
const demoIdentities = <String, String>{
  'demo-user': 'Synthetic demo account — 1,000 generated, fictional patients',
  'demo-guest':
      'Second, empty account — shows that accounts cannot see each other\'s reports',
};

/// Sends `Bearer demo:<identity>` with every request.
class DemoAuthKeyProvider implements ClientAuthKeyProvider {
  String? identity;

  @override
  Future<String?> get authHeaderValue async =>
      identity == null ? null : wrapAsBearerAuthHeaderValue('demo:$identity');
}

final demoAuthKeyProvider = DemoAuthKeyProvider();

class IdentityNotifier extends Notifier<String?> {
  @override
  String? build() => demoAuthKeyProvider.identity;

  void select(String? identity) {
    demoAuthKeyProvider.identity = identity;
    state = identity;
  }
}

final identityProvider = NotifierProvider<IdentityNotifier, String?>(
  IdentityNotifier.new,
);
