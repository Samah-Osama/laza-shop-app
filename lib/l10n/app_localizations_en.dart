// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Laza Shop';

  @override
  String get toggleThemeTooltip => 'Toggle Theme';

  @override
  String get toggleLanguage => 'عربي';

  @override
  String get signUpTitle => 'Create Account';

  @override
  String get signUpSubtitle => 'Please fill in the details below to get started';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get fullNameRequiredError => 'Please enter your name';

  @override
  String get fullNameCapitalError => 'Name must start with a capital letter';

  @override
  String get emailLabel => 'Email Address';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get emailRequiredError => 'Please enter your email';

  @override
  String get emailInvalidError => 'Please enter a valid email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get passwordRequiredError => 'Please enter a password';

  @override
  String get passwordLengthError => 'Password must be at least 6 characters';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Repeat your password';

  @override
  String get confirmPasswordRequiredError => 'Please confirm your password';

  @override
  String get confirmPasswordMismatchError => 'Passwords do not match';

  @override
  String get createAccountButton => 'Sign Up';

  @override
  String get accountCreatedTitle => 'Success!';

  @override
  String get accountCreatedMessage => 'Your account has been created successfully.';

  @override
  String get okButton => 'OK';
}
