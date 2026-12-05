import 'package:emplake/core/l10n/locale_controller.dart';
import 'package:emplake/core/theme/game_palette.dart';
import 'package:emplake/core/ui/corner_buttons.dart';
import 'package:emplake/features/game/data/solved_repository.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/token.dart';
import 'package:emplake/features/game/state/game_controller.dart';
import 'package:emplake/features/game/ui/drag_support.dart';
import 'package:emplake/features/game/ui/game_page.dart';
import 'package:emplake/features/ranking/leaderboard_repository.dart';
import 'package:emplake/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Botões e peças precisam de pelo menos 48 x 48 para o dedo (Material/Android).
void main() {
  Future<ProviderContainer> pumpGame(WidgetTester tester, Size size, {Locale locale = const Locale('pt')}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'tutorial.seen': true});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        solvedRepositoryProvider.overrideWithValue(null),
        leaderboardRepositoryProvider.overrideWithValue(null),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(extensions: [GamePalette.forVariant(ThemeVariant.felt)]),
          home: const Scaffold(
            body: Stack(
              children: [
                GamePage(),
                Positioned(top: 8, left: 8, child: ThemeModeToggleButton()),
                Positioned(top: 8, right: 8, child: AudioButtons()),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    return container;
  }

  // Tira a página da árvore e deixa as animações terminarem.
  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 2));
  }

  // A fonte dos testes desenha cada letra como um quadrado, bem mais largo que
  // a fonte real; em 320 px isso faz "VERIFICAR" estourar só no teste (no
  // navegador o botão tem 169 px). Este teste mede toque, não esse estouro.
  Future<void> ignoringTestFontOverflow(Future<void> Function() body) async {
    final original = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      original?.call(details);
    };
    try {
      await body();
    } finally {
      FlutterError.onError = original;
    }
  }

  Iterable<Size> sizesOf<T>(WidgetTester tester) => find
      .byWidgetPredicate((w) => w is Draggable<PiecePayload> && w.data is T)
      .evaluate()
      .map((e) => (e.renderObject! as RenderBox).size);

  for (final size in const [Size(360, 740), Size(320, 640), Size(1280, 800)]) {
    testWidgets('jogo em ${size.width.toInt()} px: tudo com área de toque de 48 px', (tester) async {
      await ignoringTestFontOverflow(() async {
        final container = await pumpGame(tester, size);
        final handle = tester.ensureSemantics();

        // Abas de nível, botões dos cantos, Pular/Limpar/Verificar.
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));

        // Peças da paleta e o "=": arrastáveis, sem ação de semântica, então medidas à parte.
        final palette = sizesOf<NewPiece>(tester).toList();
        expect(palette, isNotEmpty);
        for (final piece in palette) {
          expect(piece.width, greaterThanOrEqualTo(48), reason: '$piece');
          expect(piece.height, greaterThanOrEqualTo(48), reason: '$piece');
        }

        // Peça já no tabuleiro: na altura, o toque (toque duplo remove) tem 48 px.
        container.read(gameControllerProvider(Level.easy).notifier).insertPiece(TokenKind.plus, 1);
        await tester.pump(const Duration(seconds: 1));
        final board = sizesOf<PlacedPiece>(tester).toList();
        expect(board, hasLength(1));
        expect(board.single.height, greaterThanOrEqualTo(48));
        expect(tester.takeException(), isNull);
        handle.dispose();
        await unmount(tester);
      });
    });
  }

  testWidgets('abas de nível com 48 px também em alemão e árabe', (tester) async {
    await ignoringTestFontOverflow(() async {
      for (final locale in const [Locale('de'), Locale('ar')]) {
        await pumpGame(tester, const Size(320, 640), locale: locale);
        final handle = tester.ensureSemantics();
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        expect(tester.takeException(), isNull);
        handle.dispose();
        await unmount(tester);
      }
    });
  });
}
