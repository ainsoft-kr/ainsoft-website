import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../data/models/language_model.dart';
import '../data/services/localization_service.dart';

class LocalizationViewModel extends ChangeNotifier {
  LocalizationViewModel() {
    _initializeLanguage();
  }

  static const List<LanguageModel> supportedLanguages = [
    LanguageModel('한국어', 'ko', 'KR'),
    LanguageModel('English', 'en', 'US'),
  ];

  late LanguageModel _language;

  LanguageModel get language => _language;
  Locale get locale => LocalizationService.locale;
  bool get isKorean => LocalizationService.isKorean;

  void _initializeLanguage() {
    final savedCode = LocalizationService.savedLanguageCode;
    _language = supportedLanguages.firstWhere(
      (lang) => lang.code == savedCode,
      orElse: () => supportedLanguages.first,
    );
    selectLanguage(_language);
  }

  Future<void> selectLanguage(LanguageModel languageModel) async {
    _language = languageModel;
    LocalizationService.changeLocale(languageModel.code);
    notifyListeners();
    try {
      await initializeDateFormatting(languageModel.code, null);
    } catch (_) {
      // Fall back gracefully without blocking UI update.
    }
  }

  Future<void> selectLanguageCode(String code) async {
    final match = supportedLanguages.where((lang) => lang.code == code);
    if (match.isEmpty) return;
    if (_language.code == code && locale.languageCode == code) return;
    await selectLanguage(match.first);
  }

  void onChange(LanguageModel? value) {
    if (value == null) return;
    _language = value;
    notifyListeners();
  }

  void saveLanguageChange() {
    LocalizationService.changeLocale(_language.code);
    notifyListeners();
  }

  void dismiss() {
    final currentLocale = LocalizationService.locale.languageCode;
    _language = supportedLanguages.firstWhere(
      (element) => currentLocale == element.code,
      orElse: () => supportedLanguages.first,
    );
    notifyListeners();
  }
}
