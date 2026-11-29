import 'dart:ui';

import '/core/infrastructure/storage/preferences_storage.dart';
import '/modules/locale/data/lang/lang.dart';

class LocalizationService {
  static const fallbackLocale = Locale('ko');

  static final Map<String, Map<String, String>> translations = {
    'ko': koreanTranslationsMap,
    'en': englishTranslationsMap,
  };

  static Locale _locale = fallbackLocale;

  static Locale get locale => _locale;

  static bool get isKorean => _locale.languageCode == 'ko';

  static List<Locale> get supportedLocales => translations.keys
      .map((languageCode) => Locale(languageCode))
      .toList(growable: false);

  static String resolveLanguageCode({
    String? savedCode,
    String? platformLanguageCode,
  }) {
    if (savedCode != null && savedCode.isNotEmpty) {
      if (translations.containsKey(savedCode)) {
        return savedCode;
      }
      return fallbackLocale.languageCode;
    }

    final normalized = platformLanguageCode?.trim().toLowerCase() ?? '';
    if (normalized.isEmpty || normalized == 'und') {
      return fallbackLocale.languageCode;
    }
    if (normalized == 'ko' ||
        normalized.startsWith('ko-') ||
        normalized.startsWith('ko_')) {
      return 'ko';
    }
    return 'en';
  }

  static String get savedLanguageCode {
    String? saved;
    try {
      saved = PreferencesStorage.instance.languageCode;
    } catch (_) {
      // Fall through to platform locale resolution when storage is unavailable.
    }

    return resolveLanguageCode(
      savedCode: saved,
      platformLanguageCode: PlatformDispatcher.instance.locale.languageCode,
    );
  }

  static void init() {
    _updateLocale(savedLanguageCode);
  }

  static void changeLocale(String languageCode) {
    if (!translations.containsKey(languageCode)) return;

    _updateLocale(languageCode);
    _saveLocale(languageCode);
  }

  static String tr(String key) {
    final current = translations[_locale.languageCode];
    final fallback = translations[fallbackLocale.languageCode];
    return current?[key] ?? fallback?[key] ?? key;
  }

  static String pick({required String ko, required String en}) {
    return isKorean ? ko : en;
  }

  static void _saveLocale(String languageCode) {
    try {
      PreferencesStorage.instance.languageCode = languageCode;
    } catch (_) {
      // Ignore persistence failures and keep the in-memory locale.
    }
  }

  static void _updateLocale(String languageCode) {
    _locale = Locale(languageCode);
  }
}
