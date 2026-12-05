import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

import '../../l10n/gen/app_localizations.dart';

/// Um idioma do app: código, bandeira (país ISO) e o nome no próprio idioma.
typedef AppLanguage = ({String code, String country, String name});

/// Os 23 idiomas pedidos no Trabalho 2, em ordem alfabética do nome em inglês.
const appLanguages = <AppLanguage>[
  (code: 'ar', country: 'SA', name: 'العربية'),
  (code: 'bn', country: 'BD', name: 'বাংলা'),
  (code: 'zh', country: 'CN', name: '中文'),
  (code: 'de', country: 'DE', name: 'Deutsch'),
  (code: 'en', country: 'US', name: 'English'),
  (code: 'fil', country: 'PH', name: 'Filipino'),
  (code: 'fr', country: 'FR', name: 'Français'),
  (code: 'hi', country: 'IN', name: 'हिन्दी'),
  (code: 'id', country: 'ID', name: 'Bahasa Indonesia'),
  (code: 'it', country: 'IT', name: 'Italiano'),
  (code: 'jv', country: 'ID', name: 'Basa Jawa'),
  (code: 'ja', country: 'JP', name: '日本語'),
  (code: 'ko', country: 'KR', name: '한국어'),
  (code: 'ml', country: 'IN', name: 'മലയാളം'),
  // Panjabi ocidental: escrita Shahmukhi (alfabeto árabe), falado no Paquistão.
  (code: 'pa', country: 'PK', name: 'پنجابی'),
  (code: 'pl', country: 'PL', name: 'Polski'),
  (code: 'pt', country: 'BR', name: 'Português'),
  (code: 'ru', country: 'RU', name: 'Русский'),
  (code: 'es', country: 'ES', name: 'Español'),
  (code: 'ta', country: 'IN', name: 'தமிழ்'),
  (code: 'tr', country: 'TR', name: 'Türkçe'),
  (code: 'ur', country: 'PK', name: 'اردو'),
  (code: 'vi', country: 'VN', name: 'Tiếng Việt'),
];

AppLanguage languageFor(String code) =>
    appLanguages.firstWhere((l) => l.code == code, orElse: () => appLanguages.firstWhere((l) => l.code == 'en'));

/// Idiomas que o Flutter não traz (javanês) ou traz em outra escrita (o `pa`
/// do Flutter é o panjabi oriental, em gurmukhi, da esquerda para a direita).
/// Os textos padrão dos botões e a direção do texto vêm do idioma parecido.
const _materialAliases = {'jv': Locale('id'), 'pa': Locale('ur')};

class _AliasDelegate<T> extends LocalizationsDelegate<T> {
  const _AliasDelegate(this.base);

  final LocalizationsDelegate<T> base;

  @override
  bool isSupported(Locale locale) => _materialAliases.containsKey(locale.languageCode);

  @override
  Future<T> load(Locale locale) => base.load(_materialAliases[locale.languageCode]!);

  @override
  bool shouldReload(covariant LocalizationsDelegate<T> old) => false;
}

/// Delegates do app, na ordem: os apelidos acima vêm antes dos do Flutter
/// (o primeiro que aceita o idioma é o usado).
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  _AliasDelegate<MaterialLocalizations>(GlobalMaterialLocalizations.delegate),
  _AliasDelegate<CupertinoLocalizations>(GlobalCupertinoLocalizations.delegate),
  _AliasDelegate<WidgetsLocalizations>(GlobalWidgetsLocalizations.delegate),
  ...AppLocalizations.localizationsDelegates,
  _FirebaseUiDelegate(),
];

/// Textos da tela de login do firebase_ui. O pacote só traduz parte dos
/// idiomas; nos outros (bengali, filipino, javanês, malaiala, panjabi, tâmil,
/// urdu e vietnamita) os textos vêm dos nossos ARB (chaves `fui...`).
class _FirebaseUiDelegate extends LocalizationsDelegate<FirebaseUILocalizations> {
  const _FirebaseUiDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<FirebaseUILocalizations> load(Locale locale) {
    if (FirebaseUILocalizations.delegate.isSupported(locale)) return FirebaseUILocalizations.delegate.load(locale);
    final l10n = lookupAppLocalizations(
      AppLocalizations.supportedLocales.any((l) => l.languageCode == locale.languageCode) ? locale : const Locale('en'),
    );
    return SynchronousFuture(FirebaseUILocalizations(locale, _AppFirebaseLabels(l10n)));
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<FirebaseUILocalizations> old) => false;
}

class _AppFirebaseLabels extends DefaultLocalizations {
  const _AppFirebaseLabels(this.l);

  final AppLocalizations l;

  @override
  String get signInText => l.fuiSignIn;
  @override
  String get registerText => l.fuiRegister;
  @override
  String get signInActionText => l.fuiSignIn;
  @override
  String get registerActionText => l.fuiRegister;
  @override
  String get emailInputLabel => l.fuiEmail;
  @override
  String get passwordInputLabel => l.fuiPassword;
  @override
  String get confirmPasswordInputLabel => l.fuiConfirmPassword;
  @override
  String get forgotPasswordButtonLabel => l.fuiForgotPassword;
  @override
  String get forgotPasswordViewTitle => l.fuiForgotPasswordTitle;
  @override
  String get forgotPasswordHintText => l.fuiForgotPasswordHint;
  @override
  String get resetPasswordButtonLabel => l.fuiResetPassword;
  @override
  String get goBackButtonLabel => l.fuiGoBack;
  @override
  String get passwordResetEmailSentText => l.fuiResetEmailSent;
  @override
  String get signInWithGoogleButtonText => l.fuiSignInWithGoogle;
  @override
  String get emailIsRequiredErrorText => l.fuiEmailRequired;
  @override
  String get isNotAValidEmailErrorText => l.fuiEmailInvalid;
  @override
  String get passwordIsRequiredErrorText => l.fuiPasswordRequired;
  @override
  String get confirmPasswordIsRequiredErrorText => l.fuiConfirmPasswordRequired;
  @override
  String get confirmPasswordDoesNotMatchErrorText => l.fuiPasswordsDontMatch;
  @override
  String get wrongOrNoPasswordErrorText => l.fuiWrongPassword;
  @override
  String get userNotFoundErrorText => l.fuiUserNotFound;
  @override
  String get emailTakenErrorText => l.fuiEmailTaken;
  @override
  String get weakPasswordErrorText => l.fuiWeakPassword;
  @override
  String get unknownError => l.fuiUnknownError;
}

/// Código seguro para o `intl`: o panjabi ocidental usa os formatos do urdu
/// (mesma escrita) e idiomas sem dados de número/data (javanês) usam o
/// inglês em vez de lançar erro.
String intlNumberLocale(String locale) => _intlLocale(locale, NumberFormat.localeExists);
String intlDateLocale(String locale) => _intlLocale(locale, DateFormat.localeExists);

String _intlLocale(String locale, bool Function(String) exists) {
  final code = locale.startsWith('pa') ? 'ur' : locale;
  return exists(code) ? code : 'en';
}
