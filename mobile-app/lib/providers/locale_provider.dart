import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class LocaleProvider with ChangeNotifier {
  final StorageService _storage = StorageService.instance;

  Locale _locale = const Locale('en', 'US');

  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';
  bool get isEnglish => _locale.languageCode == 'en';

  Future<void> initialize() async {
    final savedLocale = await _storage.getLocale();
    if (savedLocale != null) {
      if (savedLocale == 'ar') {
        _locale = const Locale('ar', 'SA');
      } else {
        _locale = const Locale('en', 'US');
      }
      notifyListeners();
    }
  }

  Future<void> setLocale(Locale locale) async {
    if (_locale == locale) return;

    _locale = locale;
    await _storage.saveLocale(locale.languageCode);
    notifyListeners();
  }

  Future<void> toggleLocale() async {
    if (isEnglish) {
      await setLocale(const Locale('ar', 'SA'));
    } else {
      await setLocale(const Locale('en', 'US'));
    }
  }
}
