import 'package:emplake/core/l10n/locale_controller.dart';
import 'package:emplake/core/theme/game_palette.dart';
import 'package:emplake/features/game/ui/tutorial.dart';
import 'package:emplake/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> pumpHost(WidgetTester tester, {Size size = const Size(360, 740), Locale locale = const Locale('pt')}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(extensions: [GamePalette.forVariant(ThemeVariant.felt)]),
          home: Consumer(
            builder: (context, ref, _) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => showTutorialOnFirstVisit(context, ref),
                  child: const Text('abrir'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return container;
  }

  testWidgets('passa pelos três passos e fecha em "Jogar!"', (tester) async {
    await pumpHost(tester);
    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Primeira partida'), findsOneWidget);
    expect(find.text('Passo 1 de 3'), findsOneWidget);
    // A animação roda o ciclo todo sem erro de layout.
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 170));
    }

    await tester.tap(find.text('Próximo'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Passo 2 de 3'), findsOneWidget);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 170));
    }

    await tester.tap(find.text('Voltar'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Passo 1 de 3'), findsOneWidget);

    await tester.tap(find.text('Próximo'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Próximo'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Passo 3 de 3'), findsOneWidget);
    expect(find.text('6 = 6  ✓'), findsOneWidget);
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 170));
    }

    await tester.tap(find.text('Jogar!'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Primeira partida'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('só abre sozinho na primeira visita', (tester) async {
    final container = await pumpHost(tester);
    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Primeira partida'), findsOneWidget);
    expect(container.read(sharedPreferencesProvider).getBool('tutorial.seen'), isTrue);

    await tester.tap(find.text('Pular'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Primeira partida'), findsNothing);

    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Primeira partida'), findsNothing);
  });

  testWidgets('cabe num celular pequeno e em árabe (direita para a esquerda)', (tester) async {
    await pumpHost(tester, size: const Size(300, 560), locale: const Locale('ar'));
    await tester.tap(find.text('abrir'));
    await tester.pump(const Duration(milliseconds: 300));
    for (var step = 0; step < 3; step++) {
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 170));
      }
      expect(tester.takeException(), isNull);
      if (step < 2) {
        await tester.tap(find.byType(FilledButton));
        await tester.pump(const Duration(milliseconds: 300));
      }
    }
  });
}
