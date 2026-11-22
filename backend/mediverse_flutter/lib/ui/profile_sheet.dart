import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import '../app/identity.dart';
import 'state.dart';
import 'theme.dart';

/// Profile: switch patient (synthetic dataset), edit personal details.
Future<void> showProfileSheet(BuildContext context, WidgetRef ref) =>
    showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: MV.surface,
        insetPadding: const EdgeInsets.all(24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620, maxHeight: 760),
          child: const _ProfileBody(),
        ),
      ),
    );

class _ProfileBody extends ConsumerStatefulWidget {
  const _ProfileBody();
  @override
  ConsumerState<_ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends ConsumerState<_ProfileBody> {
  String _query = '';
  final _height = TextEditingController();
  final _weight = TextEditingController();
  final _conditions = TextEditingController();
  final _allergies = TextEditingController();
  String? _blood;
  int? _loadedFor;
  bool _saving = false;
  String? _message;

  void _fill(PatientProfile p) {
    if (_loadedFor == p.patientId) return;
    _loadedFor = p.patientId;
    _height.text = p.heightCm == null ? '' : fmtNum(p.heightCm!);
    _weight.text = p.weightKg == null ? '' : fmtNum(p.weightKg!);
    _conditions.text = p.conditions ?? '';
    _allergies.text = p.allergies ?? '';
    _blood = p.bloodGroup;
  }

  void _select(Patient p) {
    ref.read(selectedPatientProvider.notifier).set(p.id);
    ref.read(cutoffProvider.notifier).set(null);
    ref.read(focusProvider.notifier).set(null);
    ref.read(modeProvider.notifier).set('body');
    setState(() => _message = null);
  }

  Future<void> _resetDemo(Patient p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset demo reports?'),
        content: Text(
          'This deletes the demo-library reports you added for ${p.displayName}, with their findings, '
          '3D layers and assistant history. The synthetic history and any uploaded reports are kept. '
          'This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    setState(() {
      _saving = true;
      _message = null;
    });
    try {
      final n = await ref.read(clientProvider).report.resetDemoLibrary(p.id!);
      refreshPatient(ref, p.id!);
      ref.read(cutoffProvider.notifier).set(null);
      ref.read(focusProvider.notifier).set(null);
      setState(
        () => _message = n == 0
            ? 'No demo reports to reset.'
            : 'Removed $n demo report(s).',
      );
    } catch (e) {
      setState(() => _message = errorText(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _save(PatientProfile p) async {
    setState(() {
      _saving = true;
      _message = null;
    });
    try {
      final updated = await ref
          .read(clientProvider)
          .profile
          .updateProfile(
            p.copyWith(
              heightCm: double.tryParse(_height.text.trim()),
              weightKg: double.tryParse(_weight.text.trim()),
              bloodGroup: _blood,
              conditions: _conditions.text,
              allergies: _allergies.text,
            ),
          );
      ref.invalidate(profileProvider(updated.patientId));
      setState(() => _message = 'Saved.');
    } catch (e) {
      setState(() => _message = errorText(e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final patients = ref.watch(patientsProvider).value ?? const <Patient>[];
    final active = ref.watch(activePatientProvider);
    final profile = active == null
        ? null
        : ref.watch(profileProvider(active.id!));
    final q = _query.toLowerCase();
    final matches = patients
        .where((p) => q.isEmpty || p.displayName.toLowerCase().contains(q))
        .take(q.isEmpty ? 8 : 30)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(24),
      shrinkWrap: true,
      children: [
        Row(
          children: [
            Text(
              'Profile',
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Patient (${patients.length} synthetic patients)',
          style: const TextStyle(color: MV.muted, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.search, size: 18),
            hintText: 'Search patients by name',
            isDense: true,
          ),
          onChanged: (v) => setState(() => _query = v.trim()),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final p in matches)
              ChoiceChip(
                avatar: (p.syntheaId ?? '').compareTo('GEN-0004') < 0
                    ? const Icon(Icons.star, size: 14, color: MV.amber)
                    : null,
                label: Text(p.displayName),
                selected: p.id == active?.id,
                onSelected: (_) => _select(p),
              ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          '★ Demo patients with reports you can add live.',
          style: TextStyle(color: MV.muted, fontSize: 12),
        ),
        const Divider(height: 32),
        if (active != null && profile != null)
          profile.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text(errorText(e)),
            data: (p) {
              _fill(p); // fills the fields first, so BMI reflects loaded values
              final h = double.tryParse(_height.text),
                  w = double.tryParse(_weight.text);
              final bmi = (h != null && w != null && h > 0)
                  ? w / ((h / 100) * (h / 100))
                  : null;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    active.displayName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Born ${fmtDate(active.birthDate)} · ${active.gender ?? '—'} · ${active.syntheaId ?? ''}',
                    style: const TextStyle(color: MV.muted),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _height,
                          decoration: const InputDecoration(
                            labelText: 'Height (cm)',
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _weight,
                          decoration: const InputDecoration(
                            labelText: 'Weight (kg)',
                          ),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _blood,
                          decoration: const InputDecoration(
                            labelText: 'Blood group',
                          ),
                          items: [
                            for (final b in const [
                              'O+',
                              'O-',
                              'A+',
                              'A-',
                              'B+',
                              'B-',
                              'AB+',
                              'AB-',
                            ])
                              DropdownMenuItem(value: b, child: Text(b)),
                          ],
                          onChanged: (v) => setState(() => _blood = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bmi == null
                        ? 'BMI —'
                        : 'BMI ${bmi.toStringAsFixed(1)} (calculated from height and weight)',
                    style: const TextStyle(color: MV.muted, fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _conditions,
                    decoration: const InputDecoration(
                      labelText: 'Known conditions (free text)',
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _allergies,
                    decoration: const InputDecoration(
                      labelText: 'Allergies (free text)',
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      FilledButton(
                        onPressed: _saving ? null : () => _save(p),
                        child: const Text('Save'),
                      ),
                      const SizedBox(width: 12),
                      if (_message != null)
                        Text(
                          _message!,
                          style: const TextStyle(color: MV.muted),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Profile details are not used to change the 3D anatomy.',
                    style: TextStyle(color: MV.muted, fontSize: 12),
                  ),
                ],
              );
            },
          ),
        if (active != null) ...[
          const Divider(height: 32),
          Row(
            children: [
              const Icon(Icons.restart_alt, size: 18, color: MV.amber),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Remove the demo-library reports you added for this patient, so they can be added again live.',
                  style: TextStyle(color: MV.muted),
                ),
              ),
              TextButton(
                key: const Key('reset-demo'),
                onPressed: _saving ? null : () => _resetDemo(active),
                child: const Text('Reset demo reports'),
              ),
            ],
          ),
        ],
        const Divider(height: 32),
        Row(
          children: [
            const Icon(Icons.science_outlined, size: 18, color: MV.muted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Demo account: ${ref.watch(identityProvider) ?? '—'} (synthetic data, not real sign-in)',
                style: const TextStyle(color: MV.muted),
              ),
            ),
            TextButton(
              onPressed: () {
                ref.read(selectedPatientProvider.notifier).set(null);
                ref.read(identityProvider.notifier).select(null);
                Navigator.pop(context);
              },
              child: const Text('Switch account'),
            ),
          ],
        ),
      ],
    );
  }
}
