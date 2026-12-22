import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mini_chat/services/translation_service.dart';

void main() {
  group('TranslationService', () {
    test('requests an English-to-Telugu translation', () async {
      Uri? requestedUri;
      final client = MockClient((request) async {
        requestedUri = request.url;
        return http.Response(
          jsonEncode({
            'responseStatus': 200,
            'responseData': {'translatedText': 'హలో'},
          }),
          200,
        );
      });
      final service = TranslationService(client: client);
      addTearDown(client.close);

      final result = await service.translateEnglishToTelugu(' Hello ');

      expect(result, 'హలో');
      expect(requestedUri?.queryParameters['q'], 'Hello');
      expect(requestedUri?.queryParameters['langpair'], 'en|te');
    });

    test('reports service errors instead of returning a fallback', () async {
      final client = MockClient(
        (_) async => http.Response(
          jsonEncode({
            'responseStatus': 403,
            'responseDetails': 'Daily limit reached',
          }),
          200,
        ),
      );
      final service = TranslationService(client: client);
      addTearDown(client.close);

      await expectLater(
        service.translateEnglishToTelugu('Hello'),
        throwsA(
          isA<TranslationException>().having(
            (error) => error.message,
            'message',
            contains('Daily limit reached'),
          ),
        ),
      );
    });

    test('rejects empty text and text over 500 characters', () async {
      final client = MockClient((_) async => http.Response('', 200));
      final service = TranslationService(client: client);
      addTearDown(client.close);

      await expectLater(
        service.translateEnglishToTelugu('   '),
        throwsA(isA<TranslationException>()),
      );
      await expectLater(
        service.translateEnglishToTelugu('a' * 501),
        throwsA(isA<TranslationException>()),
      );
    });
  });
}
