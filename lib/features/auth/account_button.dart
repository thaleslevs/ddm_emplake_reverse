import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../core/theme/game_palette.dart';
import '../../core/ui/corner_buttons.dart';
import '../../core/ui/game_controls.dart';
import '../../core/ui/page_frame.dart';
import '../../l10n/gen/app_localizations.dart';
import 'auth_providers.dart';

/// Botão de conta, no canto superior direito de todas as abas: mostra com
/// qual e-mail o jogador entrou e deixa sair. Para o visitante, leva ao login.
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authUserProvider).value ?? FirebaseAuth.instance.currentUser;
    return CornerButton(
      active: user != null,
      icon: user != null ? Icons.account_circle_rounded : Icons.person_outline_rounded,
      label: l10n.accountButton,
      onPressed: () => showAccountDialog(context),
    );
  }
}

Future<void> showAccountDialog(BuildContext context) {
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
        icon: Icon(Icons.account_circle_rounded, color: p.gold, size: 48),
        title: Text(l10n.accountTitle.toUpperCase(), style: GameType.display(32, p.gold)),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: AccountDetails(onDone: () => Navigator.of(dialogContext).pop()),
        ),
        actionsAlignment: MainAxisAlignment.center,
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

/// O que a conta mostra: o e-mail e "Sair", ou o convite para entrar.
/// Usado no diálogo do botão de conta e nas Configurações.
class AccountDetails extends ConsumerWidget {
  const AccountDetails({super.key, this.onDone});

  /// Chamado antes de sair ou de ir ao login (fecha o diálogo).
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final p = GamePalette.of(context);
    final text = Theme.of(context).textTheme;
    final user = ref.watch(authUserProvider).value ?? FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.guestTitle,
            textAlign: TextAlign.center,
            style: text.titleMedium!.copyWith(color: p.text, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(l10n.guestPrompt, textAlign: TextAlign.center, style: text.bodyMedium!.copyWith(color: p.textMuted)),
          const SizedBox(height: 16),
          // Encolhe o rótulo em telas estreitas em vez de estourar o painel.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: GameButton(
              label: l10n.guestSignIn,
              icon: Icons.login_rounded,
              kind: GameButtonKind.primary,
              onPressed: () {
                // Pega o roteador antes de fechar o diálogo (o contexto some junto).
                final router = GoRouter.of(context);
                onDone?.call();
                router.go('/login');
              },
            ),
          ),
        ],
      );
    }

    final email = user.email ?? user.displayName ?? '';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.settingsSignedInAs(email),
          textAlign: TextAlign.center,
          style: text.bodyLarge!.copyWith(color: p.text),
        ),
        const SizedBox(height: 16),
        Center(
          child: OutlinedButton.icon(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final error = l10n.signOutError;
              onDone?.call();
              try {
                await signOutUser();
              } catch (e) {
                debugPrint('Falha ao sair: $e');
                messenger.showSnackBar(SnackBar(content: Text(error)));
              }
            },
            icon: Icon(Icons.logout_rounded, color: p.red),
            label: Text(l10n.signOut, style: TextStyle(color: p.red)),
            style: OutlinedButton.styleFrom(side: BorderSide(color: p.red.withValues(alpha: 0.6))),
          ),
        ),
      ],
    );
  }
}

/// Aviso no lugar do ranking, do histórico e das compras para o visitante.
class GuestNotice extends StatelessWidget {
  const GuestNotice({super.key});

  @override
  Widget build(BuildContext context) => const GamePanel(child: AccountDetails());
}
