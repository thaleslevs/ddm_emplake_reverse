// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Inicia sesión para guardar los números que ya resolviste.';

  @override
  String get registerSubtitle =>
      'Crea una cuenta para guardar los números que resuelvas.';

  @override
  String get loginTeam => 'Hecho por';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get loadingSolved => 'Cargando tus números…';

  @override
  String get solvedLoadError =>
      'No se pudieron cargar tus números resueltos. Los próximos aciertos se seguirán guardando.';

  @override
  String get navPlay => 'Jugar';

  @override
  String get navHelp => 'Ayuda';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get helpTitle => 'Cómo jugar';

  @override
  String get helpRuleGoal =>
      'Forma una igualdad verdadera usando los 4 dígitos del número, en el orden en que aparecen.';

  @override
  String get helpRuleDrag =>
      'Arrastra operadores antes, entre o después de los dígitos. Para quitar una pieza, arrástrala fuera o tócala dos veces.';

  @override
  String get helpRuleEquals =>
      'El signo = es una sola pieza: colócalo donde se divide la igualdad.';

  @override
  String get helpRuleNoJoin =>
      'Los dígitos no se juntan: 2 3 no es 23. Entre dos dígitos siempre debe haber un operador.';

  @override
  String get helpRuleLevels =>
      'Cuanto más difícil el nivel, menos operadores. Solo Fácil acepta divisiones que no dan un número entero.';

  @override
  String get helpRuleSolved =>
      'Cada número que resuelves se guarda en tu cuenta y no vuelve a salir en ese nivel. Si te atascas, usa Saltar.';

  @override
  String get helpClose => 'Entendido';

  @override
  String get helpRuleScore =>
      'Cada número resuelto vale puntos según el nivel: Fácil 1, Intermedio 2, Avanzado 3 y Difícil 5. Tu puntuación se guarda en tu cuenta.';

  @override
  String get helpRuleShop =>
      'Gasta puntos en la Tienda en aspectos para los payasos y efectos de acierto. El ranking cuenta todos los puntos que ganaste, incluso los que gastaste.';

  @override
  String get navScores => 'Puntos';

  @override
  String get navShop => 'Tienda';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puntos ganados',
      one: '$points punto ganado',
      zero: '0 puntos ganados',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Saldo: $points puntos',
      one: 'Saldo: $points punto',
      zero: 'Saldo: 0 puntos',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Puntos';

  @override
  String get scoresRanking => 'Ranking global';

  @override
  String get scoresMine => 'Mis números';

  @override
  String rankingNickname(String name) {
    return 'Tu apodo: $name';
  }

  @override
  String get rankingEditNickname => 'Cambiar';

  @override
  String get rankingNote =>
      'El ranking usa todos los puntos que cada jugador ganó; gastar en la tienda no le quita el puesto a nadie.';

  @override
  String get rankingLoadError => 'No se pudo cargar el ranking.';

  @override
  String get rankingEmpty => 'Nadie ha puntuado todavía. ¡Sé el primero!';

  @override
  String get rankingYou => 'tú';

  @override
  String rankingPosition(int position) {
    return '$position.º';
  }

  @override
  String get nicknameDialogTitle => 'Tu apodo en el ranking';

  @override
  String get nicknameHint => 'De 1 a 20 caracteres';

  @override
  String get shopTitle => 'Tienda';

  @override
  String get shopSkins => 'Aspectos de los payasos';

  @override
  String get shopEffects => 'Efecto de acierto';

  @override
  String get shopEffectsHint =>
      'Lo que aparece en la pantalla cuando aciertas. Toca Probar para verlo.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Comprar · $price',
      zero: 'Gratis',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Faltan $points',
      one: 'Falta $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Usar';

  @override
  String get shopEquipped => 'En uso';

  @override
  String get shopTry => 'Probar';

  @override
  String get shopBought => '¡Comprado! Ya está en uso.';

  @override
  String get shopNotEnough => 'No tienes puntos suficientes.';

  @override
  String get shopBuyError =>
      'No se pudo completar la compra. Inténtalo de nuevo.';

  @override
  String get skinClassic => 'Clásico';

  @override
  String get skinWizard => 'Mago';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Pirata';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronauta';

  @override
  String get skinSkeleton => 'Calavera';

  @override
  String get effectClowns => 'Payasos';

  @override
  String get effectConfetti => 'Confeti';

  @override
  String get effectStars => 'Estrellas';

  @override
  String get effectCoins => 'Lluvia de monedas';

  @override
  String get effectFireworks => 'Fuegos artificiales';

  @override
  String get musicVolume => 'Volumen de la música';

  @override
  String get soundVolume => 'Volumen de los efectos';

  @override
  String get scoreTitle => 'Puntos';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count números resueltos',
      one: '$count número resuelto',
      zero: 'Ningún número resuelto todavía',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points puntos',
      one: '+$points punto',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Todavía no resolviste ningún número. Tus aciertos aparecen aquí.';

  @override
  String get historyLoadError => 'No se pudo cargar el historial.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsAccount => 'Cuenta';

  @override
  String get settingsMode => 'Apariencia';

  @override
  String get modeSystem => 'Sistema';

  @override
  String get modeLight => 'Claro';

  @override
  String get modeDark => 'Oscuro';

  @override
  String get settingsAccent => 'Color de acento';

  @override
  String get accentTheme => 'Del tema';

  @override
  String get accentCoral => 'Coral';

  @override
  String get accentSky => 'Cielo';

  @override
  String get accentMint => 'Menta';

  @override
  String get accentViolet => 'Violeta';

  @override
  String get accentRose => 'Rosa';

  @override
  String get settingsFont => 'Fuente del texto';

  @override
  String get settingsTextSize => 'Tamaño del texto';

  @override
  String get sizeSmall => 'Pequeño';

  @override
  String get sizeMedium => 'Mediano';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Muy grande';

  @override
  String get settingsPreview => 'Así se ve el texto del juego.';

  @override
  String get settingsSound => 'Sonido';

  @override
  String get soundTurnOn => 'Activar el sonido';

  @override
  String get soundTurnOff => 'Desactivar el sonido';

  @override
  String get musicTurnOn => 'Activar la música';

  @override
  String get musicTurnOff => 'Desactivar la música';

  @override
  String get music => 'Música';

  @override
  String get musicHint =>
      'Banda sonora original, tocada por el propio juego. Empieza desactivada.';

  @override
  String get themeToLight => 'Cambiar al modo claro';

  @override
  String get themeToDark => 'Cambiar al modo oscuro';

  @override
  String get soundEffects => 'Efectos de sonido';

  @override
  String get soundEffectsHint =>
      'Sonidos de acierto, error, piezas y saltar. Empiezan desactivados.';

  @override
  String settingsSignedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get themeFelt => 'Fieltro';

  @override
  String get themeCosmic => 'Cósmico';

  @override
  String get themeMinimal => 'Minimalista';

  @override
  String get levelEasy => 'Fácil';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzado';

  @override
  String get levelHard => 'Difícil';

  @override
  String get gameInstructions =>
      'Arrastra las piezas para formar una igualdad verdadera con los 4 dígitos.';

  @override
  String get gameRemoveHint =>
      'Para quitar una pieza, arrástrala fuera de la expresión o tócala dos veces.';

  @override
  String get gameEqualsHolder => 'Arrastra el = a la expresión';

  @override
  String get gamePreviewEmpty => 'La fórmula aparece aquí mientras la armas.';

  @override
  String get gameCheck => 'Comprobar';

  @override
  String get gameClear => 'Borrar';

  @override
  String get gameSkip => 'Saltar';

  @override
  String get gameNext => 'Siguiente número';

  @override
  String get solvedDialogTitle => '¡Acertaste!';

  @override
  String verdictCorrect(String value) {
    return '¡Correcto! Ambos lados valen $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Todavía no: el lado izquierdo vale $left y el derecho vale $right.';
  }

  @override
  String get solvedTitle => '¡Resuelto!';

  @override
  String get errMissingEquals => 'Coloca el signo = en la expresión.';

  @override
  String get errMultipleEquals => 'Usa un solo signo =.';

  @override
  String get errEmptyLeft => 'Falta algo a la izquierda del =.';

  @override
  String get errEmptyRight => 'Falta algo a la derecha del =.';

  @override
  String get errDigitsMismatch =>
      'Los cuatro dígitos deben seguir en su orden original.';

  @override
  String get errOperatorNotAllowed =>
      'Este operador no está disponible en este nivel.';

  @override
  String get errMissingOperator =>
      'Falta un operador aquí. Los dígitos no se juntan: 2 3 no es 23.';

  @override
  String get errMissingOperand =>
      'Falta un número o expresión junto a este operador.';

  @override
  String get errUnclosedGroup => 'Este grupo se abrió y no se cerró.';

  @override
  String get errUnexpectedCloser =>
      'Este cierre no corresponde a ninguna apertura.';

  @override
  String get errMisplacedFactorial =>
      'El ! debe ir justo después de un número o grupo.';

  @override
  String get errDivisionByZero => 'No se puede dividir entre cero.';

  @override
  String get errNonIntegerDivision =>
      'En este nivel, las divisiones deben dar un número entero.';

  @override
  String get errNegativeSqrt =>
      'Los números negativos no tienen raíz cuadrada.';

  @override
  String get errInvalidFactorial =>
      'El factorial solo existe para enteros no negativos.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Factorial demasiado grande (el máximo es $max!).';
  }

  @override
  String get errUndefinedResult => 'Este cálculo no da un número válido.';

  @override
  String get errProfessorRejected =>
      'El juez del profesor no acepta esta cuenta: usa enteros hasta 32536, potencias con números hasta 9, un ! cada vez y raíces exactas.';

  @override
  String get opPlus => 'Suma';

  @override
  String get opMinus => 'Resta o signo negativo';

  @override
  String get opTimes => 'Multiplicación';

  @override
  String get opDivide => 'División';

  @override
  String get opPower => 'Potencia';

  @override
  String get opSqrt => 'Raíz cuadrada';

  @override
  String get opCbrt => 'Raíz cúbica';

  @override
  String get opFactorial => 'Factorial';

  @override
  String get opParenOpen => 'Abrir paréntesis';

  @override
  String get opParenClose => 'Cerrar paréntesis';

  @override
  String get opAbsOpen => 'Abrir valor absoluto';

  @override
  String get opAbsClose => 'Cerrar valor absoluto';

  @override
  String get opFloorOpen => 'Abrir parte entera (redondea hacia abajo)';

  @override
  String get opFloorClose => 'Cerrar parte entera';

  @override
  String get opCeilOpen => 'Abrir techo (redondea hacia arriba)';

  @override
  String get opCeilClose => 'Cerrar techo';

  @override
  String get opEquals => 'Igual';

  @override
  String get loginGuest => 'Jugar sin iniciar sesión';

  @override
  String get loginGuestHint =>
      'Sin cuenta, tu progreso queda solo en este dispositivo.';

  @override
  String get accountTitle => 'Cuenta';

  @override
  String get accountButton => 'Cuenta';

  @override
  String get guestTitle => 'Estás jugando como invitado';

  @override
  String get guestPrompt =>
      'Inicia sesión o crea una cuenta para guardar tus números en la nube, entrar en el ranking y comprar en la tienda.';

  @override
  String get guestSignIn => 'Iniciar sesión o crear cuenta';

  @override
  String get shopNeedsAccount =>
      'Inicia sesión con una cuenta para comprar en la tienda.';

  @override
  String get close => 'Cerrar';

  @override
  String get loginOr => 'o';

  @override
  String get signOutError => 'No se pudo cerrar la sesión. Inténtalo de nuevo.';

  @override
  String get loginNoAccount => '¿No tienes cuenta?';

  @override
  String get loginCreateAccount => 'Crear cuenta';

  @override
  String get loginHasAccount => '¿Ya tienes cuenta?';

  @override
  String get loginSignInInstead => 'Iniciar sesión';

  @override
  String get fuiSignIn => 'Entrar';

  @override
  String get fuiRegister => 'Criar conta';

  @override
  String get fuiEmail => 'E-mail';

  @override
  String get fuiPassword => 'Senha';

  @override
  String get fuiConfirmPassword => 'Confirme a senha';

  @override
  String get fuiForgotPassword => 'Esqueceu a senha?';

  @override
  String get fuiForgotPasswordTitle => 'Esqueceu a senha';

  @override
  String get fuiForgotPasswordHint =>
      'Informe seu e-mail e enviaremos um link para redefinir a senha.';

  @override
  String get fuiResetPassword => 'Redefinir senha';

  @override
  String get fuiGoBack => 'Voltar';

  @override
  String get fuiResetEmailSent =>
      'Enviamos um e-mail com o link para redefinir a senha. Confira sua caixa de entrada.';

  @override
  String get fuiSignInWithGoogle => 'Entrar com o Google';

  @override
  String get fuiEmailRequired => 'Informe o e-mail';

  @override
  String get fuiEmailInvalid => 'Este não é um e-mail válido';

  @override
  String get fuiPasswordRequired => 'Informe a senha';

  @override
  String get fuiConfirmPasswordRequired => 'Confirme a senha';

  @override
  String get fuiPasswordsDontMatch => 'As senhas não são iguais';

  @override
  String get fuiWrongPassword => 'Senha errada ou conta sem senha';

  @override
  String get fuiUserNotFound => 'Não existe conta com este e-mail';

  @override
  String get fuiEmailTaken => 'Já existe uma conta com este e-mail';

  @override
  String get fuiWeakPassword => 'A senha precisa ter pelo menos 6 caracteres';

  @override
  String get fuiUnknownError => 'Algo deu errado. Tente de novo.';

  @override
  String get tutorialTitle => 'Primera partida';

  @override
  String tutorialStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get tutorialDrag =>
      'Arrastra un operador de la paleta al espacio entre dos dígitos. Aquí: + entre 1 y 5, y × entre 2 y 3.';

  @override
  String get tutorialEquals =>
      'Arrastra el = al lugar donde la igualdad se divide en dos lados: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Toca Comprobar. Si los dos lados valen lo mismo, ¡acertaste! Para quitar una pieza, arrástrala fuera o tócala dos veces.';

  @override
  String get tutorialSkip => 'Saltar';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialPlay => '¡Jugar!';

  @override
  String get tutorialBack => 'Atrás';

  @override
  String get helpShowTutorial => 'Ver tutorial';
}
