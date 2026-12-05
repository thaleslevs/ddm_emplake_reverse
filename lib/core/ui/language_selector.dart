import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/gen/app_localizations.dart';
import '../l10n/app_languages.dart';
import '../l10n/locale_controller.dart';
import '../theme/game_palette.dart';

/// Botão com a bandeira do idioma atual; abre a grade com as 23 bandeiras.
/// Usado no topo da tela de login.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final p = GamePalette.of(context);
    final current = languageFor(Localizations.localeOf(context).languageCode);
    // Material próprio: o seletor também fica fora de um Scaffold (no login).
    return Material(
      type: MaterialType.transparency,
      child: Tooltip(
        message: l10n.settingsLanguage,
        child: InkWell(
          onTap: () => showLanguageDialog(context),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.fromLTRB(8, 6, 6, 6),
            decoration: BoxDecoration(
              color: p.panel.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: p.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Flag(current.country, width: 28),
                const SizedBox(width: 4),
                Icon(Icons.arrow_drop_down_rounded, color: p.textMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showLanguageDialog(BuildContext context) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);
      final p = GamePalette.of(dialogContext);
      return AlertDialog(
        backgroundColor: p.panel,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: p.border, width: 2),
        ),
        title: Row(
          children: [
            Icon(Icons.translate_rounded, color: p.gold),
            const SizedBox(width: 10),
            Expanded(
              child: Text(l10n.settingsLanguage, style: TextStyle(color: p.text)),
            ),
          ],
        ),
        contentPadding: const EdgeInsets.fromLTRB(12, 16, 12, 0),
        content: SizedBox(
          width: 520,
          child: SingleChildScrollView(child: LanguageGrid(onSelected: () => Navigator.of(dialogContext).pop())),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.close, style: TextStyle(color: p.textMuted)),
          ),
        ],
      );
    },
  );
}

/// Todas as bandeiras com o nome do idioma escrito nele mesmo.
/// Fica aberta nas Configurações e dentro do diálogo do login.
class LanguageGrid extends ConsumerWidget {
  const LanguageGrid({super.key, this.onSelected});

  final VoidCallback? onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context).languageCode;
    return Material(
      type: MaterialType.transparency,
      // Pelo menos duas colunas, mesmo num celular estreito.
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 6.0;
          final columns = (constraints.maxWidth / 150).floor().clamp(2, 4);
          final width = (constraints.maxWidth - spacing * (columns - 1)) / columns;
          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (final language in appLanguages)
                _LanguageChip(
                  width: width,
                  language: language,
                  selected: language.code == current,
                  onTap: () {
                    ref.read(localeProvider.notifier).select(Locale(language.code));
                    onSelected?.call();
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({required this.width, required this.language, required this.selected, required this.onTap});

  final double width;

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = GamePalette.of(context);
    final narrow = width < 140;
    final style = TextStyle(
      color: p.text,
      fontSize: narrow ? 13 : null,
      height: 1.15,
      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
    );
    return Semantics(
      button: true,
      selected: selected,
      label: language.name,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: width,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? p.gold.withValues(alpha: 0.18) : p.panelRaised,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: selected ? p.gold : p.border, width: selected ? 2 : 1),
          ),
          // Altura mínima igual em todos, para a grade ficar alinhada mesmo
          // quando um nome longo ("Bahasa Indonesia") quebra em duas linhas.
          constraints: BoxConstraints(minHeight: narrow ? 70 : 52),
          // Chip estreito (celular pequeno): bandeira em cima do nome, para o
          // nome ter a largura toda e não ser cortado no meio da palavra.
          child: narrow
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _Flag(language.country, width: 26),
                    const SizedBox(height: 4),
                    Text(
                      language.name,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: style,
                    ),
                  ],
                )
              : Row(
                  children: [
                    _Flag(language.country, width: 30),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(language.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: style),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _Flag extends StatelessWidget {
  const _Flag(this.country, {required this.width});

  final String country;
  final double width;

  @override
  Widget build(BuildContext context) => CountryFlag.fromCountryCode(
    country,
    theme: ImageTheme(width: width, height: width * 0.7, shape: const RoundedRectangle(3)),
  );
}
