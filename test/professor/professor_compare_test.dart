import 'dart:math';

import 'package:emplake/features/game/domain/errors.dart';
import 'package:emplake/features/game/domain/judge.dart';
import 'package:emplake/features/game/domain/level.dart';
import 'package:emplake/features/game/domain/professor/expression_compiler.dart' as prof;
import 'package:emplake/features/game/domain/solver.dart';
import 'package:emplake/features/game/domain/token.dart';
import 'package:flutter_test/flutter_test.dart';

import '../domain/judge_test.dart' show board, check, isInvalid;

bool ours(String source, {Level level = Level.intermediate}) => check(source, level: level) is Correct;

bool professor(String source) => prof.isExprTrue(professorText(board(source))!);

List<int> digitsOf(int n) => n.toString().padLeft(4, '0').split('').map(int.parse).toList();

/// Tabuleiro aleatório com os operadores que o professor conhece.
List<Token> randomBoard(Random r) {
  var id = 0;
  Token t(TokenKind k) => Token(k, id: '${id++}');
  final out = <Token>[];
  final eqGap = r.nextInt(3);
  for (var i = 0; i < 4; i++) {
    for (var k = r.nextInt(3); k > 0; k--) {
      out.add(t([TokenKind.minus, TokenKind.sqrt, TokenKind.cbrt, TokenKind.parenOpen][r.nextInt(4)]));
    }
    out.add(Token.digit(r.nextInt(10), id: '${id++}'));
    for (var k = r.nextInt(2); k > 0; k--) {
      out.add(t([TokenKind.factorial, TokenKind.parenClose][r.nextInt(2)]));
    }
    if (i < 3) {
      out.add(t(i == eqGap
          ? TokenKind.equals
          : [TokenKind.plus, TokenKind.minus, TokenKind.times, TokenKind.divide, TokenKind.power][r.nextInt(5)]));
    }
  }
  return out;
}

void main() {
  group('exemplos do professor', () {
    // calcExpr() em lib/main.dart do repositório do professor e o aviso de
    // 17/11 sobre precedência.
    for (final s in [
      '( 0 ! + 6 - 4 ) ! = 6',
      '( 0 ! - ( 6 - 8 ) ) ! = 6',
      '( 1 + ∛ ( 6 + √ 4 ) ) ! = 6',
      '( 1 + ∛ ( 6 + ∛ 8 ) ) ! = 6',
      '∛ ( ( 2 - 2 ) ! + 7 ) = 2',
      '∛ ( ( 2 - 2 ) ! + 7 ) = √ 4',
      '1 + 2 * 3 = 7',
      '2 * 3 ! = 8 + 4',
      '- 2 + 2 = 0 + 0',
      '- - 2 + 0 ! = 3 + 0',
      '- ( - 2 + 5 ) = 4 - 7',
    ]) {
      test(s, () {
        expect(ours(s), isTrue);
        expect(professor(s), isTrue);
      });
    }
    test('2 = ∛8 + (3**5)! (os dois recusam)', () {
      expect(ours('2 = ∛ 8 + ( 3 ** 5 ) !'), isFalse);
      expect(professor('2 = ∛ 8 + ( 3 ** 5 ) !'), isFalse);
    });
  });

  test('fora do Fácil, o nosso juiz dá o mesmo veredito que o isExprTrue', () {
    final r = Random(7);
    for (final level in [Level.intermediate, Level.advanced, Level.hard]) {
      var checked = 0, correct = 0;
      for (var n = 0; n < 60000; n++) {
        final b = randomBoard(r);
        if (!b.every((t) => level.allows(t.kind))) continue;
        final digits = [for (final t in b) if (t.kind == TokenKind.digit) t.value!];
        final verdict = judge(b, digits: digits, level: level);
        final text = professorText(b)!;
        expect(verdict is Correct, prof.isExprTrue(text), reason: '${level.name}: $text → $verdict');
        checked++;
        if (verdict is Correct) correct++;
      }
      expect(checked, greaterThan(1000));
      expect(correct, greaterThan(0));
    }
  }, timeout: Timeout.none);

  test('toda solução do solver passa no isExprTrue (menos as frações do Fácil)', () {
    for (final level in Level.values) {
      final solver = Solver(level);
      var solved = 0;
      for (var n = 0; n < 10000; n += 11) {
        final s = solver.solve(digitsOf(n));
        if (s == null) continue;
        solved++;
        final text = professorText(s.tokens);
        if (text == null || level == Level.easy) continue;
        expect(prof.isExprTrue(text), isTrue, reason: '${level.name}: ${s.text}');
      }
      expect(solved, greaterThan(level == Level.hard ? 400 : 700), reason: level.name);
    }
  }, timeout: Timeout.none);

  group('o professor tem a palavra final', () {
    test('conta certa que ele recusa vira ProfessorRejected', () {
      expect(check('8 ! = 8 * 7 !', level: Level.intermediate), isInvalid<ProfessorRejected>());
      expect(check('3 ! ! = 6 !', level: Level.intermediate), isInvalid<ProfessorRejected>());
      expect(check('1 ** ( 9 + 3 ) = 1', level: Level.intermediate), isInvalid<ProfessorRejected>());
    });

    test('não aceita igualdade falsa com número minúsculo (24^-7 não é 0)', () {
      expect(ours('0 = 1 * ( 4 ! ) ** ( - 7 )', level: Level.easy), isFalse);
      expect(ours('0 = ( 5 ! ) ** ( 1 - 8 )', level: Level.easy), isFalse);
    });

    test('no Fácil, frações e ⌊⌋ ⌈⌉ |x| continuam com o nosso juiz', () {
      expect(ours('6 / 4 = 3 / 2', level: Level.easy), isTrue);
      expect(ours('⌊ 7 / 2 ⌋ = 3 * 1', level: Level.easy), isTrue);
      expect(ours('|< 1 - 4 >| = 3 * 1', level: Level.easy), isTrue);
    });
  });
}
