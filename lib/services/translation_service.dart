import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

class TranslationException implements Exception {
  const TranslationException(this.message);

  final String message;

  @override
  String toString() => message;
}

class TranslationService {
  TranslationService({http.Client? client})
      : _client = client ?? http.Client(),
        _ownsClient = client == null;

  static final Uri _endpoint = Uri.https(
    'api.mymemory.translated.net',
    '/get',
  );
  static const int _maxCharacters = 500;

  final http.Client _client;
  final bool _ownsClient;

  Future<String> translateEnglishToTelugu(String text) async {
    final trimmedText = text.trim();
    if (trimmedText.isEmpty) {
      throw const TranslationException('There is no text to translate.');
    }
    if (trimmedText.length > _maxCharacters) {
      throw const TranslationException(
        'Translations are limited to 500 characters at a time.',
      );
    }

    final uri = _endpoint.replace(
      queryParameters: {
        'q': trimmedText,
        'langpair': 'en|te',
      },
    );

    late final http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 20));
    } on TimeoutException {
      throw const TranslationException(
        'Translation timed out. Check your connection and try again.',
      );
    } on http.ClientException {
      throw const TranslationException(
        'Could not connect to the translation service. Check your connection.',
      );
    }

    if (response.statusCode != 200) {
      throw TranslationException(
        'Translation service returned HTTP ${response.statusCode}. Try again later.',
      );
    }

    late final Map<String, dynamic> payload;
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Unexpected response format.');
      }
      payload = decoded;
    } on FormatException {
      throw const TranslationException(
        'The translation service returned an invalid response.',
      );
    }

    final status = payload['responseStatus'];
    final responseData = payload['responseData'];
    final translatedText =
        responseData is Map<String, dynamic>
            ? responseData['translatedText']
            : null;

    if (status != 200 || translatedText is! String) {
      final details = payload['responseDetails'];
      throw TranslationException(
        details is String && details.isNotEmpty
            ? 'Translation failed: $details'
            : 'The translation service could not translate this message.',
      );
    }

    final result = translatedText.trim();
    if (result.isEmpty) {
      throw const TranslationException(
        'The translation service returned an empty translation.',
      );
    }
    return result;
  }

  void dispose() {
    if (_ownsClient) _client.close();
  }
}
