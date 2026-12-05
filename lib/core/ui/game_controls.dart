import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../theme/game_palette.dart';
import 'pixel_clown.dart';
import 'title_clown.dart';

const _snap = Duration(milliseconds: 90);

class GameTitle extends StatelessWidget {
  const GameTitle(this.text, {super.key, this.skin = ClownSkins.classic});

  final String text;

  /// Skin dos dois palhaços ao lado do título.
  final ClownSkin skin;

  @override
  Widget build(BuildContext context) {
    final p = GamePalette.of(context);
    final width = MediaQuery.sizeOf(context).width;
    final size = width < 480 ? 48.0 : 72.0;
    // Palhaços com ~1,4x a altura das letras.
    final clownUnit = size * 0.036;
    // FittedBox: em tela estreita a linha toda encolhe em vez de estourar.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TitleClown(skin: skin, colors: skin.left, unit: clownUnit),
          SizedBox(width: size * 0.2),
          _Ornament(color: p.gold, mirrored: false),
          SizedBox(width: size * 0.3),
          Text(text.toUpperCase(), style: GameType.display(size, p.text)),
          SizedBox(width: size * 0.3),
          _Ornament(color: p.gold, mirrored: true),
          SizedBox(width: size * 0.2),
          TitleClown(skin: skin, colors: skin.right, unit: clownUnit, phase: 0.5),
        ],
      ),
    );
  }
}

class _Ornament extends StatelessWidget {
  const _Ornament({required this.color, required this.mirrored});

  final Color color;
  final bool mirrored;

  @override
  Widget build(BuildContext context) {
    final line = Container(width: 28, height: 2, color: color.withValues(alpha: 0.7));
    final diamond = Transform.rotate(angle: 0.785398, child: Container(width: 7, height: 7, color: color));
    final children = [line, const SizedBox(width: 6), diamond];
    return Row(mainAxisSize: MainAxisSize.min, children: mirrored ? children.reversed.toList() : children);
  }
}

/// Área mínima de toque recomendada pelo Material/Android (48 x 48).
const kMinTouchTarget = 48.0;

class GameTabs<T> extends StatelessWidget {
  const GameTabs({
    super.key,
    required this.values,
    required this.selected,
    required this.label,
    required this.onSelected,
  });

  final List<T> values;
  final T selected;
  final String Function(T) label;
  final ValueChanged<T>? onSelected;

  static const _labelSize = 24.0;
  // Padding da aba (18 + 18), borda (1,5 + 1,5) e espaço entre abas (4 + 4).
  static const _chrome = 36.0 + 3 + 8;

  @override
  Widget build(BuildContext context) {
    // Cada aba ocupa uma fração da largura proporcional ao seu tamanho natural.
    // Num celular estreito o desenho encolhe junto, mas a área de toque
    // continua com 48 px de altura (antes o FittedBox encolhia o toque junto,
    // para ~29 px).
    final style = GameType.display(_labelSize, GamePalette.of(context).text);
    final scaler = MediaQuery.textScalerOf(context);
    final widths = [
      for (final value in values)
        (TextPainter(
              text: TextSpan(text: label(value).toUpperCase(), style: style),
              textScaler: scaler,
              textDirection: TextDirection.ltr,
              maxLines: 1,
            )..layout()).width +
            _chrome,
    ];
    final natural = widths.fold(0.0, (a, b) => a + b);
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: natural),
        child: Row(
          children: [
            for (var i = 0; i < values.length; i++)
              Expanded(
                flex: (widths[i] * 10).round(),
                child: _GameTab(
                  label: label(values[i]),
                  selected: values[i] == selected,
                  onTap: onSelected == null ? null : () => onSelected!(values[i]),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _GameTab extends StatelessWidget {
  const _GameTab({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = GamePalette.of(context);
    return _Pressable(
      onTap: onTap,
      selected: selected,
      builder: (state) {
        final face = selected ? p.gold : (state.hovered ? p.panelRaised : p.panel);
        final edge = selected ? Color.lerp(p.gold, p.ink, 0.45)! : p.backgroundDeep;
        final border = state.focused
            ? p.blue
            : selected
            ? p.gold
            : (state.hovered ? p.borderStrong : p.border);
        return ConstrainedBox(
          constraints: const BoxConstraints(minHeight: kMinTouchTarget),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: _Bevel(
                  face: face,
                  edge: edge,
                  border: border,
                  pressed: state.pressed || selected,
                  radius: 4,
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
                  child: Text(
                    label.toUpperCase(),
                    maxLines: 1,
                    softWrap: false,
                    style: GameType.display(
                      GameTabs._labelSize,
                      selected ? p.ink : (state.hovered ? p.text : p.textMuted),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

enum GameButtonKind { primary, secondary, neutral }

class GameButton extends StatelessWidget {
  const GameButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.kind = GameButtonKind.neutral,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final GameButtonKind kind;

  @override
  Widget build(BuildContext context) {
    final p = GamePalette.of(context);
    final (face, edge, ink) = switch (kind) {
      GameButtonKind.primary => (p.red, p.equalsEdge, p.text),
      GameButtonKind.secondary => (p.panel, p.backgroundDeep, p.textMuted),
      GameButtonKind.neutral => (p.panelRaised, p.operatorEdge, p.text),
    };
    final enabled = onPressed != null;

    return AnimatedOpacity(
      duration: _snap,
      opacity: enabled ? 1 : 0.38,
      child: _Pressable(
        onTap: onPressed,
        builder: (state) => _Bevel(
          face: state.hovered ? Color.lerp(face, p.text, 0.08)! : face,
          edge: edge,
          border: state.focused ? p.blue : Color.lerp(face, p.backgroundDeep, 0.35)!,
          pressed: state.pressed,
          radius: 4,
          padding: const EdgeInsets.fromLTRB(18, 10, 22, 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20, color: ink),
              const SizedBox(width: 8),
              Text(label.toUpperCase(), style: GameType.display(26, ink)),
            ],
          ),
        ),
      ),
    );
  }
}

class PressState {
  const PressState({required this.hovered, required this.pressed, required this.focused});
  final bool hovered;
  final bool pressed;
  final bool focused;
}

class _Pressable extends StatefulWidget {
  const _Pressable({required this.onTap, required this.builder, this.selected = false});

  final VoidCallback? onTap;
  final Widget Function(PressState state) builder;
  final bool selected;

  @override
  State<_Pressable> createState() => _PressableState();
}

class _PressableState extends State<_Pressable> {
  bool _hovered = false;
  bool _pressed = false;
  bool _focused = false;

  bool get _enabled => widget.onTap != null;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: widget.selected,
      enabled: _enabled,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: (v) => setState(() => _hovered = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        shortcuts: const {
          SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
          SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
        },
        actions: {ActivateIntent: CallbackAction<ActivateIntent>(onInvoke: (_) => widget.onTap?.call())},
        child: GestureDetector(
          // O toque vale também na margem transparente em volta do botão.
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
          onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
          onTapCancel: () => setState(() => _pressed = false),
          onTap: widget.onTap,
          child: widget.builder(
            PressState(hovered: _hovered && _enabled, pressed: _pressed, focused: _focused),
          ),
        ),
      ),
    );
  }
}

class _Bevel extends StatelessWidget {
  const _Bevel({
    required this.face,
    required this.edge,
    required this.border,
    required this.pressed,
    required this.radius,
    required this.padding,
    required this.child,
  });

  final Color face;
  final Color edge;
  final Color border;
  final bool pressed;
  final double radius;
  final EdgeInsets padding;
  final Widget child;

  static const depth = 4.0;

  @override
  Widget build(BuildContext context) {
    final lift = pressed ? 1.0 : depth;
    return AnimatedContainer(
      duration: _snap,
      curve: Curves.easeOut,
      margin: EdgeInsets.only(top: depth - lift),
      decoration: BoxDecoration(
        color: edge,
        borderRadius: BorderRadius.circular(radius + 1),
        border: Border.all(color: border, width: 1.5),
      ),
      padding: EdgeInsets.only(bottom: lift),
      child: AnimatedContainer(
        duration: _snap,
        curve: Curves.easeOut,
        padding: padding,
        decoration: BoxDecoration(color: face, borderRadius: BorderRadius.circular(radius)),
        child: child,
      ),
    );
  }
}
