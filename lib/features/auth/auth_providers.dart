import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' show FirebaseUIAuth;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Usuário logado (ou `null`), acompanhando entradas e saídas.
final authUserProvider = StreamProvider<User?>((ref) => FirebaseAuth.instance.authStateChanges());

/// Sai da conta.
///
/// Não usa `FirebaseUIAuth.signOut` na web: no navegador do celular o Flutter
/// se identifica como Android/iOS e o firebase_ui tenta deslogar do Google pelo
/// plugin nativo, que falha antes de sair do Firebase (o botão "não fazia
/// nada"). Na web o login do Google é um popup do próprio Firebase, então sair
/// do Firebase basta.
Future<void> signOutUser() async {
  if (kIsWeb) {
    await FirebaseAuth.instance.signOut();
    return;
  }
  try {
    await FirebaseUIAuth.signOut();
  } finally {
    // Garante a saída mesmo se o provedor falhar.
    if (FirebaseAuth.instance.currentUser != null) await FirebaseAuth.instance.signOut();
  }
}
