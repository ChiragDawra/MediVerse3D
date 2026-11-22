import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/identity.dart';

/// PRD 8.1 "Sign-in / Demo entry": explicit synthetic-demo option.
class DemoEntryScreen extends ConsumerWidget {
  const DemoEntryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              Text('MediVerse 3D', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 4),
              const Text('From medical reports to a body you can understand.'),
              const SizedBox(height: 16),
              Text(
                'Educational prototype. It explains what a report says; it does not '
                'diagnose, and the 3D anatomy is illustrative, not a reconstruction of anyone\'s body.',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 24),
              Text(
                'Enter the synthetic-data demo',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              for (final e in demoIdentities.entries)
                Card(
                  child: ListTile(
                    key: Key('enter-${e.key}'),
                    leading: const Icon(Icons.science_outlined),
                    title: Text(e.key),
                    subtitle: Text(e.value),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        ref.read(identityProvider.notifier).select(e.key),
                  ),
                ),
              const SizedBox(height: 8),
              Text(
                'Demo mode, not real sign-in: these accounts hold synthetic data only. '
                'Real authentication (Serverpod auth) is required before any real report is used.',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
