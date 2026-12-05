import 'errors.dart';
import 'evaluator.dart';
import 'expression.dart';
import 'level.dart';
import 'parser.dart';
import 'professor/expression_compiler.dart' as professor;
import 'token.dart';

sealed class Verdict {
  const Verdict();
}

final class Correct extends Verdict {
  const Correct(this.value);
  final double value;
}

final class Incorrect extends Verdict {
  const Incorrect(this.left, this.right);
  final double left;
  final double right;
}

final class Invalid extends Verdict {
  const Invalid(this.error);
  final EquationError error;
}

Equation parseEquation(List<Token> tokens) {
  final equalsAt = <int>[
    for (var i = 0; i < tokens.length; i++)
      if (tokens[i].kind == TokenKind.equals) i,
  ];
  if (equalsAt.isEmpty) throw const MissingEquals();
  if (equalsAt.length > 1) throw MultipleEquals(tokenIndex: equalsAt[1]);

  final eq = equalsAt.single;
  if (eq == 0) throw EmptySide(left: true, tokenIndex: eq);
  if (eq == tokens.length - 1) throw EmptySide(left: false, tokenIndex: eq);

  final left = SideParser(tokens.sublist(0, eq)).parse();
  final right = SideParser(tokens.sublist(eq + 1), offset: eq + 1).parse();
  return Equation(left, right);
}

Verdict judge(List<Token> tokens, {required List<int> digits, required Level level}) {
  try {
    for (var i = 0; i < tokens.length; i++) {
      if (!level.allows(tokens[i].kind)) {
        throw OperatorNotAllowed(tokens[i].kind, tokenIndex: i);
      }
    }

    final boardDigits = [
      for (final t in tokens)
        if (t.kind == TokenKind.digit) t.value!,
    ];
    if (!_sameList(boardDigits, digits)) throw const DigitsMismatch();

    final equation = parseEquation(tokens);
    final evaluator = Evaluator(level);
    final left = evaluator.evaluate(equation.left);
    final right = evaluator.evaluate(equation.right);
    final equal = Evaluator.areEqual(left, right);

    // O enunciado permite usar o isExprTrue do professor; ele dá a palavra
    // final sempre que a conta está na linguagem dele (só inteiros, sem |x|,
    // ⌊x⌋ e ⌈x⌉). As frações do Fácil continuam com o nosso juiz.
    final text = professorText(tokens);
    if (text == null || (level.allowsFractionalDivision && evaluator.sawFraction)) {
      return equal ? Correct(left) : Incorrect(left, right);
    }
    final accepted = professor.isExprTrue(text);
    if (accepted) return Correct(left);
    if (equal) throw const ProfessorRejected();
    return Incorrect(left, right);
  } on EquationError catch (e) {
    return Invalid(e);
  }
}

bool _sameList(List<int> a, List<int> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// As peças escritas na sintaxe do isExprTrue (`sqrt2`, `sqrt3`, `**`).
/// Devolve null se a conta usa |x|, ⌊x⌋ ou ⌈x⌉, que ele não tem.
String? professorText(List<Token> tokens) {
  final parts = <String>[];
  for (final t in tokens) {
    final s = switch (t.kind) {
      TokenKind.digit => '${t.value}',
      TokenKind.plus => '+',
      TokenKind.minus => '-',
      TokenKind.times => '*',
      TokenKind.divide => '/',
      TokenKind.power => '**',
      TokenKind.sqrt => 'sqrt2',
      TokenKind.cbrt => 'sqrt3',
      TokenKind.factorial => '!',
      TokenKind.parenOpen => '(',
      TokenKind.parenClose => ')',
      TokenKind.equals => '=',
      _ => null,
    };
    if (s == null) return null;
    parts.add(s);
  }
  return parts.join(' ');
}
