import 'dart:math';

import 'package:emplake/core/l10n/app_languages.dart';
import 'package:emplake/core/l10n/locale_controller.dart';
import 'package:emplake/features/game/data/solved_repository.dart';
import 'package:emplake/features/game/domain/errors.dart';
import 'package:emplake/features/game/domain/evaluator.dart';
import 'package:emplake/features/game/domain/judge.dart';
import 'package:emplake/features/game/domain/latex.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/professor/expression_compiler.dart' as prof;
import 'package:emplake/features/game/domain/solver.dart';
import 'package:emplake/features/game/domain/token.dart';
import 'package:emplake/features/game/state/game_controller.dart';
import 'package:emplake/features/game/ui/game_texts.dart';
import 'package:emplake/features/ranking/leaderboard_repository.dart';
import 'package:emplake/l10n/gen/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Testes para garantir que usar o isExprTrue do professor como juiz final
/// não quebrou o resto do jogo.
void main() {
  List<int> digitsOf(int n) => n.toString().padLeft(4, '0').split('').map(int.parse).toList();

  // Quantos números de 0000 a 9999 têm solução em cada nível. Antes do juiz
  // do professor: 10000 / 9996 / 9747 / 4741; os que saíram tinham "solução"
  // falsa (24^-7 contado como 0) ou esbarram em limite real do professor.
  // Se o solver ficar rígido demais de novo, estes pisos avisam.
  const minimumSolvable = {Level.easy: 10000, Level.intermediate: 9975, Level.advanced: 9740, Level.hard: 4741};

  for (final level in Level.values) {
    test('${level.name}: toda solução do solver é aceita, inclusive pelo professor', () {
      final solver = Solver(level);
      var solvable = 0;
      for (var n = 0; n < 10000; n++) {
        final digits = digitsOf(n);
        final solution = solver.solve(digits);
        if (solution == null) continue;
        solvable++;
        final verdict = judge(solution.tokens, digits: digits, level: level);
        expect(verdict, isA<Correct>(), reason: solution.text);
        expect(boardToLatex(solution.tokens), isNot(contains(r'\;')), reason: solution.text);
        final text = professorText(solution.tokens);
        if (text != null && level != Level.easy) {
          expect(prof.isExprTrue(text), isTrue, reason: solution.text);
        }
      }
      expect(solvable, greaterThanOrEqualTo(minimumSolvable[level]!));
    }, timeout: Timeout.none);
  }

  test('uma partida inteira: monta a solução no tabuleiro, confere e passa para o próximo', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    for (final level in Level.values) {
      // Visitante: sem Firebase, o progresso fica só no aparelho.
      final container = ProviderContainer(overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        solvedRepositoryProvider.overrideWithValue(null),
        leaderboardRepositoryProvider.overrideWithValue(null),
      ]);
      addTearDown(container.dispose);
      final provider = gameControllerProvider(level);
      final solver = Solver(level);
      for (var round = 0; round < 15; round++) {
        final state = container.read(provider);
        final solution = solver.solve(state.digits)!;
        final controller = container.read(provider.notifier);
        for (var i = 0; i < solution.tokens.length; i++) {
          final kind = solution.tokens[i].kind;
          if (kind != TokenKind.digit) controller.insertPiece(kind, i);
        }
        expect(container.read(provider).board.map((t) => t.symbol).join(' '), solution.text);
        final verdict = controller.check();
        expect(verdict, isA<Correct>(), reason: '${level.name}: ${solution.text}');
        expect(container.read(provider).solved?.number, state.number);
        controller.nextRound();
      }
    }
  });

  test('tabuleiros aleatórios: nada trava e "certo" sempre tem os dois lados iguais', () {
    final r = Random(99);
    const pre = [TokenKind.minus, TokenKind.sqrt, TokenKind.cbrt, TokenKind.parenOpen, TokenKind.absOpen, TokenKind.floorOpen, TokenKind.ceilOpen];
    const post = [TokenKind.factorial, TokenKind.parenClose, TokenKind.absClose, TokenKind.floorClose, TokenKind.ceilClose];
    const bin = [TokenKind.plus, TokenKind.minus, TokenKind.times, TokenKind.divide, TokenKind.power, TokenKind.equals];
    for (final level in Level.values) {
      for (var n = 0; n < 30000; n++) {
        var id = 0;
        final board = <Token>[];
        for (var i = 0; i < 4; i++) {
          for (var k = r.nextInt(3); k > 0; k--) {
            board.add(Token(pre[r.nextInt(pre.length)], id: '${id++}'));
          }
          board.add(Token.digit(r.nextInt(10), id: '${id++}'));
          for (var k = r.nextInt(3); k > 0; k--) {
            board.add(Token(post[r.nextInt(post.length)], id: '${id++}'));
          }
          if (i < 3) board.add(Token(bin[r.nextInt(bin.length)], id: '${id++}'));
        }
        final digits = [for (final t in board) if (t.kind == TokenKind.digit) t.value!];
        final verdict = judge(board, digits: digits, level: level);
        boardToLatex(board);
        if (verdict is Correct) {
          final eq = parseEquation(board);
          final evaluator = Evaluator(level);
          expect(Evaluator.areEqual(evaluator.evaluate(eq.left), evaluator.evaluate(eq.right)), isTrue,
              reason: board.join(' '));
        }
      }
    }
  }, timeout: Timeout.none);

  test('a mensagem do juiz do professor existe nos 23 idiomas', () {
    final pt = lookupAppLocalizations(const Locale('pt')).errorMessage(const ProfessorRejected());
    for (final language in appLanguages) {
      final message = lookupAppLocalizations(Locale(language.code)).errorMessage(const ProfessorRejected());
      expect(message, isNotEmpty);
      expect(message, contains('32536'), reason: language.code);
      if (language.code != 'pt') expect(message, isNot(pt), reason: '${language.code} sem tradução');
    }
  });
}
