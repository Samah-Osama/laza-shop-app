// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'متجر لازا';

  @override
  String get toggleThemeTooltip => 'تبديل المظهر';

  @override
  String get toggleLanguage => 'English';

  @override
  String get signUpTitle => 'إنشاء حساب';

  @override
  String get signUpSubtitle => 'يرجى ملء البيانات أدناه للبدء';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get fullNameHint => 'أدخل اسمك الكامل';

  @override
  String get fullNameRequiredError => 'يرجى إدخال اسمك';

  @override
  String get fullNameCapitalError => 'يجب أن يبدأ الاسم بحرف كبير';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'example@domain.com';

  @override
  String get emailRequiredError => 'يرجى إدخال البريد الإلكتروني';

  @override
  String get emailInvalidError => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get passwordRequiredError => 'يرجى إدخال كلمة المرور';

  @override
  String get passwordLengthError => 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'كرر كلمة المرور';

  @override
  String get confirmPasswordRequiredError => 'يرجى تأكيد كلمة المرور';

  @override
  String get confirmPasswordMismatchError => 'كلمات المرور غير متطابقة';

  @override
  String get createAccountButton => 'إنشاء حساب';

  @override
  String get accountCreatedTitle => 'تم بنجاح!';

  @override
  String get accountCreatedMessage => 'لقد تم إنشاء حسابك بنجاح.';

  @override
  String get okButton => 'حسناً';
}
