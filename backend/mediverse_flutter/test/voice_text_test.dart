import 'package:flutter_test/flutter_test.dart';
import 'package:mediverse/ui/assistant_tab.dart';
import 'package:mediverse/ui/voice.dart';
import 'package:mediverse_client/mediverse_client.dart';

GuidanceAnswer _answer({bool refused = false, String? boundary}) =>
    GuidanceAnswer(
      reportId: 1,
      question: 'What does this mean?',
      refused: refused,
      boundary: boundary,
      whatReportSays: ['Grade II fatty infiltration of liver'],
      whatItMeans: ['Fatty liver means extra fat is stored in liver cells.'],
      whatItDoesNotTell: const [],
      questionsForClinician: ['Should this be checked again?'],
      citations: [
        GuidanceCitation(
          findingKey: 'f1',
          quote: 'Impression: Grade II fatty infiltration of liver.',
        ),
      ],
      adapter: 'template-v1',
      disclaimer: 'Educational only.',
    );

void main() {
  test(
    'read-aloud text has headings and sentences, skips empty sections and citations',
    () {
      final text = answerToSpeech(_answer());
      expect(
        text,
        'What the report says. Grade II fatty infiltration of liver. '
        'What the words mean. Fatty liver means extra fat is stored in liver cells. '
        'Questions for your clinician. Should this be checked again?',
      );
      expect(text, isNot(contains('What it does not tell us')));
      expect(text, isNot(contains('Impression:')));
    },
  );

  test('boundary message is read first when the assistant declines', () {
    final text = answerToSpeech(
      _answer(refused: true, boundary: 'I cannot recommend a dose.'),
    );
    expect(text, startsWith('I cannot recommend a dose.'));
  });

  test('voice reports unavailable off the web', () {
    final voice = Voice();
    expect(voice.canListen, isFalse);
    expect(voice.canSpeak, isFalse);
  });
}
