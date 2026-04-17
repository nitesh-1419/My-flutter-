import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// App title
  ///
  /// In en, this message translates to:
  /// **'Instamart'**
  String get appName;

  /// Splash screen title
  ///
  /// In en, this message translates to:
  /// **'Instamart'**
  String get splashTitle;

  /// Splash subtitle
  ///
  /// In en, this message translates to:
  /// **'Quick Grocery Delivery'**
  String get splashSubtitle;

  /// Login welcome text
  ///
  /// In en, this message translates to:
  /// **'Welcome to Instamart'**
  String get welcomeLogin;

  /// Sign in subtitle
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get signInContinue;

  /// Email field label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// Password field label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// Login button text
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get loginButton;

  /// Link to register
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get noAccount;

  /// Register title
  ///
  /// In en, this message translates to:
  /// **'Join Instamart'**
  String get joinInstamart;

  /// Register subtitle
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccount;

  /// Name field label
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// Confirm password label
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// Register button
  ///
  /// In en, this message translates to:
  /// **'CREATE ACCOUNT'**
  String get createAccountButton;

  /// Link to login
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Login'**
  String get haveAccount;

  /// Bottom nav home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTab;

  /// Bottom nav wishlist
  ///
  /// In en, this message translates to:
  /// **'Wishlist'**
  String get wishlistTab;

  /// Bottom nav cart
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartTab;

  /// Bottom nav settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTab;

  /// Search field hint
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchHint;

  /// Settings appbar
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Dark mode toggle
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// Language option
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Logout button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// The label for the English language option in settings
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// The label for the Hindi language option in settings
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get hindi;

  /// Button label
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get addToCart;

  /// Section header
  ///
  /// In en, this message translates to:
  /// **'Premium Deals ✨'**
  String get premiumDeals;

  /// Section header
  ///
  /// In en, this message translates to:
  /// **'Popular this week'**
  String get popularThisWeek;

  /// Banner button
  ///
  /// In en, this message translates to:
  /// **'Go Premium'**
  String get goPremium;

  /// Header label
  ///
  /// In en, this message translates to:
  /// **'Delivering to'**
  String get deliveringTo;

  /// Default address
  ///
  /// In en, this message translates to:
  /// **'Indiranagar, Bengaluru'**
  String get deliveryAddress;

  /// Header chip
  ///
  /// In en, this message translates to:
  /// **'20-30 min'**
  String get deliveryTime;

  /// Header chip
  ///
  /// In en, this message translates to:
  /// **'Trusted stores'**
  String get trustedStores;

  /// Banner title
  ///
  /// In en, this message translates to:
  /// **'Fresh groceries in minutes'**
  String get promoTitle;

  /// Banner text
  ///
  /// In en, this message translates to:
  /// **'Save up to 35% on daily essentials with curated deals.'**
  String get promoSubtitle;

  /// Banner button
  ///
  /// In en, this message translates to:
  /// **'Explore offers'**
  String get exploreOffers;

  /// Toast message
  ///
  /// In en, this message translates to:
  /// **'Offers are landing soon.'**
  String get offersSoon;

  /// Empty state title
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get noProductsFound;

  /// Empty state subtitle
  ///
  /// In en, this message translates to:
  /// **'Try clearing filters or searching another item.'**
  String get clearFilters;

  /// Category filter
  ///
  /// In en, this message translates to:
  /// **'Premium Only'**
  String get premiumOnly;

  /// Success message
  ///
  /// In en, this message translates to:
  /// **'Upgraded to Premium! Enjoy exclusive perks ✨'**
  String get upgradedPremium;

  /// Greeting prefix
  ///
  /// In en, this message translates to:
  /// **'Hi, '**
  String get hiUser;

  /// Toast message
  ///
  /// In en, this message translates to:
  /// **'Login successful!'**
  String get loginSuccess;

  /// Toast message
  ///
  /// In en, this message translates to:
  /// **'Account created!'**
  String get registerSuccess;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Email required'**
  String get emailRequired;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Password too short'**
  String get passwordShort;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Name required'**
  String get nameRequired;

  /// Validation
  ///
  /// In en, this message translates to:
  /// **'Passwords don\'t match'**
  String get passwordsMismatch;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
