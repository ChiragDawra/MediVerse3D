import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'client.dart';
import 'app/identity.dart';
import 'features/auth/demo_entry_screen.dart';
import 'ui/shell.dart';
import 'ui/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const ProviderScope(child: MediverseApp()));
}

class MediverseApp extends StatelessWidget {
  const MediverseApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MediVerse 3D',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    home: Consumer(
      builder: (context, ref, _) => ref.watch(identityProvider) == null
          ? const DemoEntryScreen()
          : const HomeShell(),
    ),
  );
}
