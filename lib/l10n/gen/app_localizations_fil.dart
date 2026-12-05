// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Mag-sign in para maitabi ang mga numerong nalutas mo na.';

  @override
  String get registerSubtitle =>
      'Gumawa ng account para maitabi ang mga numerong malulutas mo.';

  @override
  String get loginTeam => 'Ginawa nina';

  @override
  String get signOut => 'Mag-sign out';

  @override
  String get loadingSolved => 'Nilo-load ang mga numero mo…';

  @override
  String get solvedLoadError =>
      'Hindi ma-load ang mga nalutas mong numero. Maitatabi pa rin ang mga bagong sagot.';

  @override
  String get navPlay => 'Maglaro';

  @override
  String get navHelp => 'Tulong';

  @override
  String get navSettings => 'Mga setting';

  @override
  String get helpTitle => 'Paano maglaro';

  @override
  String get helpRuleGoal =>
      'Bumuo ng tamang pagkakapantay gamit ang 4 na digit ng numero, sa pagkakasunod-sunod nila.';

  @override
  String get helpRuleDrag =>
      'I-drag ang mga operator sa unahan, gitna o hulihan ng mga digit. Para alisin ang piyesa, i-drag ito palabas o i-double tap.';

  @override
  String get helpRuleEquals =>
      'Iisang piyesa ang tandang =: ilagay ito kung saan nahahati ang pagkakapantay.';

  @override
  String get helpRuleNoJoin =>
      'Hindi nagdudugtong ang mga digit: ang 2 3 ay hindi 23. Laging may operator sa pagitan ng dalawang digit.';

  @override
  String get helpRuleLevels =>
      'Habang humihirap ang level, kumokonti ang mga operator. Sa Madali lang puwede ang paghahating hindi buo ang sagot.';

  @override
  String get helpRuleSolved =>
      'Bawat numerong nalutas mo ay naitatabi sa account mo at hindi na lalabas ulit sa level na iyon. Kapag naipit ka, pindutin ang Laktawan.';

  @override
  String get helpClose => 'Gets ko na';

  @override
  String get helpRuleScore =>
      'Bawat nalutas na numero ay may puntos ayon sa level: Madali 1, Katamtaman 2, Advanced 3 at Mahirap 5. Naitatabi ang iskor mo sa account.';

  @override
  String get helpRuleShop =>
      'Gastusin ang puntos sa Tindahan para sa mga kasuotan ng payaso at epekto ng panalo. Binibilang ng ranking ang lahat ng puntos na nakuha mo, pati ang nagastos.';

  @override
  String get navScores => 'Iskor';

  @override
  String get navShop => 'Tindahan';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get save => 'I-save';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puntos ang nakuha',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Balanse: $points puntos',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Iskor';

  @override
  String get scoresRanking => 'Pangkalahatang ranking';

  @override
  String get scoresMine => 'Mga numero ko';

  @override
  String rankingNickname(String name) {
    return 'Palayaw mo: $name';
  }

  @override
  String get rankingEditNickname => 'Palitan';

  @override
  String get rankingNote =>
      'Ginagamit ng ranking ang lahat ng puntos na nakuha ng bawat manlalaro; walang bumababa dahil sa paggastos sa tindahan.';

  @override
  String get rankingLoadError => 'Hindi ma-load ang ranking.';

  @override
  String get rankingEmpty => 'Wala pang nakakapuntos. Ikaw na ang mauna!';

  @override
  String get rankingYou => 'ikaw';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'Palayaw mo sa ranking';

  @override
  String get nicknameHint => '1 hanggang 20 character';

  @override
  String get shopTitle => 'Tindahan';

  @override
  String get shopSkins => 'Kasuotan ng payaso';

  @override
  String get shopEffects => 'Epekto ng panalo';

  @override
  String get shopEffectsHint =>
      'Ang lumalabas sa screen kapag nalutas mo ang numero. I-tap ang Subukan para makita.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Bilhin · $price',
      zero: 'Libre',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Kulang ng $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Gamitin';

  @override
  String get shopEquipped => 'Ginagamit';

  @override
  String get shopTry => 'Subukan';

  @override
  String get shopBought => 'Nabili! Ginagamit na ngayon.';

  @override
  String get shopNotEnough => 'Kulang ang puntos.';

  @override
  String get shopBuyError => 'Hindi natapos ang pagbili. Subukan ulit.';

  @override
  String get skinClassic => 'Klasiko';

  @override
  String get skinWizard => 'Salamangkero';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Pirata';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronaut';

  @override
  String get skinSkeleton => 'Kalansay';

  @override
  String get effectClowns => 'Mga payaso';

  @override
  String get effectConfetti => 'Confetti';

  @override
  String get effectStars => 'Mga bituin';

  @override
  String get effectCoins => 'Ulan ng barya';

  @override
  String get effectFireworks => 'Paputok';

  @override
  String get musicVolume => 'Lakas ng musika';

  @override
  String get soundVolume => 'Lakas ng mga epekto';

  @override
  String get scoreTitle => 'Puntos';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numero ang nalutas',
      zero: 'Wala pang nalulutas na numero',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points puntos',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Wala ka pang nalulutas na numero. Dito lalabas ang mga sagot mo.';

  @override
  String get historyLoadError => 'Hindi ma-load ang history.';

  @override
  String get settingsTitle => 'Mga setting';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Wika';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsMode => 'Itsura';

  @override
  String get modeSystem => 'System';

  @override
  String get modeLight => 'Maliwanag';

  @override
  String get modeDark => 'Madilim';

  @override
  String get settingsAccent => 'Kulay ng accent';

  @override
  String get accentTheme => 'Sa tema';

  @override
  String get accentCoral => 'Koral';

  @override
  String get accentSky => 'Langit';

  @override
  String get accentMint => 'Mint';

  @override
  String get accentViolet => 'Lila';

  @override
  String get accentRose => 'Rosas';

  @override
  String get settingsFont => 'Font ng teksto';

  @override
  String get settingsTextSize => 'Laki ng teksto';

  @override
  String get sizeSmall => 'Maliit';

  @override
  String get sizeMedium => 'Katamtaman';

  @override
  String get sizeLarge => 'Malaki';

  @override
  String get sizeExtraLarge => 'Napakalaki';

  @override
  String get settingsPreview => 'Ganito ang itsura ng teksto ng laro.';

  @override
  String get settingsSound => 'Tunog';

  @override
  String get soundTurnOn => 'Buksan ang tunog';

  @override
  String get soundTurnOff => 'Patayin ang tunog';

  @override
  String get musicTurnOn => 'Buksan ang musika';

  @override
  String get musicTurnOff => 'Patayin ang musika';

  @override
  String get music => 'Musika';

  @override
  String get musicHint =>
      'Orihinal na musika na tinutugtog ng laro mismo. Nakapatay sa simula.';

  @override
  String get themeToLight => 'Lumipat sa maliwanag na mode';

  @override
  String get themeToDark => 'Lumipat sa madilim na mode';

  @override
  String get soundEffects => 'Mga sound effect';

  @override
  String get soundEffectsHint =>
      'Tunog sa tamang sagot, mali, piyesa at paglaktaw. Nakapatay sa simula.';

  @override
  String settingsSignedInAs(String email) {
    return 'Naka-sign in bilang $email';
  }

  @override
  String get themeFelt => 'Felt';

  @override
  String get themeCosmic => 'Kosmiko';

  @override
  String get themeMinimal => 'Minimal';

  @override
  String get levelEasy => 'Madali';

  @override
  String get levelIntermediate => 'Katamtaman';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get levelHard => 'Mahirap';

  @override
  String get gameInstructions =>
      'I-drag ang mga piyesa para bumuo ng tamang pagkakapantay gamit ang 4 na digit.';

  @override
  String get gameRemoveHint =>
      'Para alisin ang piyesa, i-drag ito palabas ng expression o i-double tap.';

  @override
  String get gameEqualsHolder => 'I-drag ang = sa expression';

  @override
  String get gamePreviewEmpty => 'Lalabas dito ang formula habang binubuo mo.';

  @override
  String get gameCheck => 'Suriin';

  @override
  String get gameClear => 'Burahin';

  @override
  String get gameSkip => 'Laktawan';

  @override
  String get gameNext => 'Susunod na numero';

  @override
  String get solvedDialogTitle => 'Tama!';

  @override
  String verdictCorrect(String value) {
    return 'Tama! Parehong $value ang dalawang panig.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Hindi pa: $left ang kaliwang panig at $right ang kanan.';
  }

  @override
  String get solvedTitle => 'Nalutas!';

  @override
  String get errMissingEquals => 'Ilagay ang tandang = sa expression.';

  @override
  String get errMultipleEquals => 'Isang tandang = lang ang gamitin.';

  @override
  String get errEmptyLeft => 'May kulang sa kaliwa ng =.';

  @override
  String get errEmptyRight => 'May kulang sa kanan ng =.';

  @override
  String get errDigitsMismatch =>
      'Dapat manatili sa orihinal na pagkakasunod ang apat na digit.';

  @override
  String get errOperatorNotAllowed =>
      'Hindi puwede ang operator na ito sa level na ito.';

  @override
  String get errMissingOperator =>
      'May kulang na operator dito. Hindi nagdudugtong ang mga digit: ang 2 3 ay hindi 23.';

  @override
  String get errMissingOperand =>
      'May kulang na numero o expression sa tabi ng operator na ito.';

  @override
  String get errUnclosedGroup => 'Binuksan ang grupong ito pero hindi isinara.';

  @override
  String get errUnexpectedCloser =>
      'Walang katugmang pambukas ang pansarang ito.';

  @override
  String get errMisplacedFactorial =>
      'Dapat sumunod agad ang ! sa isang numero o grupo.';

  @override
  String get errDivisionByZero => 'Hindi puwedeng hatiin sa zero.';

  @override
  String get errNonIntegerDivision =>
      'Sa level na ito, dapat buo ang sagot ng paghahati.';

  @override
  String get errNegativeSqrt => 'Walang square root ang negatibong numero.';

  @override
  String get errInvalidFactorial =>
      'May factorial lang ang mga buong numerong hindi negatibo.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Masyadong malaki ang factorial (ang pinakamataas ay $max!).';
  }

  @override
  String get errUndefinedResult =>
      'Hindi wastong numero ang lumalabas sa kalkulasyong ito.';

  @override
  String get errProfessorRejected =>
      'Hindi tinatanggap ng checker ng propesor ito: gumamit ng buong numero hanggang 32536, power na may numerong hanggang 9, isang ! bawat isa, at eksaktong root.';

  @override
  String get opPlus => 'Pagdaragdag';

  @override
  String get opMinus => 'Pagbabawas o tandang negatibo';

  @override
  String get opTimes => 'Pagpaparami';

  @override
  String get opDivide => 'Paghahati';

  @override
  String get opPower => 'Lakas (exponent)';

  @override
  String get opSqrt => 'Square root';

  @override
  String get opCbrt => 'Cube root';

  @override
  String get opFactorial => 'Factorial';

  @override
  String get opParenOpen => 'Pambukas na panaklong';

  @override
  String get opParenClose => 'Pansarang panaklong';

  @override
  String get opAbsOpen => 'Pambukas ng absolute value';

  @override
  String get opAbsClose => 'Pansara ng absolute value';

  @override
  String get opFloorOpen => 'Pambukas ng floor (pababa)';

  @override
  String get opFloorClose => 'Pansara ng floor';

  @override
  String get opCeilOpen => 'Pambukas ng ceiling (pataas)';

  @override
  String get opCeilClose => 'Pansara ng ceiling';

  @override
  String get opEquals => 'Katumbas';

  @override
  String get loginGuest => 'Maglaro nang hindi nagsa-sign in';

  @override
  String get loginGuestHint =>
      'Kung walang account, sa device na ito lang maitatabi ang progreso mo.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountButton => 'Account';

  @override
  String get guestTitle => 'Naglalaro ka bilang bisita';

  @override
  String get guestPrompt =>
      'Mag-sign in o gumawa ng account para maitabi ang mga numero mo sa cloud, makasali sa ranking at makabili sa tindahan.';

  @override
  String get guestSignIn => 'Mag-sign in o gumawa ng account';

  @override
  String get shopNeedsAccount =>
      'Mag-sign in gamit ang account para makabili sa tindahan.';

  @override
  String get close => 'Isara';

  @override
  String get loginOr => 'o';

  @override
  String get signOutError => 'Hindi maka-sign out. Subukan ulit.';

  @override
  String get loginNoAccount => 'Wala ka pang account?';

  @override
  String get loginCreateAccount => 'Gumawa ng account';

  @override
  String get loginHasAccount => 'May account ka na?';

  @override
  String get loginSignInInstead => 'Mag-sign in';

  @override
  String get fuiSignIn => 'Mag-sign in';

  @override
  String get fuiRegister => 'Gumawa ng account';

  @override
  String get fuiEmail => 'Email';

  @override
  String get fuiPassword => 'Password';

  @override
  String get fuiConfirmPassword => 'Kumpirmahin ang password';

  @override
  String get fuiForgotPassword => 'Nakalimutan ang password?';

  @override
  String get fuiForgotPasswordTitle => 'Nakalimutan ang password';

  @override
  String get fuiForgotPasswordHint =>
      'Ilagay ang email mo at magpapadala kami ng link para i-reset ang password.';

  @override
  String get fuiResetPassword => 'I-reset ang password';

  @override
  String get fuiGoBack => 'Bumalik';

  @override
  String get fuiResetEmailSent =>
      'Nagpadala kami ng email na may link para i-reset ang password. Tingnan ang inbox mo.';

  @override
  String get fuiSignInWithGoogle => 'Mag-sign in gamit ang Google';

  @override
  String get fuiEmailRequired => 'Kailangan ang email';

  @override
  String get fuiEmailInvalid => 'Hindi wastong email ito';

  @override
  String get fuiPasswordRequired => 'Kailangan ang password';

  @override
  String get fuiConfirmPasswordRequired => 'Pakikumpirma ang password';

  @override
  String get fuiPasswordsDontMatch => 'Hindi magkatugma ang mga password';

  @override
  String get fuiWrongPassword =>
      'Mali ang password, o walang password ang account';

  @override
  String get fuiUserNotFound => 'Walang account na may ganitong email';

  @override
  String get fuiEmailTaken => 'May account na gamit ang email na ito';

  @override
  String get fuiWeakPassword =>
      'Dapat may hindi bababa sa 6 na character ang password';

  @override
  String get fuiUnknownError => 'May nangyaring mali. Subukan ulit.';

  @override
  String get tutorialTitle => 'Unang laro';

  @override
  String tutorialStep(int step, int total) {
    return 'Hakbang $step sa $total';
  }

  @override
  String get tutorialDrag =>
      'I-drag ang isang operator mula sa palette papunta sa puwang sa pagitan ng dalawang digit. Dito: + sa pagitan ng 1 at 5, at × sa pagitan ng 2 at 3.';

  @override
  String get tutorialEquals =>
      'I-drag ang = kung saan nahahati sa dalawang panig ang pagkakapantay: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'I-tap ang Suriin. Kapag pareho ang halaga ng dalawang panig, tama ka! Para alisin ang piyesa, i-drag ito palabas o i-double tap.';

  @override
  String get tutorialSkip => 'Laktawan';

  @override
  String get tutorialNext => 'Susunod';

  @override
  String get tutorialPlay => 'Maglaro!';

  @override
  String get tutorialBack => 'Bumalik';

  @override
  String get helpShowTutorial => 'Ipakita ang tutorial';
}
