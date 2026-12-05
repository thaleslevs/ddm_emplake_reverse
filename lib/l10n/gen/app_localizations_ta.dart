// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'நீங்கள் தீர்த்த எண்களைச் சேமிக்க உள்நுழையுங்கள்.';

  @override
  String get registerSubtitle =>
      'நீங்கள் தீர்க்கும் எண்களைச் சேமிக்க ஒரு கணக்கை உருவாக்குங்கள்.';

  @override
  String get loginTeam => 'உருவாக்கியவர்கள்';

  @override
  String get signOut => 'வெளியேறு';

  @override
  String get loadingSolved => 'உங்கள் எண்கள் ஏற்றப்படுகின்றன…';

  @override
  String get solvedLoadError =>
      'தீர்த்த எண்களை ஏற்ற முடியவில்லை. புதிய தீர்வுகள் தொடர்ந்து சேமிக்கப்படும்.';

  @override
  String get navPlay => 'விளையாடு';

  @override
  String get navHelp => 'உதவி';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get helpTitle => 'எப்படி விளையாடுவது';

  @override
  String get helpRuleGoal =>
      'எண்ணின் 4 இலக்கங்களையும் அவை வரும் வரிசையிலேயே பயன்படுத்தி ஒரு சரியான சமன்பாட்டை அமையுங்கள்.';

  @override
  String get helpRuleDrag =>
      'செயலிகளை இலக்கங்களுக்கு முன், நடுவில் அல்லது பின் இழுத்து வையுங்கள். ஒரு துண்டை நீக்க, அதை வெளியே இழுக்கவும் அல்லது இருமுறை தட்டவும்.';

  @override
  String get helpRuleEquals =>
      '= குறி ஒரே ஒரு துண்டு: சமன்பாடு இரண்டாகப் பிரியும் இடத்தில் வையுங்கள்.';

  @override
  String get helpRuleNoJoin =>
      'இலக்கங்கள் ஒட்டாது: 2 3 என்பது 23 அல்ல. இரண்டு இலக்கங்களுக்கு நடுவில் எப்போதும் ஒரு செயலி இருக்க வேண்டும்.';

  @override
  String get helpRuleLevels =>
      'நிலை கடினமாக ஆக, செயலிகள் குறையும். முழு எண் வராத வகுத்தலை எளிது நிலை மட்டுமே ஏற்கும்.';

  @override
  String get helpRuleSolved =>
      'நீங்கள் தீர்க்கும் ஒவ்வொரு எண்ணும் உங்கள் கணக்கில் சேமிக்கப்பட்டு அந்த நிலையில் மீண்டும் வராது. சிக்கிக்கொண்டால் தவிர் அழுத்துங்கள்.';

  @override
  String get helpClose => 'புரிந்தது';

  @override
  String get helpRuleScore =>
      'தீர்த்த ஒவ்வொரு எண்ணுக்கும் நிலைக்கேற்ப புள்ளிகள்: எளிது 1, நடுத்தரம் 2, மேம்பட்டது 3, கடினம் 5. உங்கள் மதிப்பெண் கணக்கில் சேமிக்கப்படும்.';

  @override
  String get helpRuleShop =>
      'கடையில் புள்ளிகளைச் செலவழித்து கோமாளி உடைகளும் வெற்றி விளைவுகளும் வாங்குங்கள். தரவரிசை நீங்கள் பெற்ற எல்லாப் புள்ளிகளையும் எண்ணும், செலவழித்தவை உட்பட.';

  @override
  String get navScores => 'மதிப்பெண்';

  @override
  String get navShop => 'கடை';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get save => 'சேமி';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points புள்ளிகள் பெறப்பட்டன',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'இருப்பு: $points புள்ளிகள்',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'மதிப்பெண்';

  @override
  String get scoresRanking => 'பொதுத் தரவரிசை';

  @override
  String get scoresMine => 'என் எண்கள்';

  @override
  String rankingNickname(String name) {
    return 'உங்கள் புனைப்பெயர்: $name';
  }

  @override
  String get rankingEditNickname => 'மாற்று';

  @override
  String get rankingNote =>
      'ஒவ்வொரு வீரரும் பெற்ற எல்லாப் புள்ளிகளையும் வைத்தே தரவரிசை; கடையில் செலவழிப்பதால் யாருடைய இடமும் குறையாது.';

  @override
  String get rankingLoadError => 'தரவரிசையை ஏற்ற முடியவில்லை.';

  @override
  String get rankingEmpty =>
      'இன்னும் யாரும் புள்ளி பெறவில்லை. நீங்களே முதலாவதாக இருங்கள்!';

  @override
  String get rankingYou => 'நீங்கள்';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'தரவரிசையில் உங்கள் புனைப்பெயர்';

  @override
  String get nicknameHint => '1 முதல் 20 எழுத்துகள்';

  @override
  String get shopTitle => 'கடை';

  @override
  String get shopSkins => 'கோமாளி உடைகள்';

  @override
  String get shopEffects => 'வெற்றி விளைவு';

  @override
  String get shopEffectsHint =>
      'எண்ணைத் தீர்க்கும்போது திரையில் தோன்றுவது. பார்க்க முயற்சி என்பதைத் தட்டுங்கள்.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'வாங்கு · $price',
      zero: 'இலவசம்',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'இன்னும் $points தேவை',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'பயன்படுத்து';

  @override
  String get shopEquipped => 'பயன்பாட்டில்';

  @override
  String get shopTry => 'முயற்சி';

  @override
  String get shopBought => 'வாங்கப்பட்டது! இப்போது பயன்பாட்டில் உள்ளது.';

  @override
  String get shopNotEnough => 'போதுமான புள்ளிகள் இல்லை.';

  @override
  String get shopBuyError =>
      'வாங்குதலை முடிக்க முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get skinClassic => 'பாரம்பரியம்';

  @override
  String get skinWizard => 'மந்திரவாதி';

  @override
  String get skinRobot => 'ரோபோ';

  @override
  String get skinPirate => 'கடற்கொள்ளையர்';

  @override
  String get skinNinja => 'நிஞ்சா';

  @override
  String get skinAstronaut => 'விண்வெளி வீரர்';

  @override
  String get skinSkeleton => 'எலும்புக்கூடு';

  @override
  String get effectClowns => 'கோமாளிகள்';

  @override
  String get effectConfetti => 'வண்ணக் காகிதம்';

  @override
  String get effectStars => 'நட்சத்திரங்கள்';

  @override
  String get effectCoins => 'நாணய மழை';

  @override
  String get effectFireworks => 'வாணவேடிக்கை';

  @override
  String get musicVolume => 'இசை ஒலியளவு';

  @override
  String get soundVolume => 'விளைவு ஒலியளவு';

  @override
  String get scoreTitle => 'புள்ளிகள்';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count எண்கள் தீர்க்கப்பட்டன',
      zero: 'இன்னும் எந்த எண்ணும் தீர்க்கப்படவில்லை',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points புள்ளிகள்',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'நீங்கள் இன்னும் எந்த எண்ணையும் தீர்க்கவில்லை. உங்கள் தீர்வுகள் இங்கே தோன்றும்.';

  @override
  String get historyLoadError => 'வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsTheme => 'தீம்';

  @override
  String get settingsLanguage => 'மொழி';

  @override
  String get settingsAccount => 'கணக்கு';

  @override
  String get settingsMode => 'தோற்றம்';

  @override
  String get modeSystem => 'சிஸ்டம்';

  @override
  String get modeLight => 'வெளிர்';

  @override
  String get modeDark => 'இருள்';

  @override
  String get settingsAccent => 'முதன்மை நிறம்';

  @override
  String get accentTheme => 'தீமின் நிறம்';

  @override
  String get accentCoral => 'பவளம்';

  @override
  String get accentSky => 'வானம்';

  @override
  String get accentMint => 'புதினா';

  @override
  String get accentViolet => 'ஊதா';

  @override
  String get accentRose => 'ரோஜா';

  @override
  String get settingsFont => 'எழுத்துரு';

  @override
  String get settingsTextSize => 'எழுத்தின் அளவு';

  @override
  String get sizeSmall => 'சிறியது';

  @override
  String get sizeMedium => 'நடுத்தரம்';

  @override
  String get sizeLarge => 'பெரியது';

  @override
  String get sizeExtraLarge => 'மிகப் பெரியது';

  @override
  String get settingsPreview => 'விளையாட்டின் எழுத்து இப்படித் தோன்றும்.';

  @override
  String get settingsSound => 'ஒலி';

  @override
  String get soundTurnOn => 'ஒலியை இயக்கு';

  @override
  String get soundTurnOff => 'ஒலியை அணை';

  @override
  String get musicTurnOn => 'இசையை இயக்கு';

  @override
  String get musicTurnOff => 'இசையை அணை';

  @override
  String get music => 'இசை';

  @override
  String get musicHint =>
      'விளையாட்டே வாசிக்கும் சொந்த இசை. தொடக்கத்தில் அணைந்திருக்கும்.';

  @override
  String get themeToLight => 'வெளிர் பயன்முறைக்கு மாறு';

  @override
  String get themeToDark => 'இருள் பயன்முறைக்கு மாறு';

  @override
  String get soundEffects => 'ஒலி விளைவுகள்';

  @override
  String get soundEffectsHint =>
      'சரி, தவறு, துண்டுகள், தவிர்த்தல் ஒலிகள். தொடக்கத்தில் அணைந்திருக்கும்.';

  @override
  String settingsSignedInAs(String email) {
    return '$email ஆக உள்நுழைந்துள்ளீர்கள்';
  }

  @override
  String get themeFelt => 'ஃபெல்ட்';

  @override
  String get themeCosmic => 'அண்டம்';

  @override
  String get themeMinimal => 'எளிமை';

  @override
  String get levelEasy => 'எளிது';

  @override
  String get levelIntermediate => 'நடுத்தரம்';

  @override
  String get levelAdvanced => 'மேம்பட்டது';

  @override
  String get levelHard => 'கடினம்';

  @override
  String get gameInstructions =>
      '4 இலக்கங்களால் சரியான சமன்பாட்டை அமைக்க துண்டுகளை இழுங்கள்.';

  @override
  String get gameRemoveHint =>
      'ஒரு துண்டை நீக்க, அதைக் கோவைக்கு வெளியே இழுக்கவும் அல்லது இருமுறை தட்டவும்.';

  @override
  String get gameEqualsHolder => '= குறியைக் கோவைக்குள் இழுங்கள்';

  @override
  String get gamePreviewEmpty =>
      'நீங்கள் அமைக்கும்போது சூத்திரம் இங்கே தோன்றும்.';

  @override
  String get gameCheck => 'சரிபார்';

  @override
  String get gameClear => 'அழி';

  @override
  String get gameSkip => 'தவிர்';

  @override
  String get gameNext => 'அடுத்த எண்';

  @override
  String get solvedDialogTitle => 'சரி!';

  @override
  String verdictCorrect(String value) {
    return 'சரி! இரு பக்கமும் $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'இன்னும் இல்லை: இடப்பக்கம் $left, வலப்பக்கம் $right.';
  }

  @override
  String get solvedTitle => 'தீர்ந்தது!';

  @override
  String get errMissingEquals => 'கோவையில் = குறியை வையுங்கள்.';

  @override
  String get errMultipleEquals => 'ஒரே ஒரு = குறியைப் பயன்படுத்துங்கள்.';

  @override
  String get errEmptyLeft => '= இன் இடப்பக்கம் ஏதோ குறைகிறது.';

  @override
  String get errEmptyRight => '= இன் வலப்பக்கம் ஏதோ குறைகிறது.';

  @override
  String get errDigitsMismatch =>
      'நான்கு இலக்கங்களும் அவற்றின் அசல் வரிசையிலேயே இருக்க வேண்டும்.';

  @override
  String get errOperatorNotAllowed => 'இந்த நிலையில் இந்தச் செயலி கிடைக்காது.';

  @override
  String get errMissingOperator =>
      'இங்கே ஒரு செயலி குறைகிறது. இலக்கங்கள் ஒட்டாது: 2 3 என்பது 23 அல்ல.';

  @override
  String get errMissingOperand =>
      'இந்தச் செயலியின் அருகே ஒரு எண் அல்லது கோவை குறைகிறது.';

  @override
  String get errUnclosedGroup =>
      'இந்தக் குழு திறக்கப்பட்டது, ஆனால் மூடப்படவில்லை.';

  @override
  String get errUnexpectedCloser =>
      'இந்த மூடல் எந்தத் திறப்புடனும் பொருந்தவில்லை.';

  @override
  String get errMisplacedFactorial =>
      '! குறி ஒரு எண் அல்லது குழுவுக்கு உடனே பின் வர வேண்டும்.';

  @override
  String get errDivisionByZero => 'பூஜ்ஜியத்தால் வகுக்க முடியாது.';

  @override
  String get errNonIntegerDivision =>
      'இந்த நிலையில் வகுத்தலின் விடை முழு எண்ணாக இருக்க வேண்டும்.';

  @override
  String get errNegativeSqrt => 'எதிர்ம எண்களுக்கு வர்க்கமூலம் இல்லை.';

  @override
  String get errInvalidFactorial =>
      'காரணீயம் எதிர்மம் அல்லாத முழு எண்களுக்கு மட்டுமே உண்டு.';

  @override
  String errFactorialTooLarge(int max) {
    return 'காரணீயம் மிகப் பெரியது (அதிகபட்சம் $max!).';
  }

  @override
  String get errUndefinedResult => 'இந்தக் கணக்கு சரியான எண்ணைத் தராது.';

  @override
  String get errProfessorRejected =>
      'பேராசிரியரின் சரிபார்ப்பி இதை ஏற்காது: 32536 வரையிலான முழு எண்கள், 9 வரையிலான எண்களுடன் அடுக்கு, ஒரு முறைக்கு ஒரு !, சரியான மூலங்கள் மட்டும் பயன்படுத்துங்கள்.';

  @override
  String get opPlus => 'கூட்டல்';

  @override
  String get opMinus => 'கழித்தல் அல்லது எதிர்மக் குறி';

  @override
  String get opTimes => 'பெருக்கல்';

  @override
  String get opDivide => 'வகுத்தல்';

  @override
  String get opPower => 'அடுக்கு';

  @override
  String get opSqrt => 'வர்க்கமூலம்';

  @override
  String get opCbrt => 'கனமூலம்';

  @override
  String get opFactorial => 'காரணீயம்';

  @override
  String get opParenOpen => 'அடைப்பைத் திற';

  @override
  String get opParenClose => 'அடைப்பை மூடு';

  @override
  String get opAbsOpen => 'தனி மதிப்பைத் திற';

  @override
  String get opAbsClose => 'தனி மதிப்பை மூடு';

  @override
  String get opFloorOpen => 'கீழ்நோக்கி முழுமையாக்கலைத் திற';

  @override
  String get opFloorClose => 'கீழ்நோக்கி முழுமையாக்கலை மூடு';

  @override
  String get opCeilOpen => 'மேல்நோக்கி முழுமையாக்கலைத் திற';

  @override
  String get opCeilClose => 'மேல்நோக்கி முழுமையாக்கலை மூடு';

  @override
  String get opEquals => 'சமம்';

  @override
  String get loginGuest => 'உள்நுழையாமல் விளையாடு';

  @override
  String get loginGuestHint =>
      'கணக்கு இல்லாமல், உங்கள் முன்னேற்றம் இந்தச் சாதனத்தில் மட்டுமே இருக்கும்.';

  @override
  String get accountTitle => 'கணக்கு';

  @override
  String get accountButton => 'கணக்கு';

  @override
  String get guestTitle => 'நீங்கள் விருந்தினராக விளையாடுகிறீர்கள்';

  @override
  String get guestPrompt =>
      'உங்கள் எண்களை மேகக்கணியில் சேமிக்க, தரவரிசையில் சேர, கடையில் வாங்க உள்நுழையுங்கள் அல்லது கணக்கை உருவாக்குங்கள்.';

  @override
  String get guestSignIn => 'உள்நுழை அல்லது கணக்கை உருவாக்கு';

  @override
  String get shopNeedsAccount => 'கடையில் வாங்க ஒரு கணக்கில் உள்நுழையுங்கள்.';

  @override
  String get close => 'மூடு';

  @override
  String get loginOr => 'அல்லது';

  @override
  String get signOutError => 'வெளியேற முடியவில்லை. மீண்டும் முயலுங்கள்.';

  @override
  String get loginNoAccount => 'கணக்கு இல்லையா?';

  @override
  String get loginCreateAccount => 'கணக்கை உருவாக்கு';

  @override
  String get loginHasAccount => 'ஏற்கெனவே கணக்கு உள்ளதா?';

  @override
  String get loginSignInInstead => 'உள்நுழை';

  @override
  String get fuiSignIn => 'உள்நுழை';

  @override
  String get fuiRegister => 'கணக்கை உருவாக்கு';

  @override
  String get fuiEmail => 'மின்னஞ்சல்';

  @override
  String get fuiPassword => 'கடவுச்சொல்';

  @override
  String get fuiConfirmPassword => 'கடவுச்சொல்லை உறுதிசெய்';

  @override
  String get fuiForgotPassword => 'கடவுச்சொல் மறந்துவிட்டதா?';

  @override
  String get fuiForgotPasswordTitle => 'கடவுச்சொல் மறந்துவிட்டது';

  @override
  String get fuiForgotPasswordHint =>
      'உங்கள் மின்னஞ்சலை உள்ளிடுங்கள்; கடவுச்சொல்லை மீட்டமைக்க ஒரு இணைப்பை அனுப்புவோம்.';

  @override
  String get fuiResetPassword => 'கடவுச்சொல்லை மீட்டமை';

  @override
  String get fuiGoBack => 'திரும்பு';

  @override
  String get fuiResetEmailSent =>
      'கடவுச்சொல்லை மீட்டமைக்கும் இணைப்புடன் மின்னஞ்சல் அனுப்பியுள்ளோம். உங்கள் இன்பாக்ஸைப் பாருங்கள்.';

  @override
  String get fuiSignInWithGoogle => 'Google மூலம் உள்நுழை';

  @override
  String get fuiEmailRequired => 'மின்னஞ்சல் தேவை';

  @override
  String get fuiEmailInvalid => 'இது சரியான மின்னஞ்சல் அல்ல';

  @override
  String get fuiPasswordRequired => 'கடவுச்சொல் தேவை';

  @override
  String get fuiConfirmPasswordRequired => 'கடவுச்சொல்லை உறுதிசெய்யுங்கள்';

  @override
  String get fuiPasswordsDontMatch => 'கடவுச்சொற்கள் பொருந்தவில்லை';

  @override
  String get fuiWrongPassword =>
      'தவறான கடவுச்சொல், அல்லது கணக்கில் கடவுச்சொல் இல்லை';

  @override
  String get fuiUserNotFound => 'இந்த மின்னஞ்சலில் கணக்கு இல்லை';

  @override
  String get fuiEmailTaken => 'இந்த மின்னஞ்சலில் ஏற்கெனவே ஒரு கணக்கு உள்ளது';

  @override
  String get fuiWeakPassword =>
      'கடவுச்சொல்லில் குறைந்தது 6 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get fuiUnknownError => 'ஏதோ தவறு நடந்தது. மீண்டும் முயலுங்கள்.';

  @override
  String get tutorialTitle => 'முதல் ஆட்டம்';

  @override
  String tutorialStep(int step, int total) {
    return 'படி $step / $total';
  }

  @override
  String get tutorialDrag =>
      'தட்டிலிருந்து ஒரு செயலியை இரண்டு இலக்கங்களுக்கு இடையிலான இடத்திற்கு இழுங்கள். இங்கே: 1, 5 இடையே +, 2, 3 இடையே ×.';

  @override
  String get tutorialEquals =>
      'சமன்பாடு இரு பக்கங்களாகப் பிரியும் இடத்திற்கு = ஐ இழுங்கள்: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'சரிபார் என்பதைத் தட்டுங்கள். இரு பக்கமும் ஒரே மதிப்பு என்றால் சரி! ஒரு துண்டை நீக்க, அதை வெளியே இழுக்கவும் அல்லது இருமுறை தட்டவும்.';

  @override
  String get tutorialSkip => 'தவிர்';

  @override
  String get tutorialNext => 'அடுத்து';

  @override
  String get tutorialPlay => 'விளையாடு!';

  @override
  String get tutorialBack => 'பின்செல்';

  @override
  String get helpShowTutorial => 'பயிற்சியைக் காட்டு';
}
