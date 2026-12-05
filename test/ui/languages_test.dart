import 'package:emplake/core/l10n/app_languages.dart';
import 'package:emplake/l10n/gen/app_localizations.dart';
import 'package:firebase_ui_localizations/firebase_ui_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('os 23 idiomas pedidos têm tradução e são únicos', () {
    final codes = appLanguages.map((l) => l.code).toList();
    expect(codes.length, 23);
    expect(codes.toSet().length, 23);
    final supported = AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    expect(supported.containsAll(codes), isTrue);
  });

  for (final lang in appLanguages) {
    testWidgets('${lang.code}: app, Material e login carregam', (tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(MaterialApp(
        locale: Locale(lang.code),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: appLocalizationsDelegates,
        home: Builder(builder: (c) {
          ctx = c;
          return const SizedBox();
        }),
      ));
      await tester.pumpAndSettle();

      expect(AppLocalizations.of(ctx).localeName, lang.code);
      expect(MaterialLocalizations.of(ctx).okButtonLabel, isNotEmpty);
      final fui = Localizations.of<FirebaseUILocalizations>(ctx, FirebaseUILocalizations);
      expect(fui, isNotNull);
      expect(fui!.labels.signInText, isNotEmpty);

      // Idiomas escritos da direita para a esquerda.
      final rtl = const {'ar', 'ur', 'pa'}.contains(lang.code);
      expect(Directionality.of(ctx), rtl ? TextDirection.rtl : TextDirection.ltr);
    });
  }

  testWidgets('idiomas sem firebase_ui usam nossos textos de login', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('vi'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: appLocalizationsDelegates,
      home: Builder(builder: (c) {
        ctx = c;
        return const SizedBox();
      }),
    ));
    await tester.pumpAndSettle();
    final fui = Localizations.of<FirebaseUILocalizations>(ctx, FirebaseUILocalizations)!;
    expect(fui.labels.passwordInputLabel, AppLocalizations.of(ctx).fuiPassword);
  });
}
