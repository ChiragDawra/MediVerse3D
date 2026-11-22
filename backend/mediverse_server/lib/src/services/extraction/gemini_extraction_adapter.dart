import 'dart:convert';

import 'package:http/http.dart' as http;

import 'extraction_adapter.dart';

/// Gemini document extraction over the REST `generateContent` API with inline
/// PDF/image data and a strict JSON response schema.
///
/// Status: implemented but NOT exercised in this slice (no API key was
/// available). It is only selected when `GEMINI_API_KEY` is set on the server.
/// Confirm pricing, rate limits and data-handling terms before uploading any
/// non-synthetic document.
class GeminiExtractionAdapter implements ExtractionAdapter {
  GeminiExtractionAdapter({
    required String apiKey,
    required this.model,
    http.Client? httpClient,
  }) : _apiKey = apiKey, // ignore: prefer_initializing_formals
       _http = httpClient ?? http.Client();

  final String _apiKey;
  final String model;
  final http.Client _http;

  @override
  String get name => 'gemini';

  @override
  String get version => 'gemini:$model:v1';

  @override
  Future<ExtractionResult> extract(ExtractionInput input) async {
    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models/$model:generateContent',
    );
    final body = {
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': extractionPrompt},
            {
              'inline_data': {
                'mime_type': input.mimeType,
                'data': base64Encode(input.bytes),
              },
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0,
        'responseMimeType': 'application/json',
        'responseSchema': extractionJsonSchema,
      },
    };

    final http.Response resp;
    try {
      resp = await _http
          .post(
            uri,
            headers: {
              'content-type': 'application/json',
              'x-goog-api-key': _apiKey,
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 90));
    } catch (e) {
      return _failed('Extraction provider unavailable (${e.runtimeType}).');
    }
    if (resp.statusCode != 200) {
      // Do not log the response body: it may echo document content.
      return _failed('Extraction provider returned HTTP ${resp.statusCode}.');
    }

    try {
      final decoded = jsonDecode(resp.body) as Map<String, dynamic>;
      final text =
          (((decoded['candidates'] as List).first as Map)['content']
                      as Map)['parts']
                  .first['text']
              as String;
      final json = jsonDecode(text) as Map<String, dynamic>;
      // No independent text layer: quotes are flagged for user verification.
      return ExtractionResult.fromJson(json, adapter: name, version: version);
    } catch (_) {
      return _failed(
        'Extraction response did not match the required JSON schema.',
      );
    }
  }

  ExtractionResult _failed(String why) => ExtractionResult(
    adapter: name,
    version: version,
    findings: const [],
    unsupported: true,
    warnings: [
      why,
      'Nothing was extracted. You can retry or enter findings manually.',
    ],
  );
}
