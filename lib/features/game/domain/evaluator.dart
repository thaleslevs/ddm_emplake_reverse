import 'dart:math' as math;

import 'errors.dart';
import 'expression.dart';
import 'level.dart';

class Evaluator {
  Evaluator(this.level);

  final Level level;

  /// Algum valor no meio da conta não foi inteiro (só acontece no Fácil ou
  /// com raízes e potências). O isExprTrue do professor só conhece inteiros.
  bool sawFraction = false;

  static const maxFactorial = 20;

  static const maxMagnitude = 1e15;

  static const _eps = 1e-9;

  double evaluate(Expr expr) {
    final value = switch (expr) {
      Num(:final value) => value.toDouble(),
      Negate(:final operand) => -evaluate(operand),
      Binary() => _binary(expr),
      Power() => _power(expr),
      Root() => _root(expr),
      Factorial() => _factorial(expr),
      Group() => _group(expr),
    };
    if (!value.isFinite || value.abs() > maxMagnitude) {
      throw UndefinedResult(tokenIndex: expr.tokenIndex);
    }
    final snapped = snap(value);
    if (!isInteger(snapped)) sawFraction = true;
    return snapped;
  }

  double _binary(Binary e) {
    final l = evaluate(e.left);
    final r = evaluate(e.right);
    switch (e.op) {
      case BinaryOp.add:
        return cancel(l + r, l, r);
      case BinaryOp.subtract:
        return cancel(l - r, l, r);
      case BinaryOp.multiply:
        return l * r;
      case BinaryOp.divide:
        if (r.abs() < _eps) throw DivisionByZero(tokenIndex: e.tokenIndex);
        final q = l / r;
        if (!level.allowsFractionalDivision && !isInteger(q)) {
          throw NonIntegerDivision(tokenIndex: e.tokenIndex);
        }
        return q;
    }
  }

  double _power(Power e) {
    final base = evaluate(e.base);
    final exponent = evaluate(e.exponent);
    final result = math.pow(base, exponent).toDouble();
    if (result.isNaN || result.isInfinite) {
      throw UndefinedResult(tokenIndex: e.tokenIndex);
    }
    return result;
  }

  double _root(Root e) {
    final v = evaluate(e.operand);
    switch (e.kind) {
      case RootKind.square:
        if (v < 0) throw NegativeSqrt(tokenIndex: e.tokenIndex);
        return math.sqrt(v);
      case RootKind.cube:
        final r = math.pow(v.abs(), 1 / 3).toDouble();
        return v < 0 ? -r : r;
    }
  }

  double _factorial(Factorial e) {
    final v = evaluate(e.operand);
    if (v < 0 || !isInteger(v)) throw InvalidFactorial(tokenIndex: e.tokenIndex);
    final n = v.round();
    if (n > maxFactorial) {
      throw FactorialTooLarge(maxFactorial, tokenIndex: e.tokenIndex);
    }
    var result = 1.0;
    for (var i = 2; i <= n; i++) {
      result *= i;
    }
    return result;
  }

  double _group(Group e) {
    final v = evaluate(e.inner);
    return switch (e.kind) {
      GroupKind.paren => v,
      GroupKind.abs => v.abs(),
      GroupKind.floor => v.floorToDouble(),
      GroupKind.ceil => v.ceilToDouble(),
    };
  }

  /// Inteiro a menos do erro de arredondamento (relativo ao tamanho de x).
  ///
  /// Perto de zero não há tolerância: 24^-7 ≈ 0,0000000002 não é inteiro.
  /// Os zeros que vêm de arredondamento (√2·√2 − 2) já viram 0 em [cancel].
  static bool isInteger(double x) {
    final r = x.roundToDouble();
    if (r == 0) return x == 0;
    return (x - r).abs() < _eps * x.abs();
  }

  static double snap(double x) => isInteger(x) ? x.roundToDouble() : x;

  /// Soma ou subtração que deveria dar zero, mas sobrou só erro de
  /// arredondamento das parcelas, vira zero exato.
  static double cancel(double result, double l, double r) =>
      result.abs() <= 1e-12 * math.max(l.abs(), r.abs()) ? 0 : result;

  static bool areEqual(double a, double b) => a == b || (a - b).abs() <= _eps * math.max(a.abs(), b.abs());
}
