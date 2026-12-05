import 'package:emplake/core/l10n/locale_controller.dart';
import 'package:emplake/features/auth/guest_mode.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/latex.dart';
import 'package:emplake/features/game/domain/judge.dart';
import 'package:emplake/features/game/domain/token.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> containerWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)]);
    addTearDown(container.dispose);
    return container;
  }

  test('modo visitante liga, fica salvo e desliga', () async {
    final container = await containerWith({});
    expect(container.read(guestModeProvider), isFalse);
    container.read(guestModeProvider.notifier).enter();
    expect(container.read(guestModeProvider), isTrue);
    expect(container.read(sharedPreferencesProvider).getBool('guestMode'), isTrue);
    container.read(guestModeProvider.notifier).leave();
    expect(container.read(guestModeProvider), isFalse);
  });

  test('resolvidos do visitante ficam no aparelho', () async {
    final container = await containerWith({});
    final progress = container.read(guestProgressProvider);
    progress.save({
      Level.easy: {'1234', '2024'},
      Level.hard: {'9999'},
    });
    final loaded = progress.load();
    expect(loaded[Level.easy], {'1234', '2024'});
    expect(loaded[Level.hard], {'9999'});
    expect(loaded[Level.advanced], isEmpty);
  });

  test('dado corrompido não quebra o jogo', () async {
    final container = await containerWith({'guestSolved': '{não é json'});
    expect(container.read(guestProgressProvider).load().values.every((s) => s.isEmpty), isTrue);
  });

  test('divisão aparece como n/m no LaTeX', () {
    var id = 0;
    Token t(TokenKind kind, [int? value]) => Token(kind, id: '${id++}', value: value);
    final board = [
      t(TokenKind.digit, 8),
      t(TokenKind.divide),
      t(TokenKind.digit, 4),
      t(TokenKind.equals),
      t(TokenKind.digit, 2),
    ];
    final latex = equationToLatex(parseEquation(board));
    expect(latex, '8 / 4 = 2');
    expect(latex, isNot(contains(r'\frac')));
    expect(latex, isNot(contains(r'\div')));
  });
}
