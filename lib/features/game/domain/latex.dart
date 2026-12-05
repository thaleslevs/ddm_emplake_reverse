import 'errors.dart';
import 'expression.dart';
import 'parser.dart';
import 'token.dart';

String equationToLatex(Equation eq) => '${exprToLatex(eq.left)} = ${exprToLatex(eq.right)}';

String exprToLatex(Expr e) => switch (e) {
  Num(:final value) => '$value',
  Negate(:final operand) => '-${exprToLatex(operand)}',
  Binary(:final op, :final left, :final right) => '${exprToLatex(left)} ${_op(op)} ${exprToLatex(right)}',
  Power(:final base, :final exponent) => '${_powerBase(base)}^{${_unwrapParen(exponent)}}',
  Root(kind: RootKind.square, :final operand) => '\\sqrt{${_unwrapParen(operand)}}',
  Root(kind: RootKind.cube, :final operand) => '\\sqrt[3]{${_unwrapParen(operand)}}',
  Factorial(:final operand) => '${_tight(operand)}!',
  Group(:final kind, :final inner) => _group(kind, exprToLatex(inner)),
};

String _op(BinaryOp op) => switch (op) {
  BinaryOp.add => '+',
  BinaryOp.subtract => '-',
  BinaryOp.multiply => '\\times',
  // O professor pediu n/m (e não \frac nem ÷): fica fácil ligar ao número original.
  BinaryOp.divide => '/',
};

String _unwrapParen(Expr e) =>
    e is Group && e.kind == GroupKind.paren ? exprToLatex(e.inner) : exprToLatex(e);

String _powerBase(Expr base) => base is Factorial ? '{${exprToLatex(base)}}' : _tight(base);

/// Na gramática do professor, −3! é (−3)! e −2**2 é (−2)**2; 2**3**2 é
/// (2**3)**2. A fórmula mostra esses parênteses para não confundir.
String _tight(Expr e) => e is Negate || e is Power ? '\\left( ${exprToLatex(e)} \\right)' : exprToLatex(e);

String _group(GroupKind kind, String inner) => switch (kind) {
  GroupKind.paren => '\\left( $inner \\right)',
  GroupKind.abs => '\\left| $inner \\right|',
  GroupKind.floor => '\\left\\lfloor $inner \\right\\rfloor',
  GroupKind.ceil => '\\left\\lceil $inner \\right\\rceil',
};

String boardToLatex(List<Token> tokens) {
  if (tokens.isEmpty) return '';
  final equalsAt = tokens.indexWhere((t) => t.kind == TokenKind.equals);
  final singleEquals = equalsAt >= 0 && tokens.lastIndexWhere((t) => t.kind == TokenKind.equals) == equalsAt;
  if (!singleEquals) return _raw(tokens);

  final left = _side(tokens.sublist(0, equalsAt), 0);
  final right = _side(tokens.sublist(equalsAt + 1), equalsAt + 1);
  return [left, '=', right].where((s) => s.isNotEmpty).join(' ');
}

String _side(List<Token> tokens, int offset) {
  if (tokens.isEmpty) return '';
  try {
    return exprToLatex(SideParser(tokens, offset: offset).parse());
  } on EquationError {
    return _raw(tokens);
  }
}

String _raw(List<Token> tokens) => tokens.map(_tokenLatex).join(r' \; ');

String _tokenLatex(Token t) => switch (t.kind) {
  TokenKind.digit => '${t.value}',
  TokenKind.plus => '+',
  TokenKind.minus => '-',
  TokenKind.times => '\\times',
  TokenKind.divide => '/',
  TokenKind.power => '{\\ast\\ast}',
  TokenKind.sqrt => '\\surd',
  TokenKind.cbrt => '\\sqrt[3]{\\,}',
  TokenKind.factorial => '!',
  TokenKind.parenOpen => '(',
  TokenKind.parenClose => ')',
  TokenKind.absOpen || TokenKind.absClose => '|',
  TokenKind.floorOpen => '\\lfloor',
  TokenKind.floorClose => '\\rfloor',
  TokenKind.ceilOpen => '\\lceil',
  TokenKind.ceilClose => '\\rceil',
  TokenKind.equals => '=',
};
