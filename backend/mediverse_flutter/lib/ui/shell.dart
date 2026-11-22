import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'add_report.dart';
import 'assistant_tab.dart';
import 'body_tab.dart';
import 'profile_sheet.dart';
import 'records_tab.dart';
import 'state.dart';
import 'theme.dart';

/// App shell: Body · Records · Assistant, profile avatar, "+" add report.
class HomeShell extends ConsumerWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(tabProvider);
    final patient = ref.watch(activePatientProvider);
    final patients = ref.watch(patientsProvider);
    final mode = ref.watch(modeProvider);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    if (patients.hasError) {
      return Scaffold(
        body: Center(
          child: Text('Cannot reach the server. ${errorText(patients.error!)}'),
        ),
      );
    }
    if (patient == null) {
      return Scaffold(
        body: Center(
          child: patients.isLoading
              ? const CircularProgressIndicator()
              : const Text('No patients in this demo account.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [MV.current, Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.view_in_ar,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'MediVerse',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            if (wide) ...[
              const SizedBox(width: 18),
              InkWell(
                borderRadius: BorderRadius.circular(99),
                onTap: () => showProfileSheet(context, ref),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  child: Row(
                    children: [
                      Text(
                        patient.displayName,
                        style: const TextStyle(fontSize: 14, color: MV.muted),
                      ),
                      const SizedBox(width: 6),
                      const Pill('Synthetic'),
                      const Icon(Icons.expand_more, size: 18, color: MV.muted),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (tab == 0)
            SegmentedButton<String>(
              key: const Key('mode-switch'),
              showSelectedIcon: false,
              style: const ButtonStyle(visualDensity: VisualDensity.compact),
              segments: const [
                ButtonSegment(
                  value: 'body',
                  icon: Icon(Icons.accessibility_new, size: 16),
                  label: Text('Body'),
                ),
                ButtonSegment(
                  value: 'heart',
                  icon: Icon(Icons.favorite_border, size: 16),
                  label: Text('Heart'),
                ),
                ButtonSegment(
                  value: 'liver',
                  icon: Icon(Icons.water_drop_outlined, size: 16),
                  label: Text('Liver'),
                ),
              ],
              selected: {mode},
              onSelectionChanged: (s) {
                ref.read(focusProvider.notifier).set(null);
                ref.read(modeProvider.notifier).set(s.first);
              },
            ),
          if (tab < 2) ...[
            const SizedBox(width: 12),
            if (wide)
              FilledButton.icon(
                key: const Key('add-report'),
                style: FilledButton.styleFrom(
                  backgroundColor: MV.current,
                  foregroundColor: MV.bg,
                ),
                icon: const Icon(Icons.add),
                label: const Text(
                  'Add report',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                onPressed: () => showAddReport(context, ref, patient.id!),
              )
            else
              IconButton.filled(
                key: const Key('add-report'),
                tooltip: 'Add report',
                style: IconButton.styleFrom(
                  backgroundColor: MV.current,
                  foregroundColor: MV.bg,
                ),
                icon: const Icon(Icons.add),
                onPressed: () => showAddReport(context, ref, patient.id!),
              ),
          ],
          const SizedBox(width: 12),
          IconButton(
            key: const Key('profile-button'),
            tooltip: 'Profile',
            onPressed: () => showProfileSheet(context, ref),
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: MV.current.withValues(alpha: 0.2),
              child: Text(
                patient.displayName.isEmpty ? '?' : patient.displayName[0],
                style: const TextStyle(
                  color: MV.current,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: tab,
        children: const [BodyTab(), RecordsTab(), AssistantTab()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => ref.read(tabProvider.notifier).set(i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.accessibility_new_outlined),
            selectedIcon: Icon(Icons.accessibility_new),
            label: 'Body',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Records',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble),
            label: 'Assistant',
          ),
        ],
      ),
    );
  }
}
