// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Accedi per salvare i numeri che hai già risolto.';

  @override
  String get registerSubtitle =>
      'Crea un account per salvare i numeri che risolvi.';

  @override
  String get loginTeam => 'Realizzato da';

  @override
  String get signOut => 'Esci';

  @override
  String get loadingSolved => 'Caricamento dei tuoi numeri…';

  @override
  String get solvedLoadError =>
      'Impossibile caricare i numeri risolti. I prossimi successi verranno comunque salvati.';

  @override
  String get navPlay => 'Gioca';

  @override
  String get navHelp => 'Aiuto';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get helpTitle => 'Come si gioca';

  @override
  String get helpRuleGoal =>
      'Forma un\'uguaglianza vera usando le 4 cifre del numero, nell\'ordine in cui compaiono.';

  @override
  String get helpRuleDrag =>
      'Trascina gli operatori prima, tra o dopo le cifre. Per togliere un pezzo, trascinalo fuori o toccalo due volte.';

  @override
  String get helpRuleEquals =>
      'Il segno = è un solo pezzo: mettilo dove l\'uguaglianza si divide.';

  @override
  String get helpRuleNoJoin =>
      'Le cifre non si uniscono: 2 3 non è 23. Tra due cifre ci deve sempre essere un operatore.';

  @override
  String get helpRuleLevels =>
      'Più il livello è difficile, meno operatori ci sono. Solo Facile accetta divisioni che non danno un numero intero.';

  @override
  String get helpRuleSolved =>
      'Ogni numero risolto viene salvato nel tuo account e non ricompare in quel livello. Se ti blocchi, usa Salta.';

  @override
  String get helpClose => 'Ho capito';

  @override
  String get helpRuleScore =>
      'Ogni numero risolto vale punti in base al livello: Facile 1, Intermedio 2, Avanzato 3 e Difficile 5. Il punteggio viene salvato nel tuo account.';

  @override
  String get helpRuleShop =>
      'Spendi i punti nel Negozio per costumi da clown ed effetti di vittoria. La classifica conta tutti i punti guadagnati, anche quelli spesi.';

  @override
  String get navScores => 'Punteggi';

  @override
  String get navShop => 'Negozio';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points punti guadagnati',
      one: '$points punto guadagnato',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Saldo: $points punti',
      one: 'Saldo: $points punto',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Punteggi';

  @override
  String get scoresRanking => 'Classifica generale';

  @override
  String get scoresMine => 'I miei numeri';

  @override
  String rankingNickname(String name) {
    return 'Il tuo soprannome: $name';
  }

  @override
  String get rankingEditNickname => 'Cambia';

  @override
  String get rankingNote =>
      'La classifica usa tutti i punti guadagnati da ogni giocatore; spendere nel negozio non fa perdere posizioni.';

  @override
  String get rankingLoadError => 'Impossibile caricare la classifica.';

  @override
  String get rankingEmpty => 'Nessuno ha ancora fatto punti. Sii il primo!';

  @override
  String get rankingYou => 'tu';

  @override
  String rankingPosition(int position) {
    return '$positionº';
  }

  @override
  String get nicknameDialogTitle => 'Il tuo soprannome in classifica';

  @override
  String get nicknameHint => 'Da 1 a 20 caratteri';

  @override
  String get shopTitle => 'Negozio';

  @override
  String get shopSkins => 'Costumi dei clown';

  @override
  String get shopEffects => 'Effetto di vittoria';

  @override
  String get shopEffectsHint =>
      'Cosa appare sullo schermo quando risolvi un numero. Tocca Prova per vederlo.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Compra · $price',
      zero: 'Gratis',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Mancano $points',
      one: 'Manca $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Usa';

  @override
  String get shopEquipped => 'In uso';

  @override
  String get shopTry => 'Prova';

  @override
  String get shopBought => 'Comprato! Ora è in uso.';

  @override
  String get shopNotEnough => 'Punti insufficienti.';

  @override
  String get shopBuyError => 'Impossibile completare l\'acquisto. Riprova.';

  @override
  String get skinClassic => 'Classico';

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
  String get skinSkeleton => 'Scheletro';

  @override
  String get effectClowns => 'Clown';

  @override
  String get effectConfetti => 'Coriandoli';

  @override
  String get effectStars => 'Stelle';

  @override
  String get effectCoins => 'Pioggia di monete';

  @override
  String get effectFireworks => 'Fuochi d\'artificio';

  @override
  String get musicVolume => 'Volume della musica';

  @override
  String get soundVolume => 'Volume degli effetti';

  @override
  String get scoreTitle => 'Punti';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numeri risolti',
      one: '$count numero risolto',
      zero: 'Ancora nessun numero risolto',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points punti',
      one: '+$points punto',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Non hai ancora risolto nessun numero. I tuoi successi appaiono qui.';

  @override
  String get historyLoadError => 'Impossibile caricare la cronologia.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsMode => 'Aspetto';

  @override
  String get modeSystem => 'Sistema';

  @override
  String get modeLight => 'Chiaro';

  @override
  String get modeDark => 'Scuro';

  @override
  String get settingsAccent => 'Colore di accento';

  @override
  String get accentTheme => 'Del tema';

  @override
  String get accentCoral => 'Corallo';

  @override
  String get accentSky => 'Cielo';

  @override
  String get accentMint => 'Menta';

  @override
  String get accentViolet => 'Viola';

  @override
  String get accentRose => 'Rosa';

  @override
  String get settingsFont => 'Carattere del testo';

  @override
  String get settingsTextSize => 'Dimensione del testo';

  @override
  String get sizeSmall => 'Piccolo';

  @override
  String get sizeMedium => 'Medio';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Molto grande';

  @override
  String get settingsPreview => 'Ecco come appare il testo del gioco.';

  @override
  String get settingsSound => 'Audio';

  @override
  String get soundTurnOn => 'Attiva il suono';

  @override
  String get soundTurnOff => 'Disattiva il suono';

  @override
  String get musicTurnOn => 'Attiva la musica';

  @override
  String get musicTurnOff => 'Disattiva la musica';

  @override
  String get music => 'Musica';

  @override
  String get musicHint =>
      'Colonna sonora originale, suonata dal gioco stesso. All\'inizio è spenta.';

  @override
  String get themeToLight => 'Passa alla modalità chiara';

  @override
  String get themeToDark => 'Passa alla modalità scura';

  @override
  String get soundEffects => 'Effetti sonori';

  @override
  String get soundEffectsHint =>
      'Suoni per successi, errori, pezzi e salti. All\'inizio sono spenti.';

  @override
  String settingsSignedInAs(String email) {
    return 'Accesso come $email';
  }

  @override
  String get themeFelt => 'Feltro';

  @override
  String get themeCosmic => 'Cosmico';

  @override
  String get themeMinimal => 'Minimale';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermedio';

  @override
  String get levelAdvanced => 'Avanzato';

  @override
  String get levelHard => 'Difficile';

  @override
  String get gameInstructions =>
      'Trascina i pezzi per formare un\'uguaglianza vera con le 4 cifre.';

  @override
  String get gameRemoveHint =>
      'Per togliere un pezzo, trascinalo fuori dall\'espressione o toccalo due volte.';

  @override
  String get gameEqualsHolder => 'Trascina il = nell\'espressione';

  @override
  String get gamePreviewEmpty => 'La formula compare qui mentre la costruisci.';

  @override
  String get gameCheck => 'Verifica';

  @override
  String get gameClear => 'Pulisci';

  @override
  String get gameSkip => 'Salta';

  @override
  String get gameNext => 'Numero successivo';

  @override
  String get solvedDialogTitle => 'Esatto!';

  @override
  String verdictCorrect(String value) {
    return 'Giusto! Entrambi i lati valgono $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Non ancora: il lato sinistro vale $left e il destro vale $right.';
  }

  @override
  String get solvedTitle => 'Risolto!';

  @override
  String get errMissingEquals => 'Metti il segno = nell\'espressione.';

  @override
  String get errMultipleEquals => 'Usa un solo segno =.';

  @override
  String get errEmptyLeft => 'Manca qualcosa a sinistra del =.';

  @override
  String get errEmptyRight => 'Manca qualcosa a destra del =.';

  @override
  String get errDigitsMismatch =>
      'Le quattro cifre devono restare nell\'ordine originale.';

  @override
  String get errOperatorNotAllowed =>
      'Questo operatore non è disponibile in questo livello.';

  @override
  String get errMissingOperator =>
      'Qui manca un operatore. Le cifre non si uniscono: 2 3 non è 23.';

  @override
  String get errMissingOperand =>
      'Manca un numero o un\'espressione accanto a questo operatore.';

  @override
  String get errUnclosedGroup => 'Questo gruppo è stato aperto ma non chiuso.';

  @override
  String get errUnexpectedCloser =>
      'Questa chiusura non corrisponde a nessuna apertura.';

  @override
  String get errMisplacedFactorial =>
      'Il ! deve venire subito dopo un numero o un gruppo.';

  @override
  String get errDivisionByZero => 'Non si può dividere per zero.';

  @override
  String get errNonIntegerDivision =>
      'In questo livello le divisioni devono dare un numero intero.';

  @override
  String get errNegativeSqrt => 'I numeri negativi non hanno radice quadrata.';

  @override
  String get errInvalidFactorial =>
      'Il fattoriale esiste solo per interi non negativi.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Fattoriale troppo grande (il massimo è $max!).';
  }

  @override
  String get errUndefinedResult => 'Questo calcolo non dà un numero valido.';

  @override
  String get errProfessorRejected =>
      'Il correttore del professore non accetta questo calcolo: interi fino a 32536, potenze con numeri fino a 9, un ! alla volta e radici esatte.';

  @override
  String get opPlus => 'Addizione';

  @override
  String get opMinus => 'Sottrazione o segno negativo';

  @override
  String get opTimes => 'Moltiplicazione';

  @override
  String get opDivide => 'Divisione';

  @override
  String get opPower => 'Potenza';

  @override
  String get opSqrt => 'Radice quadrata';

  @override
  String get opCbrt => 'Radice cubica';

  @override
  String get opFactorial => 'Fattoriale';

  @override
  String get opParenOpen => 'Apri parentesi';

  @override
  String get opParenClose => 'Chiudi parentesi';

  @override
  String get opAbsOpen => 'Apri valore assoluto';

  @override
  String get opAbsClose => 'Chiudi valore assoluto';

  @override
  String get opFloorOpen => 'Apri parte intera (arrotonda per difetto)';

  @override
  String get opFloorClose => 'Chiudi parte intera';

  @override
  String get opCeilOpen => 'Apri arrotondamento per eccesso';

  @override
  String get opCeilClose => 'Chiudi arrotondamento per eccesso';

  @override
  String get opEquals => 'Uguale';

  @override
  String get loginGuest => 'Gioca senza accedere';

  @override
  String get loginGuestHint =>
      'Senza account, i tuoi progressi restano solo su questo dispositivo.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountButton => 'Account';

  @override
  String get guestTitle => 'Stai giocando come ospite';

  @override
  String get guestPrompt =>
      'Accedi o crea un account per salvare i tuoi numeri nel cloud, entrare in classifica e comprare nel negozio.';

  @override
  String get guestSignIn => 'Accedi o crea un account';

  @override
  String get shopNeedsAccount =>
      'Accedi con un account per comprare nel negozio.';

  @override
  String get close => 'Chiudi';

  @override
  String get loginOr => 'oppure';

  @override
  String get signOutError => 'Impossibile uscire. Riprova.';

  @override
  String get loginNoAccount => 'Non hai un account?';

  @override
  String get loginCreateAccount => 'Crea account';

  @override
  String get loginHasAccount => 'Hai già un account?';

  @override
  String get loginSignInInstead => 'Accedi';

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
  String get tutorialTitle => 'Prima partita';

  @override
  String tutorialStep(int step, int total) {
    return 'Passo $step di $total';
  }

  @override
  String get tutorialDrag =>
      'Trascina un operatore dalla tavolozza nello spazio tra due cifre. Qui: + tra 1 e 5, e × tra 2 e 3.';

  @override
  String get tutorialEquals =>
      'Trascina l\'= dove l\'uguaglianza si divide in due lati: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Tocca Verifica. Se i due lati hanno lo stesso valore, hai indovinato! Per togliere un pezzo, trascinalo fuori o toccalo due volte.';

  @override
  String get tutorialSkip => 'Salta';

  @override
  String get tutorialNext => 'Avanti';

  @override
  String get tutorialPlay => 'Gioca!';

  @override
  String get tutorialBack => 'Indietro';

  @override
  String get helpShowTutorial => 'Vedi tutorial';
}
