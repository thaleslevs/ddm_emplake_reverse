// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'Zaloguj się, aby zapisywać rozwiązane liczby.';

  @override
  String get registerSubtitle =>
      'Załóż konto, aby zapisywać liczby, które rozwiążesz.';

  @override
  String get loginTeam => 'Autorzy';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get loadingSolved => 'Wczytywanie twoich liczb…';

  @override
  String get solvedLoadError =>
      'Nie udało się wczytać rozwiązanych liczb. Kolejne rozwiązania i tak zostaną zapisane.';

  @override
  String get navPlay => 'Graj';

  @override
  String get navHelp => 'Pomoc';

  @override
  String get navSettings => 'Ustawienia';

  @override
  String get helpTitle => 'Jak grać';

  @override
  String get helpRuleGoal =>
      'Ułóż prawdziwą równość z 4 cyfr liczby, w kolejności, w jakiej występują.';

  @override
  String get helpRuleDrag =>
      'Przeciągaj operatory przed cyfry, między nie lub za nie. Aby usunąć element, wyciągnij go lub dotknij go dwa razy.';

  @override
  String get helpRuleEquals =>
      'Znak = to jeden element: postaw go tam, gdzie równość się dzieli.';

  @override
  String get helpRuleNoJoin =>
      'Cyfry się nie łączą: 2 3 to nie 23. Między dwiema cyframi zawsze musi być operator.';

  @override
  String get helpRuleLevels =>
      'Im trudniejszy poziom, tym mniej operatorów. Tylko Łatwy przyjmuje dzielenie z resztą.';

  @override
  String get helpRuleSolved =>
      'Każda rozwiązana liczba zapisuje się na koncie i nie wraca na tym poziomie. Jeśli utkniesz, użyj Pomiń.';

  @override
  String get helpClose => 'Rozumiem';

  @override
  String get helpRuleScore =>
      'Każda rozwiązana liczba daje punkty zależnie od poziomu: Łatwy 1, Średni 2, Zaawansowany 3 i Trudny 5. Wynik zapisuje się na twoim koncie.';

  @override
  String get helpRuleShop =>
      'Wydawaj punkty w Sklepie na stroje klaunów i efekty wygranej. Ranking liczy wszystkie zdobyte punkty, także wydane.';

  @override
  String get navScores => 'Wyniki';

  @override
  String get navShop => 'Sklep';

  @override
  String get cancel => 'Anuluj';

  @override
  String get save => 'Zapisz';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points punktu zdobytego',
      many: '$points punktów zdobytych',
      few: '$points punkty zdobyte',
      one: '$points punkt zdobyty',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Saldo: $points punktu',
      many: 'Saldo: $points punktów',
      few: 'Saldo: $points punkty',
      one: 'Saldo: $points punkt',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Wyniki';

  @override
  String get scoresRanking => 'Ranking ogólny';

  @override
  String get scoresMine => 'Moje liczby';

  @override
  String rankingNickname(String name) {
    return 'Twój pseudonim: $name';
  }

  @override
  String get rankingEditNickname => 'Zmień';

  @override
  String get rankingNote =>
      'Ranking liczy wszystkie punkty zdobyte przez gracza; wydawanie w sklepie nikomu nie odbiera miejsca.';

  @override
  String get rankingLoadError => 'Nie udało się wczytać rankingu.';

  @override
  String get rankingEmpty => 'Nikt jeszcze nie zdobył punktów. Bądź pierwszy!';

  @override
  String get rankingYou => 'ty';

  @override
  String rankingPosition(int position) {
    return '$position.';
  }

  @override
  String get nicknameDialogTitle => 'Twój pseudonim w rankingu';

  @override
  String get nicknameHint => 'Od 1 do 20 znaków';

  @override
  String get shopTitle => 'Sklep';

  @override
  String get shopSkins => 'Stroje klaunów';

  @override
  String get shopEffects => 'Efekt wygranej';

  @override
  String get shopEffectsHint =>
      'To, co pojawia się na ekranie, gdy rozwiążesz liczbę. Dotknij Wypróbuj, aby zobaczyć.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Kup · $price',
      zero: 'Za darmo',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Brakuje $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Użyj';

  @override
  String get shopEquipped => 'W użyciu';

  @override
  String get shopTry => 'Wypróbuj';

  @override
  String get shopBought => 'Kupione! Już w użyciu.';

  @override
  String get shopNotEnough => 'Za mało punktów.';

  @override
  String get shopBuyError =>
      'Nie udało się dokończyć zakupu. Spróbuj ponownie.';

  @override
  String get skinClassic => 'Klasyczny';

  @override
  String get skinWizard => 'Czarodziej';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Pirat';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronauta';

  @override
  String get skinSkeleton => 'Szkielet';

  @override
  String get effectClowns => 'Klauni';

  @override
  String get effectConfetti => 'Konfetti';

  @override
  String get effectStars => 'Gwiazdy';

  @override
  String get effectCoins => 'Deszcz monet';

  @override
  String get effectFireworks => 'Fajerwerki';

  @override
  String get musicVolume => 'Głośność muzyki';

  @override
  String get soundVolume => 'Głośność efektów';

  @override
  String get scoreTitle => 'Punkty';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rozwiązanej liczby',
      many: '$count rozwiązanych liczb',
      few: '$count rozwiązane liczby',
      one: '$count rozwiązana liczba',
      zero: 'Brak rozwiązanych liczb',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points punktu',
      many: '+$points punktów',
      few: '+$points punkty',
      one: '+$points punkt',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Nie rozwiązałeś jeszcze żadnej liczby. Twoje rozwiązania pojawią się tutaj.';

  @override
  String get historyLoadError => 'Nie udało się wczytać historii.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsAccount => 'Konto';

  @override
  String get settingsMode => 'Wygląd';

  @override
  String get modeSystem => 'Systemowy';

  @override
  String get modeLight => 'Jasny';

  @override
  String get modeDark => 'Ciemny';

  @override
  String get settingsAccent => 'Kolor akcentu';

  @override
  String get accentTheme => 'Z motywu';

  @override
  String get accentCoral => 'Koral';

  @override
  String get accentSky => 'Niebo';

  @override
  String get accentMint => 'Mięta';

  @override
  String get accentViolet => 'Fiolet';

  @override
  String get accentRose => 'Róż';

  @override
  String get settingsFont => 'Czcionka tekstu';

  @override
  String get settingsTextSize => 'Rozmiar tekstu';

  @override
  String get sizeSmall => 'Mały';

  @override
  String get sizeMedium => 'Średni';

  @override
  String get sizeLarge => 'Duży';

  @override
  String get sizeExtraLarge => 'Bardzo duży';

  @override
  String get settingsPreview => 'Tak wygląda tekst w grze.';

  @override
  String get settingsSound => 'Dźwięk';

  @override
  String get soundTurnOn => 'Włącz dźwięk';

  @override
  String get soundTurnOff => 'Wyłącz dźwięk';

  @override
  String get musicTurnOn => 'Włącz muzykę';

  @override
  String get musicTurnOff => 'Wyłącz muzykę';

  @override
  String get music => 'Muzyka';

  @override
  String get musicHint =>
      'Oryginalna ścieżka dźwiękowa grana przez samą grę. Domyślnie wyłączona.';

  @override
  String get themeToLight => 'Przełącz na tryb jasny';

  @override
  String get themeToDark => 'Przełącz na tryb ciemny';

  @override
  String get soundEffects => 'Efekty dźwiękowe';

  @override
  String get soundEffectsHint =>
      'Dźwięki rozwiązania, błędu, elementów i pomijania. Domyślnie wyłączone.';

  @override
  String settingsSignedInAs(String email) {
    return 'Zalogowano jako $email';
  }

  @override
  String get themeFelt => 'Filc';

  @override
  String get themeCosmic => 'Kosmiczny';

  @override
  String get themeMinimal => 'Minimalistyczny';

  @override
  String get levelEasy => 'Łatwy';

  @override
  String get levelIntermediate => 'Średni';

  @override
  String get levelAdvanced => 'Zaawansowany';

  @override
  String get levelHard => 'Trudny';

  @override
  String get gameInstructions =>
      'Przeciągaj elementy, aby ułożyć prawdziwą równość z 4 cyfr.';

  @override
  String get gameRemoveHint =>
      'Aby usunąć element, wyciągnij go z wyrażenia lub dotknij go dwa razy.';

  @override
  String get gameEqualsHolder => 'Przeciągnij = do wyrażenia';

  @override
  String get gamePreviewEmpty => 'Tutaj pojawi się wzór, gdy go układasz.';

  @override
  String get gameCheck => 'Sprawdź';

  @override
  String get gameClear => 'Wyczyść';

  @override
  String get gameSkip => 'Pomiń';

  @override
  String get gameNext => 'Następna liczba';

  @override
  String get solvedDialogTitle => 'Udało się!';

  @override
  String verdictCorrect(String value) {
    return 'Dobrze! Obie strony są równe $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Jeszcze nie: lewa strona to $left, a prawa to $right.';
  }

  @override
  String get solvedTitle => 'Rozwiązane!';

  @override
  String get errMissingEquals => 'Wstaw znak = do wyrażenia.';

  @override
  String get errMultipleEquals => 'Użyj tylko jednego znaku =.';

  @override
  String get errEmptyLeft => 'Czegoś brakuje po lewej stronie =.';

  @override
  String get errEmptyRight => 'Czegoś brakuje po prawej stronie =.';

  @override
  String get errDigitsMismatch =>
      'Cztery cyfry muszą zostać w oryginalnej kolejności.';

  @override
  String get errOperatorNotAllowed =>
      'Ten operator nie jest dostępny na tym poziomie.';

  @override
  String get errMissingOperator =>
      'Tu brakuje operatora. Cyfry się nie łączą: 2 3 to nie 23.';

  @override
  String get errMissingOperand =>
      'Przy tym operatorze brakuje liczby lub wyrażenia.';

  @override
  String get errUnclosedGroup => 'Ta grupa została otwarta, ale nie zamknięta.';

  @override
  String get errUnexpectedCloser =>
      'To zamknięcie nie pasuje do żadnego otwarcia.';

  @override
  String get errMisplacedFactorial =>
      'Znak ! musi stać zaraz po liczbie lub grupie.';

  @override
  String get errDivisionByZero => 'Nie można dzielić przez zero.';

  @override
  String get errNonIntegerDivision =>
      'Na tym poziomie dzielenie musi dawać liczbę całkowitą.';

  @override
  String get errNegativeSqrt =>
      'Liczby ujemne nie mają pierwiastka kwadratowego.';

  @override
  String get errInvalidFactorial =>
      'Silnia istnieje tylko dla nieujemnych liczb całkowitych.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Za duża silnia (maksimum to $max!).';
  }

  @override
  String get errUndefinedResult => 'To działanie nie daje poprawnej liczby.';

  @override
  String get errProfessorRejected =>
      'Sprawdzarka profesora tego nie przyjmuje: liczby całkowite do 32536, potęgi z liczbami do 9, jeden ! naraz i dokładne pierwiastki.';

  @override
  String get opPlus => 'Dodawanie';

  @override
  String get opMinus => 'Odejmowanie lub znak minus';

  @override
  String get opTimes => 'Mnożenie';

  @override
  String get opDivide => 'Dzielenie';

  @override
  String get opPower => 'Potęga';

  @override
  String get opSqrt => 'Pierwiastek kwadratowy';

  @override
  String get opCbrt => 'Pierwiastek sześcienny';

  @override
  String get opFactorial => 'Silnia';

  @override
  String get opParenOpen => 'Otwórz nawias';

  @override
  String get opParenClose => 'Zamknij nawias';

  @override
  String get opAbsOpen => 'Otwórz wartość bezwzględną';

  @override
  String get opAbsClose => 'Zamknij wartość bezwzględną';

  @override
  String get opFloorOpen => 'Otwórz podłogę (zaokrąglenie w dół)';

  @override
  String get opFloorClose => 'Zamknij podłogę';

  @override
  String get opCeilOpen => 'Otwórz sufit (zaokrąglenie w górę)';

  @override
  String get opCeilClose => 'Zamknij sufit';

  @override
  String get opEquals => 'Równa się';

  @override
  String get loginGuest => 'Graj bez logowania';

  @override
  String get loginGuestHint =>
      'Bez konta postęp zostaje tylko na tym urządzeniu.';

  @override
  String get accountTitle => 'Konto';

  @override
  String get accountButton => 'Konto';

  @override
  String get guestTitle => 'Grasz jako gość';

  @override
  String get guestPrompt =>
      'Zaloguj się lub załóż konto, aby zapisywać liczby w chmurze, trafić do rankingu i kupować w sklepie.';

  @override
  String get guestSignIn => 'Zaloguj się lub załóż konto';

  @override
  String get shopNeedsAccount => 'Zaloguj się na konto, aby kupować w sklepie.';

  @override
  String get close => 'Zamknij';

  @override
  String get loginOr => 'lub';

  @override
  String get signOutError => 'Nie udało się wylogować. Spróbuj ponownie.';

  @override
  String get loginNoAccount => 'Nie masz konta?';

  @override
  String get loginCreateAccount => 'Załóż konto';

  @override
  String get loginHasAccount => 'Masz już konto?';

  @override
  String get loginSignInInstead => 'Zaloguj się';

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
  String get tutorialTitle => 'Pierwsza gra';

  @override
  String tutorialStep(int step, int total) {
    return 'Krok $step z $total';
  }

  @override
  String get tutorialDrag =>
      'Przeciągnij operator z palety w miejsce między dwiema cyframi. Tutaj: + między 1 a 5 oraz × między 2 a 3.';

  @override
  String get tutorialEquals =>
      'Przeciągnij = tam, gdzie równanie dzieli się na dwie strony: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Dotknij Sprawdź. Jeśli obie strony mają tę samą wartość, udało się! Aby usunąć element, wyciągnij go na zewnątrz lub dotknij go dwa razy.';

  @override
  String get tutorialSkip => 'Pomiń';

  @override
  String get tutorialNext => 'Dalej';

  @override
  String get tutorialPlay => 'Graj!';

  @override
  String get tutorialBack => 'Wstecz';

  @override
  String get helpShowTutorial => 'Pokaż samouczek';
}
