import 'package:firebase_auth/firebase_auth.dart' hide EmailAuthProvider;
import 'package:firebase_ui_auth/firebase_ui_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/game_palette.dart';
import '../../core/ui/felt_background.dart';
import '../../core/ui/game_controls.dart';
import '../../core/ui/language_selector.dart';
import '../../core/ui/corner_buttons.dart';
import '../../l10n/gen/app_localizations.dart';
import 'guest_mode.dart';

/// Integrantes do grupo, mostrados na tela de login.
const teamMembers = ['Caio Monteiro Arraes', 'Thales Leonardo Euler Vieira de Sousa'];

/// Login com o `firebase_ui_auth` (e-mail/senha e, se configurado, Google),
/// com o título do jogo, os nomes do grupo, o seletor de idioma e a opção de
/// jogar sem entrar (o progresso fica só no aparelho).
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  /// Entrar ou criar conta, na mesma tela.
  ///
  /// A troca é um botão nosso em vez do link "Inscrever-se" do firebase_ui:
  /// aquele link é um trecho de texto clicável que não respondia ao toque no
  /// navegador do celular.
  bool _register = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final title = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GameTitle(l10n.appTitle),
    );

    final providers = FirebaseUIAuth.providersFor(FirebaseAuth.instance.app);
    Widget header(BuildContext context, BoxConstraints constraints, double shrinkOffset) => Center(child: title);
    Widget side(BuildContext context, BoxConstraints constraints) => Center(child: title);
    Widget subtitle(BuildContext context, AuthAction action) => _AuthSubtitle(
      register: _register,
      onSwitch: () => setState(() => _register = !_register),
    );
    Widget footer(BuildContext context, AuthAction action) =>
        const Column(children: [_GuestButton(), _TeamFooter()]);

    return FeltBackground(
      child: Stack(
        children: [
          Theme(
            // O fundo do jogo aparece por trás da tela do firebase_ui.
            data: theme.copyWith(scaffoldBackgroundColor: Colors.transparent),
            child: _register
                ? RegisterScreen(
                    providers: providers,
                    headerMaxExtent: 180,
                    headerBuilder: header,
                    sideBuilder: side,
                    showAuthActionSwitch: false,
                    subtitleBuilder: subtitle,
                    footerBuilder: footer,
                  )
                : SignInScreen(
                    providers: providers,
                    headerMaxExtent: 180,
                    headerBuilder: header,
                    sideBuilder: side,
                    showAuthActionSwitch: false,
                    subtitleBuilder: subtitle,
                    footerBuilder: footer,
                  ),
          ),
          const Positioned(
            top: 8,
            left: 8,
            child: SafeArea(child: ThemeModeToggleButton()),
          ),
          const Positioned(
            top: 8,
            right: 8,
            child: SafeArea(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [LanguageSelector(), SizedBox(width: 8), AudioButtons()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Texto de apoio e o botão que alterna entre entrar e criar conta.
class _AuthSubtitle extends StatelessWidget {
  const _AuthSubtitle({required this.register, required this.onSwitch});

  final bool register;
  final VoidCallback onSwitch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final p = GamePalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            register ? l10n.registerSubtitle : l10n.loginSubtitle,
            style: text.bodyMedium!.copyWith(color: p.textMuted),
          ),
          const SizedBox(height: 4),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                register ? l10n.loginHasAccount : l10n.loginNoAccount,
                style: text.bodySmall!.copyWith(color: p.text),
              ),
              TextButton(
                onPressed: onSwitch,
                style: TextButton.styleFrom(minimumSize: const Size(48, 40)),
                child: Text(
                  register ? l10n.loginSignInInstead : l10n.loginCreateAccount,
                  style: text.labelLarge!.copyWith(color: p.gold, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Entra no jogo sem conta.
class _GuestButton extends ConsumerWidget {
  const _GuestButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final p = GamePalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Divider(color: p.border)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(l10n.loginOr, style: text.labelMedium!.copyWith(color: p.textMuted)),
              ),
              Expanded(child: Divider(color: p.border)),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                ref.read(guestModeProvider.notifier).enter();
                context.go('/play');
              },
              icon: Icon(Icons.sports_esports_rounded, color: p.gold),
              label: Text(l10n.loginGuest, style: TextStyle(color: p.text, fontWeight: FontWeight.w700)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                side: BorderSide(color: p.gold.withValues(alpha: 0.7)),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(l10n.loginGuestHint, textAlign: TextAlign.center, style: text.bodySmall!.copyWith(color: p.textMuted)),
        ],
      ),
    );
  }
}

class _TeamFooter extends StatelessWidget {
  const _TeamFooter();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final p = GamePalette.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          Text(l10n.loginTeam, style: text.labelMedium!.copyWith(color: p.textMuted)),
          const SizedBox(height: 4),
          for (final name in teamMembers)
            Text(
              name,
              textAlign: TextAlign.center,
              style: text.bodyMedium!.copyWith(color: p.text, fontWeight: FontWeight.w600),
            ),
        ],
      ),
    );
  }
}
