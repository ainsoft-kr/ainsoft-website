import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ainsoft_website/modules/locale/data/keys.dart';
import 'package:ainsoft_website/modules/locale/data/services/localization_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocalizationService', () {
    tearDown(() => LocalizationService.changeLocale('ko'));

    group('tr & pick', () {
      test('returns Korean and English strings for known keys', () {
        LocalizationService.changeLocale('ko');
        expect(LocalizationService.tr(tkConnectionLost), '연결 끊김');
        expect(LocalizationService.isKorean, isTrue);
        expect(LocalizationService.pick(ko: '도입 문의', en: 'Contact'), '도입 문의');

        LocalizationService.changeLocale('en');
        expect(LocalizationService.tr(tkConnectionLost), 'CONNECTION LOST');
        expect(LocalizationService.isKorean, isFalse);
        expect(LocalizationService.pick(ko: '도입 문의', en: 'Contact'), 'Contact');
      });

      test('returns the key itself when it is unknown', () {
        expect(LocalizationService.tr('no.such.key'), 'no.such.key');
      });
    });

    group('supportedLocales', () {
      test('contains Korean and English without Arabic', () {
        final codes = LocalizationService.supportedLocales
            .map((l) => l.languageCode)
            .toList();
        expect(codes, containsAll(['ko', 'en']));
        expect(codes, isNot(contains('ar')));
      });
    });

    group('resolveLanguageCode', () {
      test('prefers valid saved language code', () {
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: 'en',
            platformLanguageCode: 'ko-KR',
          ),
          equals('en'),
        );
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: 'ko',
            platformLanguageCode: 'en-US',
          ),
          equals('ko'),
        );
      });

      test('falls back to Korean for invalid saved language code', () {
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: 'ar',
            platformLanguageCode: 'en-US',
          ),
          equals('ko'),
        );
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: 'invalid',
            platformLanguageCode: 'en-US',
          ),
          equals('ko'),
        );
      });

      test('detects platform locale on first visit', () {
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: null,
            platformLanguageCode: 'ko-KR',
          ),
          equals('ko'),
        );
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: null,
            platformLanguageCode: 'en-US',
          ),
          equals('en'),
        );
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: null,
            platformLanguageCode: 'ja-JP',
          ),
          equals('en'),
        );
      });

      test('defaults to Korean for empty or undefined platform locale', () {
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: null,
            platformLanguageCode: '',
          ),
          equals('ko'),
        );
        expect(
          LocalizationService.resolveLanguageCode(
            savedCode: null,
            platformLanguageCode: 'und',
          ),
          equals('ko'),
        );
      });
    });

    group('savedLanguageCode', () {
      test('falls through to platform locale when storage is unavailable', () {
        final expected = LocalizationService.resolveLanguageCode(
          savedCode: null,
          platformLanguageCode:
              WidgetsBinding.instance.platformDispatcher.locale.languageCode,
        );
        expect(LocalizationService.savedLanguageCode, equals(expected));
      });

      test('validates saved code against supported languages', () {
        final code = LocalizationService.savedLanguageCode;
        expect(LocalizationService.translations.containsKey(code), isTrue);
      });
    });

    group('fallbackLocale', () {
      test('is set to Korean', () {
        expect(LocalizationService.fallbackLocale, equals(const Locale('ko')));
      });
    });

    group('keys', () {
      test('contains Korean and English translations with matching keys', () {
        expect(LocalizationService.translations.containsKey('ko'), isTrue);
        expect(LocalizationService.translations.containsKey('en'), isTrue);
        expect(LocalizationService.translations.containsKey('ar'), isFalse);

        final koKeys = LocalizationService.translations['ko']!.keys.toSet();
        final enKeys = LocalizationService.translations['en']!.keys.toSet();

        expect(koKeys, isNotEmpty);
        expect(enKeys, isNotEmpty);
        expect(koKeys, equals(enKeys));
      });
    });

    group('changeLocale', () {
      test('ignores invalid language codes', () {
        LocalizationService.changeLocale('ko');
        expect(
          () => LocalizationService.changeLocale('invalid'),
          returnsNormally,
        );
        expect(LocalizationService.locale, equals(const Locale('ko')));
      });

      test('accepts ko and en', () {
        expect(() => LocalizationService.changeLocale('ko'), returnsNormally);
        expect(LocalizationService.locale, equals(const Locale('ko')));
        expect(() => LocalizationService.changeLocale('en'), returnsNormally);
        expect(LocalizationService.locale, equals(const Locale('en')));
      });
    });

    group('init', () {
      test('does not throw when called multiple times', () {
        expect(() {
          LocalizationService.init();
          LocalizationService.init();
          LocalizationService.init();
        }, returnsNormally);
      });
    });
  });
}
