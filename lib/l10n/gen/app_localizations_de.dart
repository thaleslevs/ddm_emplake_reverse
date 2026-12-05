// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Melde dich an, um deine gelösten Zahlen zu speichern.';

  @override
  String get registerSubtitle =>
      'Erstelle ein Konto, um die Zahlen zu speichern, die du löst.';

  @override
  String get loginTeam => 'Entwickelt von';

  @override
  String get signOut => 'Abmelden';

  @override
  String get loadingSolved => 'Deine Zahlen werden geladen…';

  @override
  String get solvedLoadError =>
      'Deine gelösten Zahlen konnten nicht geladen werden. Neue Lösungen werden trotzdem gespeichert.';

  @override
  String get navPlay => 'Spielen';

  @override
  String get navHelp => 'Hilfe';

  @override
  String get navSettings => 'Einstellungen';

  @override
  String get helpTitle => 'So wird gespielt';

  @override
  String get helpRuleGoal =>
      'Bilde eine wahre Gleichung mit den 4 Ziffern der Zahl, in der Reihenfolge, in der sie stehen.';

  @override
  String get helpRuleDrag =>
      'Ziehe Operatoren vor, zwischen oder hinter die Ziffern. Um ein Teil zu entfernen, ziehe es heraus oder tippe zweimal darauf.';

  @override
  String get helpRuleEquals =>
      'Das =-Zeichen ist ein einzelnes Teil: Setze es dort, wo sich die Gleichung teilt.';

  @override
  String get helpRuleNoJoin =>
      'Ziffern werden nicht verbunden: 2 3 ist nicht 23. Zwischen zwei Ziffern muss immer ein Operator stehen.';

  @override
  String get helpRuleLevels =>
      'Je schwerer die Stufe, desto weniger Operatoren. Nur Leicht erlaubt Divisionen, die nicht aufgehen.';

  @override
  String get helpRuleSolved =>
      'Jede gelöste Zahl wird in deinem Konto gespeichert und kommt auf dieser Stufe nicht wieder. Wenn du nicht weiterkommst, nimm Überspringen.';

  @override
  String get helpClose => 'Verstanden';

  @override
  String get helpRuleScore =>
      'Jede gelöste Zahl bringt Punkte je nach Stufe: Leicht 1, Mittel 2, Fortgeschritten 3 und Schwer 5. Deine Punkte werden in deinem Konto gespeichert.';

  @override
  String get helpRuleShop =>
      'Gib Punkte im Shop für Clown-Kostüme und Gewinneffekte aus. Die Rangliste zählt alle jemals verdienten Punkte, auch die ausgegebenen.';

  @override
  String get navScores => 'Punkte';

  @override
  String get navShop => 'Shop';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points Punkte verdient',
      one: '$points Punkt verdient',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Guthaben: $points Punkte',
      one: 'Guthaben: $points Punkt',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Punkte';

  @override
  String get scoresRanking => 'Gesamtrangliste';

  @override
  String get scoresMine => 'Meine Zahlen';

  @override
  String rankingNickname(String name) {
    return 'Dein Spitzname: $name';
  }

  @override
  String get rankingEditNickname => 'Ändern';

  @override
  String get rankingNote =>
      'Die Rangliste zählt alle Punkte, die jemand je verdient hat; Ausgaben im Shop kosten niemanden seinen Platz.';

  @override
  String get rankingLoadError => 'Die Rangliste konnte nicht geladen werden.';

  @override
  String get rankingEmpty => 'Noch hat niemand gepunktet. Sei der Erste!';

  @override
  String get rankingYou => 'du';

  @override
  String rankingPosition(int position) {
    return '$position.';
  }

  @override
  String get nicknameDialogTitle => 'Dein Spitzname in der Rangliste';

  @override
  String get nicknameHint => '1 bis 20 Zeichen';

  @override
  String get shopTitle => 'Shop';

  @override
  String get shopSkins => 'Clown-Kostüme';

  @override
  String get shopEffects => 'Gewinneffekt';

  @override
  String get shopEffectsHint =>
      'Das erscheint auf dem Bildschirm, wenn du eine Zahl löst. Tippe auf Testen, um es zu sehen.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Kaufen · $price',
      zero: 'Gratis',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Noch $points nötig',
      one: 'Noch $points nötig',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Benutzen';

  @override
  String get shopEquipped => 'In Benutzung';

  @override
  String get shopTry => 'Testen';

  @override
  String get shopBought => 'Gekauft! Ist jetzt aktiv.';

  @override
  String get shopNotEnough => 'Nicht genug Punkte.';

  @override
  String get shopBuyError =>
      'Der Kauf konnte nicht abgeschlossen werden. Versuch es noch einmal.';

  @override
  String get skinClassic => 'Klassisch';

  @override
  String get skinWizard => 'Zauberer';

  @override
  String get skinRobot => 'Roboter';

  @override
  String get skinPirate => 'Pirat';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronaut';

  @override
  String get skinSkeleton => 'Skelett';

  @override
  String get effectClowns => 'Clowns';

  @override
  String get effectConfetti => 'Konfetti';

  @override
  String get effectStars => 'Sterne';

  @override
  String get effectCoins => 'Münzregen';

  @override
  String get effectFireworks => 'Feuerwerk';

  @override
  String get musicVolume => 'Musiklautstärke';

  @override
  String get soundVolume => 'Effektlautstärke';

  @override
  String get scoreTitle => 'Punkte';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Zahlen gelöst',
      one: '$count Zahl gelöst',
      zero: 'Noch keine Zahl gelöst',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points Punkte',
      one: '+$points Punkt',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Du hast noch keine Zahl gelöst. Deine Lösungen erscheinen hier.';

  @override
  String get historyLoadError => 'Der Verlauf konnte nicht geladen werden.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsMode => 'Darstellung';

  @override
  String get modeSystem => 'System';

  @override
  String get modeLight => 'Hell';

  @override
  String get modeDark => 'Dunkel';

  @override
  String get settingsAccent => 'Akzentfarbe';

  @override
  String get accentTheme => 'Vom Design';

  @override
  String get accentCoral => 'Koralle';

  @override
  String get accentSky => 'Himmel';

  @override
  String get accentMint => 'Minze';

  @override
  String get accentViolet => 'Violett';

  @override
  String get accentRose => 'Rosa';

  @override
  String get settingsFont => 'Schriftart';

  @override
  String get settingsTextSize => 'Textgröße';

  @override
  String get sizeSmall => 'Klein';

  @override
  String get sizeMedium => 'Mittel';

  @override
  String get sizeLarge => 'Groß';

  @override
  String get sizeExtraLarge => 'Sehr groß';

  @override
  String get settingsPreview => 'So sieht der Text im Spiel aus.';

  @override
  String get settingsSound => 'Ton';

  @override
  String get soundTurnOn => 'Ton einschalten';

  @override
  String get soundTurnOff => 'Ton ausschalten';

  @override
  String get musicTurnOn => 'Musik einschalten';

  @override
  String get musicTurnOff => 'Musik ausschalten';

  @override
  String get music => 'Musik';

  @override
  String get musicHint =>
      'Eigener Soundtrack, vom Spiel selbst gespielt. Anfangs aus.';

  @override
  String get themeToLight => 'Zum hellen Modus wechseln';

  @override
  String get themeToDark => 'Zum dunklen Modus wechseln';

  @override
  String get soundEffects => 'Soundeffekte';

  @override
  String get soundEffectsHint =>
      'Töne für Lösungen, Fehler, Teile und Überspringen. Anfangs aus.';

  @override
  String settingsSignedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get themeFelt => 'Filz';

  @override
  String get themeCosmic => 'Kosmisch';

  @override
  String get themeMinimal => 'Minimal';

  @override
  String get levelEasy => 'Leicht';

  @override
  String get levelIntermediate => 'Mittel';

  @override
  String get levelAdvanced => 'Fortgeschritten';

  @override
  String get levelHard => 'Schwer';

  @override
  String get gameInstructions =>
      'Ziehe die Teile, um mit den 4 Ziffern eine wahre Gleichung zu bilden.';

  @override
  String get gameRemoveHint =>
      'Um ein Teil zu entfernen, ziehe es aus dem Ausdruck oder tippe zweimal darauf.';

  @override
  String get gameEqualsHolder => 'Ziehe das = in den Ausdruck';

  @override
  String get gamePreviewEmpty =>
      'Die Formel erscheint hier, während du sie baust.';

  @override
  String get gameCheck => 'Prüfen';

  @override
  String get gameClear => 'Leeren';

  @override
  String get gameSkip => 'Überspringen';

  @override
  String get gameNext => 'Nächste Zahl';

  @override
  String get solvedDialogTitle => 'Geschafft!';

  @override
  String verdictCorrect(String value) {
    return 'Richtig! Beide Seiten ergeben $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Noch nicht: Die linke Seite ergibt $left und die rechte $right.';
  }

  @override
  String get solvedTitle => 'Gelöst!';

  @override
  String get errMissingEquals => 'Setze das =-Zeichen in den Ausdruck.';

  @override
  String get errMultipleEquals => 'Verwende nur ein =-Zeichen.';

  @override
  String get errEmptyLeft => 'Links vom = fehlt etwas.';

  @override
  String get errEmptyRight => 'Rechts vom = fehlt etwas.';

  @override
  String get errDigitsMismatch =>
      'Die vier Ziffern müssen in ihrer ursprünglichen Reihenfolge bleiben.';

  @override
  String get errOperatorNotAllowed =>
      'Dieser Operator ist auf dieser Stufe nicht verfügbar.';

  @override
  String get errMissingOperator =>
      'Hier fehlt ein Operator. Ziffern werden nicht verbunden: 2 3 ist nicht 23.';

  @override
  String get errMissingOperand =>
      'Neben diesem Operator fehlt eine Zahl oder ein Ausdruck.';

  @override
  String get errUnclosedGroup =>
      'Diese Gruppe wurde geöffnet, aber nicht geschlossen.';

  @override
  String get errUnexpectedCloser => 'Diese Klammer passt zu keiner Öffnung.';

  @override
  String get errMisplacedFactorial =>
      'Das ! muss direkt nach einer Zahl oder Gruppe stehen.';

  @override
  String get errDivisionByZero => 'Durch null kann man nicht teilen.';

  @override
  String get errNonIntegerDivision =>
      'Auf dieser Stufe müssen Divisionen eine ganze Zahl ergeben.';

  @override
  String get errNegativeSqrt => 'Negative Zahlen haben keine Quadratwurzel.';

  @override
  String get errInvalidFactorial =>
      'Die Fakultät gibt es nur für nicht negative ganze Zahlen.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Fakultät zu groß (das Maximum ist $max!).';
  }

  @override
  String get errUndefinedResult => 'Diese Rechnung ergibt keine gültige Zahl.';

  @override
  String get errProfessorRejected =>
      'Der Prüfer des Professors akzeptiert das nicht: ganze Zahlen bis 32536, Potenzen mit Zahlen bis 9, nur ein ! auf einmal und exakte Wurzeln.';

  @override
  String get opPlus => 'Addition';

  @override
  String get opMinus => 'Subtraktion oder Minuszeichen';

  @override
  String get opTimes => 'Multiplikation';

  @override
  String get opDivide => 'Division';

  @override
  String get opPower => 'Potenz';

  @override
  String get opSqrt => 'Quadratwurzel';

  @override
  String get opCbrt => 'Kubikwurzel';

  @override
  String get opFactorial => 'Fakultät';

  @override
  String get opParenOpen => 'Klammer auf';

  @override
  String get opParenClose => 'Klammer zu';

  @override
  String get opAbsOpen => 'Betrag auf';

  @override
  String get opAbsClose => 'Betrag zu';

  @override
  String get opFloorOpen => 'Abrunden auf';

  @override
  String get opFloorClose => 'Abrunden zu';

  @override
  String get opCeilOpen => 'Aufrunden auf';

  @override
  String get opCeilClose => 'Aufrunden zu';

  @override
  String get opEquals => 'Gleich';

  @override
  String get loginGuest => 'Ohne Anmeldung spielen';

  @override
  String get loginGuestHint =>
      'Ohne Konto bleibt dein Fortschritt nur auf diesem Gerät.';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountButton => 'Konto';

  @override
  String get guestTitle => 'Du spielst als Gast';

  @override
  String get guestPrompt =>
      'Melde dich an oder erstelle ein Konto, um deine Zahlen in der Cloud zu speichern, in die Rangliste zu kommen und im Shop zu kaufen.';

  @override
  String get guestSignIn => 'Anmelden oder Konto erstellen';

  @override
  String get shopNeedsAccount =>
      'Melde dich mit einem Konto an, um im Shop zu kaufen.';

  @override
  String get close => 'Schließen';

  @override
  String get loginOr => 'oder';

  @override
  String get signOutError =>
      'Abmelden hat nicht geklappt. Versuch es noch einmal.';

  @override
  String get loginNoAccount => 'Noch kein Konto?';

  @override
  String get loginCreateAccount => 'Konto erstellen';

  @override
  String get loginHasAccount => 'Schon ein Konto?';

  @override
  String get loginSignInInstead => 'Anmelden';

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
  String get tutorialTitle => 'Erstes Spiel';

  @override
  String tutorialStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get tutorialDrag =>
      'Ziehe einen Operator aus der Palette in die Lücke zwischen zwei Ziffern. Hier: + zwischen 1 und 5 und × zwischen 2 und 3.';

  @override
  String get tutorialEquals =>
      'Ziehe das = dorthin, wo sich die Gleichung in zwei Seiten teilt: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Tippe auf Prüfen. Haben beide Seiten denselben Wert, ist es richtig! Um ein Teil zu entfernen, zieh es heraus oder tippe zweimal darauf.';

  @override
  String get tutorialSkip => 'Überspringen';

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialPlay => 'Spielen!';

  @override
  String get tutorialBack => 'Zurück';

  @override
  String get helpShowTutorial => 'Anleitung zeigen';
}
