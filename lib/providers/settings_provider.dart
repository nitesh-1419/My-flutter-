import 'package:flutter/material.dart';

enum AppLanguage { english, hindi }

extension LanguageExtension on AppLanguage {
  Locale get locale => switch (this) {
    AppLanguage.english => const Locale('en'),
    AppLanguage.hindi => const Locale('hi'),
  };
}

class SettingsProvider with ChangeNotifier {
  String _userName = 'Test User';
  String _userEmail = 'test@example.com';
  ThemeMode _themeMode = ThemeMode.light;
  bool _notificationsEnabled = true;
  bool _orderUpdatesEnabled = true;
  bool _promotionsEnabled = true;
  bool _biometricLockEnabled = false;
  bool _shareAnalyticsEnabled = true;
  AppLanguage _language = AppLanguage.english;

  String get userName => _userName;
  String get userEmail => _userEmail;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get orderUpdatesEnabled => _orderUpdatesEnabled;
  bool get promotionsEnabled => _promotionsEnabled;
  bool get biometricLockEnabled => _biometricLockEnabled;
  bool get shareAnalyticsEnabled => _shareAnalyticsEnabled;
  Locale get languageLocale => _language.locale;

  AppLanguage get language => _language;

  String get languageLabel {
    switch (_language) {
      case AppLanguage.english:
        return 'English';
      case AppLanguage.hindi:
        return 'Hindi';
    }
  }

  String get notificationsSummary {
    if (!_notificationsEnabled) {
      return 'All notifications are paused';
    }

    final activeItems = <String>[];

    if (_orderUpdatesEnabled) {
      activeItems.add('Order updates');
    }

    if (_promotionsEnabled) {
      activeItems.add('Offers');
    }

    return activeItems.join(', ');
  }

  String get privacySummary {
    final biometricLabel = _biometricLockEnabled
        ? 'Biometric lock on'
        : 'Biometric lock off';
    final analyticsLabel = _shareAnalyticsEnabled
        ? 'Analytics on'
        : 'Analytics off';

    return '$biometricLabel, $analyticsLabel';
  }

  void updateProfile({required String name, required String email}) {
    _userName = name.trim();
    _userEmail = email.trim();
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) {
      return;
    }

    _themeMode = mode;
    notifyListeners();
  }

  void setNotificationsEnabled(bool enabled) {
    _notificationsEnabled = enabled;

    if (enabled && !_orderUpdatesEnabled && !_promotionsEnabled) {
      _orderUpdatesEnabled = true;
      _promotionsEnabled = true;
    }

    notifyListeners();
  }

  void setOrderUpdatesEnabled(bool enabled) {
    _orderUpdatesEnabled = enabled;
    _syncNotificationToggle();
    notifyListeners();
  }

  void setPromotionsEnabled(bool enabled) {
    _promotionsEnabled = enabled;
    _syncNotificationToggle();
    notifyListeners();
  }

  void setBiometricLockEnabled(bool enabled) {
    _biometricLockEnabled = enabled;
    notifyListeners();
  }

  void setShareAnalyticsEnabled(bool enabled) {
    _shareAnalyticsEnabled = enabled;
    notifyListeners();
  }

  void setLanguage(AppLanguage language) {
    if (_language == language) {
      return;
    }

    _language = language;
    notifyListeners();
  }

  void _syncNotificationToggle() {
    _notificationsEnabled = _orderUpdatesEnabled || _promotionsEnabled;
  }
}
