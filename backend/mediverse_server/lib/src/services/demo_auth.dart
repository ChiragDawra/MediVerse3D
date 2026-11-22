import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Controlled synthetic demo identities (PRD Stage 2: "basic auth or a
/// controlled synthetic demo identity").
///
/// This is NOT real authentication: the tokens are public and only select
/// which synthetic account the session acts as. It exists so ownership checks
/// are exercised end to end (user A cannot read user B's reports). Replace
/// with Serverpod's auth module (serverpod_auth_idp) before any real data.
/// Disable entirely with MEDIVERSE_DEMO_IDENTITIES=0.
const demoIdentities = <String, String>{
  'demo-user': 'Synthetic demo account (fictional Synthea patients)',
  'demo-guest': 'Second, empty demo account (ownership check)',
};

/// Client token format: `demo:<identity>`.
String demoToken(String identity) => 'demo:$identity';

Future<AuthenticationInfo?> demoAuthenticationHandler(
  Session session,
  String token,
) async {
  if (Platform.environment['MEDIVERSE_DEMO_IDENTITIES'] == '0') return null;
  if (!token.startsWith('demo:')) return null;
  final id = token.substring(5);
  if (!demoIdentities.containsKey(id)) return null;
  return AuthenticationInfo(id, <Scope>{}, authId: 'demo-session-$id');
}
