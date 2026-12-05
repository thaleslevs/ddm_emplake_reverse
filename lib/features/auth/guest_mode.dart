import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/locale_controller.dart';
import '../game/domain/level.dart';

/// Visitante: jogou sem entrar. O jogo funciona igual, mas os números
/// resolvidos ficam só neste aparelho (sem Firestore, ranking nem loja).
///
/// Fica salvo para o app reabrir direto no jogo. Ao entrar com uma conta, o
/// modo visitante é desligado (veja `routerProvider`).
final guestModeProvider = NotifierProvider<GuestMode, bool>(GuestMode.new);

class GuestMode extends Notifier<bool> {
  static const _key = 'guestMode';

  @override
  bool build() => ref.watch(sharedPreferencesProvider).getBool(_key) ?? false;

  void enter() {
    state = true;
    ref.read(sharedPreferencesProvider).setBool(_key, true);
  }

  void leave() {
    if (!state) return;
    state = false;
    ref.read(sharedPreferencesProvider).remove(_key);
  }
}

/// Números resolvidos pelo visitante, guardados no próprio navegador.
final guestProgressProvider = Provider<GuestProgress>((ref) => GuestProgress(ref));

class GuestProgress {
  GuestProgress(this._ref);

  final Ref _ref;
  static const _key = 'guestSolved';

  Map<Level, Set<String>> load() {
    final raw = _ref.read(sharedPreferencesProvider).getString(_key);
    final byLevel = {for (final level in Level.values) level: <String>{}};
    if (raw == null) return byLevel;
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;
      for (final MapEntry(:key, :value) in data.entries) {
        final level = Level.values.asNameMap()[key];
        if (level != null && value is List) byLevel[level]!.addAll(value.whereType<String>());
      }
    } on FormatException {
      // Dado corrompido: começa do zero.
    }
    return byLevel;
  }

  void save(Map<Level, Set<String>> solved) {
    final data = {for (final MapEntry(:key, :value) in solved.entries) key.name: value.toList()};
    _ref.read(sharedPreferencesProvider).setString(_key, jsonEncode(data));
  }
}
