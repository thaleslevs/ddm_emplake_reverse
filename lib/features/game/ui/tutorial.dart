import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/locale_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/game_palette.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../domain/token.dart';
import 'piece_tile.dart';

const _seenKey = 'tutorial.seen';

/// Abre o tutorial na primeira vez que a pessoa entra no jogo.
Future<void> showTutorialOnFirstVisit(BuildContext context, WidgetRef ref) async {
  final prefs = ref.read(sharedPreferencesProvider);
  if (prefs.getBool(_seenKey) ?? false) return;
  await prefs.setBool(_seenKey, true);
  if (context.mounted) await showTutorial(context);
}

/// Primeira partida guiada: três passos, cada um com uma animação de uma
/// mão arrastando as peças de verdade do jogo.
Future<void> showTutorial(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (context) => const _TutorialDialog(),
  );
}

class _TutorialDialog extends StatefulWidget {
  const _TutorialDialog();

  @override
  State<_TutorialDialog> createState() => _TutorialDialogState();
}

class _TutorialDialogState extends State<_TutorialDialog> {
  static const _steps = 3;
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = GamePalette.of(context);
    final text = Theme.of(context).textTheme;
    final captions = [l10n.tutorialDrag, l10n.tutorialEquals, l10n.tutorialCheck];
    final last = _step == _steps - 1;

    // Em celular estreito, margens menores para a animação ficar maior.
    final narrow = MediaQuery.sizeOf(context).width < 480;
    return AlertDialog(
      insetPadding: narrow ? const EdgeInsets.symmetric(horizontal: 12, vertical: 24) : null,
      titlePadding: narrow ? const EdgeInsets.fromLTRB(18, 18, 18, 0) : null,
      contentPadding: narrow ? const EdgeInsets.fromLTRB(14, 12, 14, 0) : null,
      backgroundColor: p.panel,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: p.border)),
      title: Text(l10n.tutorialTitle, style: GameType.display(narrow ? 24 : 30, p.text)),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.tutorialStep(_step + 1, _steps),
                style: text.labelMedium!.copyWith(color: p.gold, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              // A conta é sempre da esquerda para a direita, como no tabuleiro.
              Directionality(
                textDirection: TextDirection.ltr,
                child: Container(
                  decoration: BoxDecoration(
                    color: p.well,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: p.border),
                  ),
                  padding: EdgeInsets.all(narrow ? 4 : 8),
                  child: TutorialDemo(key: ValueKey(_step), step: _step, checkLabel: l10n.gameCheck),
                ),
              ),
              const SizedBox(height: 14),
              Text(captions[_step], style: text.bodyMedium!.copyWith(color: p.text, height: 1.4)),
            ],
          ),
        ),
      ),
      actions: [
        if (!last)
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.tutorialSkip, style: TextStyle(color: p.textMuted)),
          ),
        if (_step > 0)
          TextButton(
            onPressed: () => setState(() => _step--),
            child: Text(l10n.tutorialBack, style: TextStyle(color: p.textMuted)),
          ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: p.gold, foregroundColor: p.ink),
          onPressed: last ? () => Navigator.of(context).pop() : () => setState(() => _step++),
          child: Text(last ? l10n.tutorialPlay : l10n.tutorialNext, style: const TextStyle(fontWeight: FontWeight.w700)),
        ),
      ],
    );
  }
}

/// Um movimento da animação: a peça [kind] sai da paleta e entra na
/// expressão na posição [index].
typedef _Move = ({TokenKind kind, int index});

/// Animação de um passo do tutorial com o número 1 5 2 3
/// (1 + 5 = 2 × 3). Desenhada num quadro fixo e encolhida para caber.
class TutorialDemo extends StatefulWidget {
  const TutorialDemo({super.key, required this.step, required this.checkLabel});

  final int step;
  final String checkLabel;

  @override
  State<TutorialDemo> createState() => _TutorialDemoState();
}

class _TutorialDemoState extends State<TutorialDemo> with SingleTickerProviderStateMixin {
  static const _width = 300.0;
  static const _height = 170.0;
  static const _tile = 40.0;
  static const _gap = 5.0;
  static const _boardY = 18.0;
  static const _paletteY = 112.0;

  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))
    ..repeat();

  static const _digits = [
    (kind: TokenKind.digit, value: 1),
    (kind: TokenKind.digit, value: 5),
    (kind: TokenKind.digit, value: 2),
    (kind: TokenKind.digit, value: 3),
  ];

  /// Peças já colocadas no começo de cada passo e as que a mão arrasta.
  (List<_Move>, List<_Move>) get _plan => switch (widget.step) {
    0 => (const <_Move>[], const [(kind: TokenKind.plus, index: 1), (kind: TokenKind.times, index: 4)]),
    1 => (
      const [(kind: TokenKind.plus, index: 1), (kind: TokenKind.times, index: 4)],
      const [(kind: TokenKind.equals, index: 3)],
    ),
    _ => (
      const [
        (kind: TokenKind.plus, index: 1),
        (kind: TokenKind.times, index: 4),
        (kind: TokenKind.equals, index: 3),
      ],
      const <_Move>[],
    ),
  };

  static const _paletteKinds = [TokenKind.plus, TokenKind.times, TokenKind.equals];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static double _widthOf(TokenKind kind) => kind == TokenKind.digit ? _tile * 0.82 : _tile;

  Offset _palettePos(TokenKind kind) {
    final i = _paletteKinds.indexOf(kind);
    final total = _paletteKinds.length * _tile + (_paletteKinds.length - 1) * 14;
    return Offset((_width - total) / 2 + i * (_tile + 14), _paletteY);
  }

  @override
  Widget build(BuildContext context) {
    final p = GamePalette.of(context);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: SizedBox(
        width: _width,
        height: _height,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) => _frame(context, p, _controller.value),
        ),
      ),
    );
  }

  Widget _frame(BuildContext context, GamePalette p, double t) {
    final (placed, moves) = _plan;

    // Peças no tabuleiro: os dígitos mais as já colocadas, na ordem.
    final items = <({TokenKind kind, int? value, double grow})>[
      for (final d in _digits) (kind: d.kind, value: d.value, grow: 1.0),
    ];
    for (final m in placed) {
      items.insert(m.index, (kind: m.kind, value: null, grow: 1.0));
    }

    // Cada movimento ocupa uma fatia igual do ciclo; a última fatia é pausa.
    final slices = moves.length + 1;
    Offset? dragging;
    TokenKind? draggingKind;
    var fingerDown = false;
    for (var i = 0; i < moves.length; i++) {
      final local = ((t * slices) - i).clamp(0.0, 1.0);
      final m = moves[i];
      if (local <= 0) continue;
      if (local >= 0.85) {
        items.insert(m.index, (kind: m.kind, value: null, grow: 1.0));
        continue;
      }
      // 0–0.15: a mão pega a peça; 0.15–0.75: leva; 0.75–0.85: solta.
      final travel = Curves.easeInOut.transform(((local - 0.15) / 0.6).clamp(0.0, 1.0));
      final grow = ((local - 0.45) / 0.3).clamp(0.0, 1.0);
      items.insert(m.index, (kind: m.kind, value: null, grow: grow));
      final target = _slotX(items, m.index);
      final from = _palettePos(m.kind);
      dragging = Offset.lerp(from, Offset(target, _boardY), travel);
      draggingKind = m.kind;
      fingerDown = local < 0.8;
    }

    final children = <Widget>[];
    // Tabuleiro.
    var x = _rowStart(items);
    for (final item in items) {
      final w = _widthOf(item.kind) * item.grow;
      final isMoving = item.grow < 1;
      if (!isMoving) {
        children.add(Positioned(
          left: x,
          top: _boardY,
          child: PieceTile(kind: item.kind, digit: item.value, size: _tile),
        ));
      }
      x += w + _gap * item.grow;
    }

    // Paleta (o =, depois de usado, fica só o contorno).
    final usedEquals = placed.any((m) => m.kind == TokenKind.equals) ||
        (draggingKind == TokenKind.equals) ||
        items.any((i) => i.kind == TokenKind.equals);
    if (widget.step < 2) {
      for (final kind in _paletteKinds) {
        final pos = _palettePos(kind);
        final ghost = kind == TokenKind.equals && usedEquals;
        children.add(Positioned(
          left: pos.dx,
          top: pos.dy,
          child: ghost
              ? Container(
                  width: _tile,
                  height: _tile,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: p.border, width: 2),
                  ),
                )
              : PieceTile(kind: kind, size: _tile),
        ));
      }
    } else {
      children.addAll(_checkStep(p, t));
    }

    // Peça sendo arrastada e a mão em cima dela.
    if (dragging != null && draggingKind != null) {
      children.add(Positioned(
        left: dragging.dx,
        top: dragging.dy - (fingerDown ? 6 : 0),
        child: PieceTile(kind: draggingKind, size: _tile, lifted: fingerDown),
      ));
      children.add(_finger(p, dragging + const Offset(_tile * 0.45, _tile * 0.55), pressed: fingerDown));
    }

    return Stack(clipBehavior: Clip.none, children: children);
  }

  /// Passo 3: a mão toca em Verificar e aparece o resultado.
  List<Widget> _checkStep(GamePalette p, double t) {
    final pressed = t > 0.25 && t < 0.38;
    final done = t >= 0.38;
    const buttonWidth = 150.0;
    const buttonLeft = (_width - buttonWidth) / 2;
    return [
      Positioned(
        left: buttonLeft,
        top: _paletteY,
        child: AnimatedScale(
          scale: pressed ? 0.93 : 1,
          duration: const Duration(milliseconds: 90),
          child: Container(
            width: buttonWidth,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: p.red, borderRadius: BorderRadius.circular(8)),
            child: Text(
              widget.checkLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: p.tileFace, fontWeight: FontWeight.w800, fontSize: 16),
            ),
          ),
        ),
      ),
      Positioned(
        left: 0,
        right: 0,
        top: _boardY + _tile + 14,
        child: AnimatedOpacity(
          opacity: done ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Text(
            '6 = 6  ✓',
            textAlign: TextAlign.center,
            style: GameType.tile(30, p.gold),
          ),
        ),
      ),
      if (t < 0.7)
        _finger(
          p,
          Offset(buttonLeft + buttonWidth * 0.6, _paletteY + 22 + (t < 0.25 ? (0.25 - t) * 120 : 0)),
          pressed: pressed,
        ),
    ];
  }

  Widget _finger(GamePalette p, Offset at, {required bool pressed}) {
    return Positioned(
      left: at.dx,
      top: at.dy,
      child: Transform.rotate(
        angle: -math.pi / 12,
        child: Icon(
          Icons.touch_app_rounded,
          size: pressed ? 34 : 38,
          color: p.text,
          shadows: const [Shadow(blurRadius: 6, color: Colors.black54)],
        ),
      ),
    );
  }

  static double _rowStart(List<({TokenKind kind, int? value, double grow})> items) {
    var total = 0.0;
    for (final i in items) {
      total += (_widthOf(i.kind) + _gap) * i.grow;
    }
    return (_width - (total - _gap)) / 2;
  }

  static double _slotX(List<({TokenKind kind, int? value, double grow})> items, int index) {
    var x = _rowStart(items);
    for (var i = 0; i < index; i++) {
      x += (_widthOf(items[i].kind) + _gap) * items[i].grow;
    }
    return x;
  }
}
