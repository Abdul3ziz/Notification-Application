import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  late Map<String, String> _localizedStrings;

  Future<bool> load() async {
    String jsonString = await rootBundle.loadString(
      'assets/lang/${locale.languageCode}.json',
    );
    Map<String, dynamic> jsonMap = json.decode(jsonString);

    _localizedStrings = jsonMap.map((key, value) {
      return MapEntry(key, value.toString());
    });

    return true;
  }

  String translate(String key) {
    return _localizedStrings[key] ?? key;
  }

  // Common translations
  String get appName => translate('app_name');
  String get ok => translate('ok');
  String get cancel => translate('cancel');
  String get save => translate('save');
  String get delete => translate('delete');
  String get edit => translate('edit');
  String get close => translate('close');
  String get yes => translate('yes');
  String get no => translate('no');
  String get loading => translate('loading');
  String get error => translate('error');
  String get success => translate('success');

  // Auth
  String get login => translate('login');
  String get register => translate('register');
  String get logout => translate('logout');
  String get email => translate('email');
  String get password => translate('password');
  String get confirmPassword => translate('confirm_password');
  String get displayName => translate('display_name');
  String get forgotPassword => translate('forgot_password');
  String get dontHaveAccount => translate('dont_have_account');
  String get alreadyHaveAccount => translate('already_have_account');
  String get signInWithGoogle => translate('sign_in_with_google');
  String get signInWithApple => translate('sign_in_with_apple');
  String get signInWithTwitter => translate('sign_in_with_twitter');

  // Reminders
  String get reminders => translate('reminders');
  String get createReminder => translate('create_reminder');
  String get editReminder => translate('edit_reminder');
  String get deleteReminder => translate('delete_reminder');
  String get reminderTitle => translate('reminder_title');
  String get reminderDescription => translate('reminder_description');
  String get scheduledTime => translate('scheduled_time');
  String get recurrence => translate('recurrence');
  String get category => translate('category');
  String get noReminders => translate('no_reminders');
  String get todayReminders => translate('today_reminders');
  String get upcomingReminders => translate('upcoming_reminders');

  // Recurrence types
  String get none => translate('none');
  String get daily => translate('daily');
  String get weekly => translate('weekly');
  String get monthly => translate('monthly');
  String get custom => translate('custom');

  // Categories
  String get categories => translate('categories');
  String get work => translate('work');
  String get personal => translate('personal');
  String get health => translate('health');
  String get finance => translate('finance');
  String get education => translate('education');
  String get other => translate('other');

  // Settings
  String get settings => translate('settings');
  String get language => translate('language');
  String get notifications => translate('notifications');
  String get theme => translate('theme');
  String get about => translate('about');
  String get disclaimer => translate('disclaimer');

  // Broadcasts
  String get broadcasts => translate('broadcasts');
  String get noBroadcasts => translate('no_broadcasts');

  // Errors
  String get errorLoadingData => translate('error_loading_data');
  String get errorCreatingReminder => translate('error_creating_reminder');
  String get errorUpdatingReminder => translate('error_updating_reminder');
  String get errorDeletingReminder => translate('error_deleting_reminder');
  String get noInternetConnection => translate('no_internet_connection');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    AppLocalizations localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
