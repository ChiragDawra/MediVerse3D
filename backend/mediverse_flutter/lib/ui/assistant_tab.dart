import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mediverse_client/mediverse_client.dart';

import 'state.dart';
import 'theme.dart';
import 'voice.dart';

/// Plain text for reading an answer aloud: boundary note first, then each
/// section with its heading. Citation chips are not read.
String answerToSpeech(GuidanceAnswer a) {
  final parts = <String>[];
  if (a.refused && (a.boundary ?? '').isNotEmpty) parts.add(a.boundary!);
  void section(String title, List<String> lines) {
    if (lines.isEmpty) return;
    parts.add('$title.');
    parts.addAll(lines.map((l) => RegExp(r'[.!?]$').hasMatch(l) ? l : '$l.'));
  }

  section('What the report says', a.whatReportSays);
  section('What the words mean', a.whatItMeans);
  section('What it does not tell us', a.whatItDoesNotTell);
  section('Questions for your clinician', a.questionsForClinician);
  return parts.join(' ');
}

/// Assistant: chat grounded in one reviewed report, with citations.
class AssistantTab extends ConsumerStatefulWidget {
  const AssistantTab({super.key});
  @override
  ConsumerState<AssistantTab> createState() => _AssistantTabState();
}

class _AssistantTabState extends ConsumerState<AssistantTab> {
  static const _suggestions = [
    'What does this finding mean?',
    'What changed since my previous report?',
    'Which sentence in my report says this?',
    'What questions could I ask my doctor?',
    'What is the difference between cancer stage and grade?',
  ];
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _messages = <(String, GuidanceAnswer?)>[];
  int? _reportId;
  int? _patientId;
  bool _picked = false; // user chose a report; otherwise follow the newest one
  bool _busy = false;
  final _voice = Voice();
  bool _listening = false;
  int? _speakingIndex;

  void _toggleListening() {
    if (_listening) {
      _voice.stopListening();
      return;
    }
    setState(() => _listening = true);
    _voice.listen(
      onText: (text) {
        if (!mounted) return;
        _input.text = text;
        _ask(text);
      },
      onEnd: () {
        if (mounted) setState(() => _listening = false);
      },
      onError: (message) {
        if (!mounted) return;
        setState(() => _listening = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      },
    );
  }

  void _toggleSpeaking(int index, GuidanceAnswer a) {
    if (_speakingIndex == index) {
      _voice.stopSpeaking();
      setState(() => _speakingIndex = null);
      return;
    }
    setState(() => _speakingIndex = index);
    _voice.speak(
      answerToSpeech(a),
      onEnd: () {
        if (mounted && _speakingIndex == index) {
          setState(() => _speakingIndex = null);
        }
      },
    );
  }

  Future<void> _ask(String q) async {
    final reportId = _reportId, patientId = _patientId;
    if (reportId == null || q.trim().isEmpty || _busy) return;
    _input.clear();
    setState(() {
      _messages.add((q.trim(), null));
      _busy = true;
    });
    try {
      final a = await ref
          .read(clientProvider)
          .guidance
          .askAboutReport(reportId, q.trim());
      if (!mounted || patientId != _patientId || _messages.isEmpty) return;
      setState(() => _messages[_messages.length - 1] = (q.trim(), a));
    } catch (e) {
      if (!mounted || patientId != _patientId || _messages.isEmpty) return;
      setState(() => _messages.removeLast());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorText(e))));
    } finally {
      if (mounted) setState(() => _busy = false);
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (_scroll.hasClients)
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
    }
  }

  @override
  void dispose() {
    _voice.stopListening();
    _voice.stopSpeaking();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pid = ref.watch(activePatientIdProvider);
    if (pid == null) return const SizedBox.shrink();
    if (pid != _patientId) {
      // Never show one patient's conversation under another patient.
      _patientId = pid;
      _voice.stopSpeaking();
      _speakingIndex = null;
      _messages.clear();
      _reportId = null;
      _picked = false;
    }
    final timeline = ref.watch(timelineProvider(pid));
    final ready = (timeline.value ?? const <ReportDetail>[])
        .where((d) => d.report.processingStatus == 'scene_ready')
        .toList();
    if (ready.isNotEmpty &&
        (!_picked || !ready.any((d) => d.report.id == _reportId))) {
      _reportId = ready.last.report.id;
    }
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 860),
        child: Column(
          children: [
            LayoutBuilder(
              builder: (context, c) {
                final narrow = c.maxWidth < 560;
                final title = Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline, color: MV.current),
                    const SizedBox(width: 10),
                    Text(
                      'Assistant',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                );
                final picker = ready.isEmpty
                    ? null
                    : DropdownButtonFormField<int>(
                        // initialValue is read once; re-create when the selection moves.
                        key: ValueKey('$pid-$_reportId'),
                        initialValue: _reportId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'About report',
                          isDense: true,
                        ),
                        items: [
                          for (final d in ready.reversed)
                            DropdownMenuItem(
                              value: d.report.id,
                              child: Text(
                                '${fmtShort(d.report.reportDate)} · ${d.report.title}',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (v) => setState(() {
                          _reportId = v;
                          _picked = true;
                        }),
                      );
                return Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: narrow
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            title,
                            if (picker != null) ...[
                              const SizedBox(height: 8),
                              picker,
                            ],
                          ],
                        )
                      : Row(
                          children: [
                            title,
                            const Spacer(),
                            if (picker != null)
                              SizedBox(width: 340, child: picker),
                          ],
                        ),
                );
              },
            ),
            Expanded(
              child: _messages.isEmpty
                  ? ListView(
                      padding: const EdgeInsets.all(24),
                      children: [
                        const SizedBox(height: 40),
                        const Icon(
                          Icons.forum_outlined,
                          size: 48,
                          color: MV.muted,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Ask what a term in your report means.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Answers use only the findings you confirmed in the selected report and cite the report sentence. '
                          'The assistant does not diagnose or give treatment advice.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: MV.muted, height: 1.4),
                        ),
                      ],
                    )
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      itemCount: _messages.length,
                      itemBuilder: (_, i) => _Turn(
                        question: _messages[i].$1,
                        answer: _messages[i].$2,
                        speaking: _speakingIndex == i,
                        onSpeak: _voice.canSpeak && _messages[i].$2 != null
                            ? () => _toggleSpeaking(i, _messages[i].$2!)
                            : null,
                      ),
                    ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final s in _suggestions)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(s),
                        onPressed: () => _ask(s),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: TextField(
                key: const Key('assistant-input'),
                controller: _input,
                enabled: _reportId != null,
                maxLength: 500,
                onSubmitted: _ask,
                decoration: InputDecoration(
                  hintText: _reportId == null
                      ? 'Review a report first'
                      : (_listening ? 'Listening…' : 'Ask about this report…'),
                  counterText: '',
                  prefixIcon: _voice.canListen
                      ? IconButton(
                          key: const Key('assistant-mic'),
                          tooltip: _listening
                              ? 'Stop listening'
                              : 'Ask by voice',
                          icon: Icon(
                            _listening ? Icons.mic : Icons.mic_none,
                            color: _listening ? MV.amber : MV.muted,
                          ),
                          onPressed: _reportId == null || _busy
                              ? null
                              : _toggleListening,
                        )
                      : null,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send_rounded, color: MV.current),
                    onPressed: () => _ask(_input.text),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Turn extends StatelessWidget {
  const _Turn({
    required this.question,
    required this.answer,
    this.speaking = false,
    this.onSpeak,
  });
  final String question;
  final GuidanceAnswer? answer;
  final bool speaking;
  final VoidCallback? onSpeak;

  @override
  Widget build(BuildContext context) {
    final a = answer;
    Widget section(String title, List<String> lines) => lines.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: MV.current,
                    fontSize: 13,
                  ),
                ),
                for (final l in lines)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text('• $l', style: const TextStyle(height: 1.4)),
                  ),
              ],
            ),
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: const EdgeInsets.only(top: 12, left: 48),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: MV.current.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(question),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.only(top: 8, right: 24),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MV.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: MV.line),
            ),
            child: a == null
                ? const SizedBox(width: 40, child: LinearProgressIndicator())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (a.refused)
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: MV.amber.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.info_outline,
                                color: MV.amber,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  a.boundary ?? '',
                                  style: const TextStyle(height: 1.4),
                                ),
                              ),
                            ],
                          ),
                        ),
                      section('What the report says', a.whatReportSays),
                      section('What the words mean', a.whatItMeans),
                      section('What it does not tell us', a.whatItDoesNotTell),
                      section(
                        'Questions for your clinician',
                        a.questionsForClinician,
                      ),
                      if (a.citations.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (final c in a.citations)
                              ActionChip(
                                avatar: const Icon(
                                  Icons.format_quote,
                                  size: 14,
                                ),
                                label: Text('Source ${c.findingKey}'),
                                onPressed: () => showDialog<void>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: Text('Source ${c.findingKey}'),
                                    content: Text(
                                      '“${c.quote}”${c.page != null ? '\n\nPage ${c.page}' : ''}',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        child: const Text('Close'),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Educational explanation, not a diagnosis · ${a.adapter == 'template-v1' ? 'fixed report-grounded text (no AI provider)' : a.adapter}',
                              style: const TextStyle(
                                color: MV.muted,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          if (onSpeak != null)
                            IconButton(
                              tooltip: speaking ? 'Stop reading' : 'Read aloud',
                              visualDensity: VisualDensity.compact,
                              icon: Icon(
                                speaking
                                    ? Icons.stop_circle_outlined
                                    : Icons.volume_up_outlined,
                                size: 20,
                                color: MV.current,
                              ),
                              onPressed: onSpeak,
                            ),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
