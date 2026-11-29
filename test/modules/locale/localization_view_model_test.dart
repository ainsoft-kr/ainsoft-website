import 'package:flutter_test/flutter_test.dart';
import 'package:ainsoft_website/modules/locale/controllers/localization_view_model.dart';
import 'package:ainsoft_website/modules/locale/data/models/language_model.dart';
import 'package:ainsoft_website/modules/locale/data/services/localization_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocalizationViewModel', () {
    late LocalizationViewModel viewModel;

    setUp(() {
      LocalizationService.init();
      viewModel = LocalizationViewModel();
    });

    tearDown(() {
      viewModel.dispose();
      LocalizationService.changeLocale('ko');
    });

    group('supportedLanguages', () {
      test('contains Korean and English', () {
        expect(LocalizationViewModel.supportedLanguages.length, equals(2));

        final codes = LocalizationViewModel.supportedLanguages
            .map((l) => l.code)
            .toList();
        expect(codes, equals(['ko', 'en']));
      });

      test('contains valid LanguageModel objects', () {
        for (final lang in LocalizationViewModel.supportedLanguages) {
          expect(lang.name, isNotEmpty);
          expect(lang.code, isNotEmpty);
          expect(lang.countryCode, isNotEmpty);
        }
      });
    });

    group('selectLanguage & selectLanguageCode', () {
      test('switches to English and notifies listeners', () async {
        var notified = 0;
        viewModel.addListener(() => notified++);

        final english = LocalizationViewModel.supportedLanguages.firstWhere(
          (lang) => lang.code == 'en',
        );

        await viewModel.selectLanguage(english);

        expect(viewModel.language.code, equals('en'));
        expect(viewModel.language.name, equals('English'));
        expect(viewModel.isKorean, isFalse);
        expect(notified, greaterThan(0));
      });

      test('switches back to Korean via selectLanguageCode', () async {
        await viewModel.selectLanguageCode('en');
        expect(viewModel.language.code, equals('en'));

        await viewModel.selectLanguageCode('ko');
        expect(viewModel.language.code, equals('ko'));
        expect(viewModel.language.name, equals('한국어'));
        expect(viewModel.isKorean, isTrue);
      });
    });

    group('onChange, saveLanguageChange & dismiss', () {
      test('updates language on onChange and reverts on dismiss', () async {
        await viewModel.selectLanguageCode('ko');
        final english = LocalizationViewModel.supportedLanguages.firstWhere(
          (lang) => lang.code == 'en',
        );

        viewModel.onChange(english);
        expect(viewModel.language.code, equals('en'));

        viewModel.onChange(null);
        expect(viewModel.language.code, equals('en'));

        viewModel.dismiss();
        expect(viewModel.language.code, equals('ko'));
      });

      test('saveLanguageChange updates active locale without throwing', () {
        final english = LocalizationViewModel.supportedLanguages.firstWhere(
          (lang) => lang.code == 'en',
        );

        viewModel.onChange(english);
        expect(() => viewModel.saveLanguageChange(), returnsNormally);
        expect(LocalizationService.locale.languageCode, equals('en'));
      });
    });

    group('initialization', () {
      test('initializes with supported LanguageModel', () {
        expect(viewModel.language, isA<LanguageModel>());
        final codes = LocalizationViewModel.supportedLanguages.map(
          (l) => l.code,
        );
        expect(codes, contains(viewModel.language.code));
      });
    });
  });
}
