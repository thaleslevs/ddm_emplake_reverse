// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'നിങ്ങൾ പരിഹരിച്ച സംഖ്യകൾ സൂക്ഷിക്കാൻ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get registerSubtitle =>
      'നിങ്ങൾ പരിഹരിക്കുന്ന സംഖ്യകൾ സൂക്ഷിക്കാൻ ഒരു അക്കൗണ്ട് ഉണ്ടാക്കുക.';

  @override
  String get loginTeam => 'നിർമ്മിച്ചത്';

  @override
  String get signOut => 'സൈൻ ഔട്ട്';

  @override
  String get loadingSolved => 'നിങ്ങളുടെ സംഖ്യകൾ ലോഡ് ചെയ്യുന്നു…';

  @override
  String get solvedLoadError =>
      'പരിഹരിച്ച സംഖ്യകൾ ലോഡ് ചെയ്യാനായില്ല. പുതിയ ഉത്തരങ്ങൾ തുടർന്നും സൂക്ഷിക്കും.';

  @override
  String get navPlay => 'കളിക്കുക';

  @override
  String get navHelp => 'സഹായം';

  @override
  String get navSettings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get helpTitle => 'എങ്ങനെ കളിക്കാം';

  @override
  String get helpRuleGoal =>
      'സംഖ്യയിലെ 4 അക്കങ്ങൾ അവ വരുന്ന ക്രമത്തിൽ തന്നെ ഉപയോഗിച്ച് ശരിയായ ഒരു സമവാക്യം ഉണ്ടാക്കുക.';

  @override
  String get helpRuleDrag =>
      'ക്രിയാചിഹ്നങ്ങൾ അക്കങ്ങൾക്ക് മുമ്പോ ഇടയിലോ ശേഷമോ വലിച്ചിടുക. ഒരു കഷണം നീക്കാൻ അത് പുറത്തേക്ക് വലിക്കുക അല്ലെങ്കിൽ രണ്ടുതവണ ടാപ്പ് ചെയ്യുക.';

  @override
  String get helpRuleEquals =>
      '= ചിഹ്നം ഒരൊറ്റ കഷണമാണ്: സമവാക്യം രണ്ടായി പിരിയുന്നിടത്ത് വയ്ക്കുക.';

  @override
  String get helpRuleNoJoin =>
      'അക്കങ്ങൾ ചേരില്ല: 2 3 എന്നത് 23 അല്ല. രണ്ട് അക്കങ്ങൾക്കിടയിൽ എപ്പോഴും ഒരു ക്രിയാചിഹ്നം വേണം.';

  @override
  String get helpRuleLevels =>
      'നില കഠിനമാകുന്തോറും ക്രിയാചിഹ്നങ്ങൾ കുറയും. പൂർണ്ണസംഖ്യ കിട്ടാത്ത ഹരണം എളുപ്പം നിലയിൽ മാത്രം.';

  @override
  String get helpRuleSolved =>
      'നിങ്ങൾ പരിഹരിക്കുന്ന ഓരോ സംഖ്യയും അക്കൗണ്ടിൽ സൂക്ഷിക്കും, ആ നിലയിൽ പിന്നെ വരില്ല. കുടുങ്ങിയാൽ ഒഴിവാക്കുക അമർത്തുക.';

  @override
  String get helpClose => 'മനസ്സിലായി';

  @override
  String get helpRuleScore =>
      'പരിഹരിച്ച ഓരോ സംഖ്യയ്ക്കും നിലയനുസരിച്ച് പോയിന്റ്: എളുപ്പം 1, ഇടത്തരം 2, ഉയർന്നത് 3, കഠിനം 5. നിങ്ങളുടെ സ്കോർ അക്കൗണ്ടിൽ സൂക്ഷിക്കും.';

  @override
  String get helpRuleShop =>
      'കടയിൽ പോയിന്റ് ചെലവഴിച്ച് കോമാളി വേഷങ്ങളും വിജയ ഇഫക്റ്റുകളും വാങ്ങുക. റാങ്കിംഗ് നിങ്ങൾ നേടിയ എല്ലാ പോയിന്റും കണക്കാക്കും, ചെലവഴിച്ചവ ഉൾപ്പെടെ.';

  @override
  String get navScores => 'സ്കോർ';

  @override
  String get navShop => 'കട';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get save => 'സേവ് ചെയ്യുക';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points പോയിന്റ് നേടി',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ബാക്കി: $points പോയിന്റ്',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'സ്കോർ';

  @override
  String get scoresRanking => 'പൊതു റാങ്കിംഗ്';

  @override
  String get scoresMine => 'എന്റെ സംഖ്യകൾ';

  @override
  String rankingNickname(String name) {
    return 'നിങ്ങളുടെ വിളിപ്പേര്: $name';
  }

  @override
  String get rankingEditNickname => 'മാറ്റുക';

  @override
  String get rankingNote =>
      'ഓരോ കളിക്കാരനും നേടിയ എല്ലാ പോയിന്റും വച്ചാണ് റാങ്കിംഗ്; കടയിൽ ചെലവഴിച്ചാൽ ആരുടെയും സ്ഥാനം താഴില്ല.';

  @override
  String get rankingLoadError => 'റാങ്കിംഗ് ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get rankingEmpty =>
      'ഇതുവരെ ആരും പോയിന്റ് നേടിയിട്ടില്ല. ആദ്യത്തെയാളാകൂ!';

  @override
  String get rankingYou => 'നിങ്ങൾ';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'റാങ്കിംഗിലെ നിങ്ങളുടെ വിളിപ്പേര്';

  @override
  String get nicknameHint => '1 മുതൽ 20 അക്ഷരങ്ങൾ';

  @override
  String get shopTitle => 'കട';

  @override
  String get shopSkins => 'കോമാളി വേഷങ്ങൾ';

  @override
  String get shopEffects => 'വിജയ ഇഫക്റ്റ്';

  @override
  String get shopEffectsHint =>
      'സംഖ്യ പരിഹരിക്കുമ്പോൾ സ്ക്രീനിൽ കാണുന്നത്. കാണാൻ പരീക്ഷിക്കുക ടാപ്പ് ചെയ്യുക.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'വാങ്ങുക · $price',
      zero: 'സൗജന്യം',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ഇനി $points വേണം',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'ഉപയോഗിക്കുക';

  @override
  String get shopEquipped => 'ഉപയോഗത്തിൽ';

  @override
  String get shopTry => 'പരീക്ഷിക്കുക';

  @override
  String get shopBought => 'വാങ്ങി! ഇപ്പോൾ ഉപയോഗത്തിലാണ്.';

  @override
  String get shopNotEnough => 'ആവശ്യത്തിന് പോയിന്റില്ല.';

  @override
  String get shopBuyError => 'വാങ്ങൽ പൂർത്തിയാക്കാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get skinClassic => 'ക്ലാസിക്';

  @override
  String get skinWizard => 'മാന്ത്രികൻ';

  @override
  String get skinRobot => 'റോബോട്ട്';

  @override
  String get skinPirate => 'കടൽക്കൊള്ളക്കാരൻ';

  @override
  String get skinNinja => 'നിൻജ';

  @override
  String get skinAstronaut => 'ബഹിരാകാശ സഞ്ചാരി';

  @override
  String get skinSkeleton => 'അസ്ഥികൂടം';

  @override
  String get effectClowns => 'കോമാളികൾ';

  @override
  String get effectConfetti => 'വർണ്ണക്കടലാസ്';

  @override
  String get effectStars => 'നക്ഷത്രങ്ങൾ';

  @override
  String get effectCoins => 'നാണയ മഴ';

  @override
  String get effectFireworks => 'വെടിക്കെട്ട്';

  @override
  String get musicVolume => 'സംഗീതത്തിന്റെ ശബ്ദം';

  @override
  String get soundVolume => 'ഇഫക്റ്റുകളുടെ ശബ്ദം';

  @override
  String get scoreTitle => 'പോയിന്റ്';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count സംഖ്യകൾ പരിഹരിച്ചു',
      zero: 'ഇതുവരെ ഒരു സംഖ്യയും പരിഹരിച്ചിട്ടില്ല',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points പോയിന്റ്',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'നിങ്ങൾ ഇതുവരെ ഒരു സംഖ്യയും പരിഹരിച്ചിട്ടില്ല. നിങ്ങളുടെ ഉത്തരങ്ങൾ ഇവിടെ കാണാം.';

  @override
  String get historyLoadError => 'ചരിത്രം ലോഡ് ചെയ്യാനായില്ല.';

  @override
  String get settingsTitle => 'ക്രമീകരണങ്ങൾ';

  @override
  String get settingsTheme => 'തീം';

  @override
  String get settingsLanguage => 'ഭാഷ';

  @override
  String get settingsAccount => 'അക്കൗണ്ട്';

  @override
  String get settingsMode => 'രൂപം';

  @override
  String get modeSystem => 'സിസ്റ്റം';

  @override
  String get modeLight => 'ലൈറ്റ്';

  @override
  String get modeDark => 'ഡാർക്ക്';

  @override
  String get settingsAccent => 'പ്രധാന നിറം';

  @override
  String get accentTheme => 'തീമിന്റേത്';

  @override
  String get accentCoral => 'പവിഴം';

  @override
  String get accentSky => 'ആകാശം';

  @override
  String get accentMint => 'പുതിന';

  @override
  String get accentViolet => 'വയലറ്റ്';

  @override
  String get accentRose => 'റോസ്';

  @override
  String get settingsFont => 'അക്ഷര ഫോണ്ട്';

  @override
  String get settingsTextSize => 'അക്ഷര വലിപ്പം';

  @override
  String get sizeSmall => 'ചെറുത്';

  @override
  String get sizeMedium => 'ഇടത്തരം';

  @override
  String get sizeLarge => 'വലുത്';

  @override
  String get sizeExtraLarge => 'വളരെ വലുത്';

  @override
  String get settingsPreview => 'കളിയിലെ എഴുത്ത് ഇങ്ങനെയിരിക്കും.';

  @override
  String get settingsSound => 'ശബ്ദം';

  @override
  String get soundTurnOn => 'ശബ്ദം ഓണാക്കുക';

  @override
  String get soundTurnOff => 'ശബ്ദം ഓഫാക്കുക';

  @override
  String get musicTurnOn => 'സംഗീതം ഓണാക്കുക';

  @override
  String get musicTurnOff => 'സംഗീതം ഓഫാക്കുക';

  @override
  String get music => 'സംഗീതം';

  @override
  String get musicHint =>
      'കളി തന്നെ വായിക്കുന്ന സ്വന്തം സംഗീതം. തുടക്കത്തിൽ ഓഫാണ്.';

  @override
  String get themeToLight => 'ലൈറ്റ് മോഡിലേക്ക് മാറുക';

  @override
  String get themeToDark => 'ഡാർക്ക് മോഡിലേക്ക് മാറുക';

  @override
  String get soundEffects => 'ശബ്ദ ഇഫക്റ്റുകൾ';

  @override
  String get soundEffectsHint =>
      'ശരി, തെറ്റ്, കഷണങ്ങൾ, ഒഴിവാക്കൽ എന്നിവയുടെ ശബ്ദങ്ങൾ. തുടക്കത്തിൽ ഓഫാണ്.';

  @override
  String settingsSignedInAs(String email) {
    return '$email ആയി സൈൻ ഇൻ ചെയ്തു';
  }

  @override
  String get themeFelt => 'ഫെൽറ്റ്';

  @override
  String get themeCosmic => 'പ്രപഞ്ചം';

  @override
  String get themeMinimal => 'ലളിതം';

  @override
  String get levelEasy => 'എളുപ്പം';

  @override
  String get levelIntermediate => 'ഇടത്തരം';

  @override
  String get levelAdvanced => 'ഉയർന്നത്';

  @override
  String get levelHard => 'കഠിനം';

  @override
  String get gameInstructions =>
      '4 അക്കങ്ങൾ കൊണ്ട് ശരിയായ സമവാക്യം ഉണ്ടാക്കാൻ കഷണങ്ങൾ വലിച്ചിടുക.';

  @override
  String get gameRemoveHint =>
      'ഒരു കഷണം നീക്കാൻ അത് വ്യഞ്ജകത്തിന് പുറത്തേക്ക് വലിക്കുക അല്ലെങ്കിൽ രണ്ടുതവണ ടാപ്പ് ചെയ്യുക.';

  @override
  String get gameEqualsHolder => '= വ്യഞ്ജകത്തിലേക്ക് വലിച്ചിടുക';

  @override
  String get gamePreviewEmpty =>
      'നിങ്ങൾ ഉണ്ടാക്കുമ്പോൾ സൂത്രവാക്യം ഇവിടെ കാണാം.';

  @override
  String get gameCheck => 'പരിശോധിക്കുക';

  @override
  String get gameClear => 'മായ്ക്കുക';

  @override
  String get gameSkip => 'ഒഴിവാക്കുക';

  @override
  String get gameNext => 'അടുത്ത സംഖ്യ';

  @override
  String get solvedDialogTitle => 'ശരി!';

  @override
  String verdictCorrect(String value) {
    return 'ശരി! രണ്ടു വശവും $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'ഇനിയും ആയില്ല: ഇടതു വശം $left, വലതു വശം $right.';
  }

  @override
  String get solvedTitle => 'പരിഹരിച്ചു!';

  @override
  String get errMissingEquals => 'വ്യഞ്ജകത്തിൽ = ചിഹ്നം വയ്ക്കുക.';

  @override
  String get errMultipleEquals => 'ഒരു = ചിഹ്നം മാത്രം ഉപയോഗിക്കുക.';

  @override
  String get errEmptyLeft => '= ന്റെ ഇടതുവശത്ത് എന്തോ കുറവുണ്ട്.';

  @override
  String get errEmptyRight => '= ന്റെ വലതുവശത്ത് എന്തോ കുറവുണ്ട്.';

  @override
  String get errDigitsMismatch =>
      'നാല് അക്കങ്ങളും യഥാർത്ഥ ക്രമത്തിൽ തന്നെ ആയിരിക്കണം.';

  @override
  String get errOperatorNotAllowed => 'ഈ നിലയിൽ ഈ ക്രിയാചിഹ്നം ലഭ്യമല്ല.';

  @override
  String get errMissingOperator =>
      'ഇവിടെ ഒരു ക്രിയാചിഹ്നം കുറവാണ്. അക്കങ്ങൾ ചേരില്ല: 2 3 എന്നത് 23 അല്ല.';

  @override
  String get errMissingOperand =>
      'ഈ ക്രിയാചിഹ്നത്തിനടുത്ത് ഒരു സംഖ്യയോ വ്യഞ്ജകമോ കുറവാണ്.';

  @override
  String get errUnclosedGroup => 'ഈ കൂട്ടം തുറന്നു, പക്ഷേ അടച്ചില്ല.';

  @override
  String get errUnexpectedCloser => 'ഈ അടയ്ക്കൽ ഒരു തുറക്കലുമായും ചേരുന്നില്ല.';

  @override
  String get errMisplacedFactorial =>
      '! ഒരു സംഖ്യയ്ക്കോ കൂട്ടത്തിനോ തൊട്ടുപിന്നാലെ വരണം.';

  @override
  String get errDivisionByZero => 'പൂജ്യം കൊണ്ട് ഹരിക്കാനാവില്ല.';

  @override
  String get errNonIntegerDivision => 'ഈ നിലയിൽ ഹരണഫലം പൂർണ്ണസംഖ്യ ആയിരിക്കണം.';

  @override
  String get errNegativeSqrt => 'ന്യൂനസംഖ്യകൾക്ക് വർഗ്ഗമൂലമില്ല.';

  @override
  String get errInvalidFactorial =>
      'ക്രമഗുണിതം ന്യൂനമല്ലാത്ത പൂർണ്ണസംഖ്യകൾക്ക് മാത്രമേയുള്ളൂ.';

  @override
  String errFactorialTooLarge(int max) {
    return 'ക്രമഗുണിതം വളരെ വലുതാണ് (പരമാവധി $max!).';
  }

  @override
  String get errUndefinedResult => 'ഈ കണക്കിൽ നിന്ന് സാധുവായ സംഖ്യ കിട്ടില്ല.';

  @override
  String get errProfessorRejected =>
      'പ്രൊഫസറുടെ പരിശോധകൻ ഇത് സ്വീകരിക്കുന്നില്ല: 32536 വരെയുള്ള പൂർണ്ണസംഖ്യകൾ, 9 വരെയുള്ള സംഖ്യകളുടെ കൃതി, ഒരു തവണ ഒരു !, കൃത്യമായ മൂലങ്ങൾ മാത്രം ഉപയോഗിക്കുക.';

  @override
  String get opPlus => 'സങ്കലനം';

  @override
  String get opMinus => 'വ്യവകലനം അല്ലെങ്കിൽ ന്യൂന ചിഹ്നം';

  @override
  String get opTimes => 'ഗുണനം';

  @override
  String get opDivide => 'ഹരണം';

  @override
  String get opPower => 'കൃതി';

  @override
  String get opSqrt => 'വർഗ്ഗമൂലം';

  @override
  String get opCbrt => 'ഘനമൂലം';

  @override
  String get opFactorial => 'ക്രമഗുണിതം';

  @override
  String get opParenOpen => 'ബ്രാക്കറ്റ് തുറക്കുക';

  @override
  String get opParenClose => 'ബ്രാക്കറ്റ് അടയ്ക്കുക';

  @override
  String get opAbsOpen => 'കേവലമൂല്യം തുറക്കുക';

  @override
  String get opAbsClose => 'കേവലമൂല്യം അടയ്ക്കുക';

  @override
  String get opFloorOpen => 'താഴേക്ക് റൗണ്ട് ചെയ്യൽ തുറക്കുക';

  @override
  String get opFloorClose => 'താഴേക്ക് റൗണ്ട് ചെയ്യൽ അടയ്ക്കുക';

  @override
  String get opCeilOpen => 'മുകളിലേക്ക് റൗണ്ട് ചെയ്യൽ തുറക്കുക';

  @override
  String get opCeilClose => 'മുകളിലേക്ക് റൗണ്ട് ചെയ്യൽ അടയ്ക്കുക';

  @override
  String get opEquals => 'സമം';

  @override
  String get loginGuest => 'സൈൻ ഇൻ ചെയ്യാതെ കളിക്കുക';

  @override
  String get loginGuestHint =>
      'അക്കൗണ്ടില്ലാതെ, നിങ്ങളുടെ പുരോഗതി ഈ ഉപകരണത്തിൽ മാത്രമേ ഉണ്ടാകൂ.';

  @override
  String get accountTitle => 'അക്കൗണ്ട്';

  @override
  String get accountButton => 'അക്കൗണ്ട്';

  @override
  String get guestTitle => 'നിങ്ങൾ അതിഥിയായി കളിക്കുന്നു';

  @override
  String get guestPrompt =>
      'സംഖ്യകൾ ക്ലൗഡിൽ സൂക്ഷിക്കാനും റാങ്കിംഗിൽ ചേരാനും കടയിൽ നിന്ന് വാങ്ങാനും സൈൻ ഇൻ ചെയ്യുക അല്ലെങ്കിൽ അക്കൗണ്ട് ഉണ്ടാക്കുക.';

  @override
  String get guestSignIn => 'സൈൻ ഇൻ അല്ലെങ്കിൽ അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get shopNeedsAccount =>
      'കടയിൽ നിന്ന് വാങ്ങാൻ അക്കൗണ്ടിൽ സൈൻ ഇൻ ചെയ്യുക.';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get loginOr => 'അല്ലെങ്കിൽ';

  @override
  String get signOutError => 'സൈൻ ഔട്ട് ചെയ്യാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get loginNoAccount => 'അക്കൗണ്ട് ഇല്ലേ?';

  @override
  String get loginCreateAccount => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get loginHasAccount => 'ഇതിനകം അക്കൗണ്ടുണ്ടോ?';

  @override
  String get loginSignInInstead => 'സൈൻ ഇൻ';

  @override
  String get fuiSignIn => 'സൈൻ ഇൻ';

  @override
  String get fuiRegister => 'അക്കൗണ്ട് ഉണ്ടാക്കുക';

  @override
  String get fuiEmail => 'ഇമെയിൽ';

  @override
  String get fuiPassword => 'പാസ്‌വേഡ്';

  @override
  String get fuiConfirmPassword => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get fuiForgotPassword => 'പാസ്‌വേഡ് മറന്നോ?';

  @override
  String get fuiForgotPasswordTitle => 'പാസ്‌വേഡ് മറന്നു';

  @override
  String get fuiForgotPasswordHint =>
      'നിങ്ങളുടെ ഇമെയിൽ നൽകുക; പാസ്‌വേഡ് പുനഃസജ്ജമാക്കാനുള്ള ലിങ്ക് ഞങ്ങൾ അയയ്ക്കും.';

  @override
  String get fuiResetPassword => 'പാസ്‌വേഡ് പുനഃസജ്ജമാക്കുക';

  @override
  String get fuiGoBack => 'തിരികെ പോകുക';

  @override
  String get fuiResetEmailSent =>
      'പാസ്‌വേഡ് പുനഃസജ്ജമാക്കാനുള്ള ലിങ്കുള്ള ഇമെയിൽ അയച്ചു. ഇൻബോക്സ് നോക്കുക.';

  @override
  String get fuiSignInWithGoogle => 'Google ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക';

  @override
  String get fuiEmailRequired => 'ഇമെയിൽ ആവശ്യമാണ്';

  @override
  String get fuiEmailInvalid => 'ഇത് സാധുവായ ഇമെയിലല്ല';

  @override
  String get fuiPasswordRequired => 'പാസ്‌വേഡ് ആവശ്യമാണ്';

  @override
  String get fuiConfirmPasswordRequired => 'പാസ്‌വേഡ് സ്ഥിരീകരിക്കുക';

  @override
  String get fuiPasswordsDontMatch => 'പാസ്‌വേഡുകൾ ഒന്നല്ല';

  @override
  String get fuiWrongPassword =>
      'തെറ്റായ പാസ്‌വേഡ്, അല്ലെങ്കിൽ അക്കൗണ്ടിന് പാസ്‌വേഡില്ല';

  @override
  String get fuiUserNotFound => 'ഈ ഇമെയിലിൽ അക്കൗണ്ടില്ല';

  @override
  String get fuiEmailTaken => 'ഈ ഇമെയിലിൽ ഇതിനകം ഒരു അക്കൗണ്ടുണ്ട്';

  @override
  String get fuiWeakPassword => 'പാസ്‌വേഡിന് കുറഞ്ഞത് 6 അക്ഷരങ്ങൾ വേണം';

  @override
  String get fuiUnknownError => 'എന്തോ പിഴവ് സംഭവിച്ചു. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get tutorialTitle => 'ആദ്യ കളി';

  @override
  String tutorialStep(int step, int total) {
    return 'ഘട്ടം $step / $total';
  }

  @override
  String get tutorialDrag =>
      'പാലറ്റിൽ നിന്ന് ഒരു ക്രിയാചിഹ്നം രണ്ട് അക്കങ്ങൾക്കിടയിലെ വിടവിലേക്ക് വലിച്ചിടുക. ഇവിടെ: 1-നും 5-നും ഇടയിൽ +, 2-നും 3-നും ഇടയിൽ ×.';

  @override
  String get tutorialEquals =>
      'സമവാക്യം രണ്ട് വശങ്ങളായി പിരിയുന്നിടത്തേക്ക് = വലിച്ചിടുക: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'പരിശോധിക്കുക ടാപ്പ് ചെയ്യുക. രണ്ടു വശത്തിനും ഒരേ മൂല്യമാണെങ്കിൽ ശരി! ഒരു കഷണം നീക്കാൻ പുറത്തേക്ക് വലിക്കുക അല്ലെങ്കിൽ രണ്ടുതവണ ടാപ്പ് ചെയ്യുക.';

  @override
  String get tutorialSkip => 'ഒഴിവാക്കുക';

  @override
  String get tutorialNext => 'അടുത്തത്';

  @override
  String get tutorialPlay => 'കളിക്കൂ!';

  @override
  String get tutorialBack => 'തിരികെ';

  @override
  String get helpShowTutorial => 'ട്യൂട്ടോറിയൽ കാണുക';
}
