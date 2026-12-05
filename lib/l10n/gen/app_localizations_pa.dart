// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'حل کیتے نمبر سانبھن لئی سائن ان کرو۔';

  @override
  String get registerSubtitle =>
      'جیہڑے نمبر تسیں حل کرو اوہناں نوں سانبھن لئی اکاؤنٹ بناؤ۔';

  @override
  String get loginTeam => 'بنان والے';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get loadingSolved => 'تہاڈے نمبر لوڈ ہو رہے نیں…';

  @override
  String get solvedLoadError =>
      'حل کیتے نمبر لوڈ نہیں ہو سکے۔ نویں حل فیر وی سانبھے جان گے۔';

  @override
  String get navPlay => 'کھیڈو';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'ترتیباں';

  @override
  String get helpTitle => 'کیویں کھیڈنا اے';

  @override
  String get helpRuleGoal =>
      'نمبر دے 4 ہندسیاں نوں اوسے ترتیب وچ ورت کے اک ٹھیک مساوات بناؤ۔';

  @override
  String get helpRuleDrag =>
      'آپریٹراں نوں ہندسیاں توں پہلاں، وچکار یا بعد وچ کھچو۔ کوئی ٹکڑا ہٹان لئی اوہنوں باہر کھچو یا دو وار ٹھپو۔';

  @override
  String get helpRuleEquals =>
      '= دا نشان اکو ٹکڑا اے: اوہنوں اوتھے رکھو جتھے مساوات دو حصیاں وچ ونڈی جاندی اے۔';

  @override
  String get helpRuleNoJoin =>
      'ہندسے آپس وچ نہیں جڑدے: 2 3 دا مطلب 23 نہیں۔ دو ہندسیاں وچکار ہمیشہ اک آپریٹر ہونا چاہیدا اے۔';

  @override
  String get helpRuleLevels =>
      'پدھر جنا اوکھا، آپریٹر اونے گھٹ۔ صرف سوکھے پدھر تے اوہ ونڈ چلدی اے جیہدا جواب پورا عدد نہ ہووے۔';

  @override
  String get helpRuleSolved =>
      'تہاڈا حل کیتا ہر نمبر تہاڈے اکاؤنٹ وچ سانبھیا جاندا اے تے اوس پدھر تے فیر نہیں آؤندا۔ پھس جاؤ تے چھڈو دباؤ۔';

  @override
  String get helpClose => 'سمجھ گیا';

  @override
  String get helpRuleScore =>
      'ہر حل کیتا نمبر پدھر دے حساب نال پوائنٹ دیندا اے: سوکھا 1، وچکارلا 2، اگیرا 3 تے اوکھا 5۔ تہاڈا اسکور اکاؤنٹ وچ سانبھیا جاندا اے۔';

  @override
  String get helpRuleShop =>
      'دکان وچ پوائنٹ خرچ کر کے مسخرے دے کپڑے تے جت دے اثر خریدو۔ درجہ بندی تہاڈے کمائے سارے پوائنٹ گندی اے، خرچ کیتے وی۔';

  @override
  String get navScores => 'اسکور';

  @override
  String get navShop => 'دکان';

  @override
  String get cancel => 'منسوخ کرو';

  @override
  String get save => 'سانبھو';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points پوائنٹ کمائے',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'بقایا: $points پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'اسکور';

  @override
  String get scoresRanking => 'کل درجہ بندی';

  @override
  String get scoresMine => 'میرے نمبر';

  @override
  String rankingNickname(String name) {
    return 'تہاڈا اچا ناں: $name';
  }

  @override
  String get rankingEditNickname => 'بدلو';

  @override
  String get rankingNote =>
      'درجہ بندی ہر کھڈاری دے کمائے سارے پوائنٹاں نال ہوندی اے؛ دکان وچ خرچ کرن نال کسے دی تھاں نہیں ڈگدی۔';

  @override
  String get rankingLoadError => 'درجہ بندی لوڈ نہیں ہو سکی۔';

  @override
  String get rankingEmpty => 'حالے کسے نے پوائنٹ نہیں کمائے۔ پہلے تسیں بنو!';

  @override
  String get rankingYou => 'تسیں';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'درجہ بندی وچ تہاڈا اچا ناں';

  @override
  String get nicknameHint => '1 توں 20 اکھر';

  @override
  String get shopTitle => 'دکان';

  @override
  String get shopSkins => 'مسخرے دے کپڑے';

  @override
  String get shopEffects => 'جت دا اثر';

  @override
  String get shopEffectsHint =>
      'جدوں تسیں نمبر حل کردے او تے اسکرین تے ایہ دسدا اے۔ ویکھن لئی ازماؤ دباؤ۔';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'خریدو · $price',
      zero: 'مفت',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ہور $points چاہیدے',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'ورتو';

  @override
  String get shopEquipped => 'ورتیا جا رہیا اے';

  @override
  String get shopTry => 'ازماؤ';

  @override
  String get shopBought => 'خرید لیا! ہن ورتیا جا رہیا اے۔';

  @override
  String get shopNotEnough => 'پوائنٹ پورے نہیں۔';

  @override
  String get shopBuyError => 'خریداری پوری نہیں ہو سکی۔ فیر کوشش کرو۔';

  @override
  String get skinClassic => 'کلاسک';

  @override
  String get skinWizard => 'جادوگر';

  @override
  String get skinRobot => 'روبوٹ';

  @override
  String get skinPirate => 'سمندری ڈاکو';

  @override
  String get skinNinja => 'ننجا';

  @override
  String get skinAstronaut => 'خلا باز';

  @override
  String get skinSkeleton => 'پنجر';

  @override
  String get effectClowns => 'مسخرے';

  @override
  String get effectConfetti => 'رنگلے کاغذ';

  @override
  String get effectStars => 'تارے';

  @override
  String get effectCoins => 'سکیاں دا مینہ';

  @override
  String get effectFireworks => 'آتش بازی';

  @override
  String get musicVolume => 'موسیقی دی آواز';

  @override
  String get soundVolume => 'اثراں دی آواز';

  @override
  String get scoreTitle => 'پوائنٹ';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمبر حل ہوئے',
      zero: 'حالے کوئی نمبر حل نہیں ہویا',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'تسیں حالے کوئی نمبر حل نہیں کیتا۔ تہاڈے حل ایتھے دسن گے۔';

  @override
  String get historyLoadError => 'تاریخ لوڈ نہیں ہو سکی۔';

  @override
  String get settingsTitle => 'ترتیباں';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get settingsLanguage => 'بولی';

  @override
  String get settingsAccount => 'اکاؤنٹ';

  @override
  String get settingsMode => 'شکل';

  @override
  String get modeSystem => 'سسٹم';

  @override
  String get modeLight => 'چانن';

  @override
  String get modeDark => 'ہنیرا';

  @override
  String get settingsAccent => 'خاص رنگ';

  @override
  String get accentTheme => 'تھیم دا';

  @override
  String get accentCoral => 'مونگا';

  @override
  String get accentSky => 'اسمانی';

  @override
  String get accentMint => 'پودینہ';

  @override
  String get accentViolet => 'بنفشی';

  @override
  String get accentRose => 'گلابی';

  @override
  String get settingsFont => 'لکھت دا فونٹ';

  @override
  String get settingsTextSize => 'لکھت دا سائز';

  @override
  String get sizeSmall => 'نکا';

  @override
  String get sizeMedium => 'وچکارلا';

  @override
  String get sizeLarge => 'وڈا';

  @override
  String get sizeExtraLarge => 'بہت وڈا';

  @override
  String get settingsPreview => 'کھیڈ دی لکھت انج دسے گی۔';

  @override
  String get settingsSound => 'آواز';

  @override
  String get soundTurnOn => 'آواز چلاؤ';

  @override
  String get soundTurnOff => 'آواز بند کرو';

  @override
  String get musicTurnOn => 'موسیقی چلاؤ';

  @override
  String get musicTurnOff => 'موسیقی بند کرو';

  @override
  String get music => 'موسیقی';

  @override
  String get musicHint =>
      'اصل موسیقی جیہڑی کھیڈ آپ وجاندی اے۔ شروع وچ بند ہوندی اے۔';

  @override
  String get themeToLight => 'چانن موڈ تے جاؤ';

  @override
  String get themeToDark => 'ہنیرے موڈ تے جاؤ';

  @override
  String get soundEffects => 'آواز دے اثر';

  @override
  String get soundEffectsHint =>
      'ٹھیک، غلط، ٹکڑیاں تے چھڈن دیاں آوازاں۔ شروع وچ بند ہوندیاں نیں۔';

  @override
  String settingsSignedInAs(String email) {
    return '$email وجوں سائن ان';
  }

  @override
  String get themeFelt => 'فیلٹ';

  @override
  String get themeCosmic => 'کائناتی';

  @override
  String get themeMinimal => 'سادہ';

  @override
  String get levelEasy => 'سوکھا';

  @override
  String get levelIntermediate => 'وچکارلا';

  @override
  String get levelAdvanced => 'اگیرا';

  @override
  String get levelHard => 'اوکھا';

  @override
  String get gameInstructions =>
      '4 ہندسیاں نال ٹھیک مساوات بنان لئی ٹکڑے کھچو۔';

  @override
  String get gameRemoveHint =>
      'کوئی ٹکڑا ہٹان لئی اوہنوں عبارت توں باہر کھچو یا دو وار ٹھپو۔';

  @override
  String get gameEqualsHolder => '= نوں عبارت وچ کھچو';

  @override
  String get gamePreviewEmpty =>
      'جیویں جیویں تسیں بناؤ گے، فارمولا ایتھے دسے گا۔';

  @override
  String get gameCheck => 'جانچو';

  @override
  String get gameClear => 'صاف کرو';

  @override
  String get gameSkip => 'چھڈو';

  @override
  String get gameNext => 'اگلا نمبر';

  @override
  String get solvedDialogTitle => 'ٹھیک!';

  @override
  String verdictCorrect(String value) {
    return 'ٹھیک! دوویں پاسے $value اے۔';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'حالے نہیں: کھبا پاسا $left تے سجا پاسا $right اے۔';
  }

  @override
  String get solvedTitle => 'حل ہو گیا!';

  @override
  String get errMissingEquals => 'عبارت وچ = دا نشان لاؤ۔';

  @override
  String get errMultipleEquals => 'صرف اک = دا نشان ورتو۔';

  @override
  String get errEmptyLeft => '= دے کھبے پاسے کجھ گھٹ اے۔';

  @override
  String get errEmptyRight => '= دے سجے پاسے کجھ گھٹ اے۔';

  @override
  String get errDigitsMismatch =>
      'چارے ہندسے اپنی اصل ترتیب وچ رہنے چاہیدے نیں۔';

  @override
  String get errOperatorNotAllowed => 'ایہ آپریٹر ایس پدھر تے نہیں ملدا۔';

  @override
  String get errMissingOperator =>
      'ایتھے اک آپریٹر گھٹ اے۔ ہندسے آپس وچ نہیں جڑدے: 2 3 دا مطلب 23 نہیں۔';

  @override
  String get errMissingOperand =>
      'ایس آپریٹر دے نال کوئی نمبر یا عبارت گھٹ اے۔';

  @override
  String get errUnclosedGroup => 'ایہ ٹولی کھولی گئی پر بند نہیں کیتی گئی۔';

  @override
  String get errUnexpectedCloser => 'ایہ بندش کسے کھلن نال نہیں رلدی۔';

  @override
  String get errMisplacedFactorial =>
      '! دا نشان کسے نمبر یا ٹولی دے فوراً بعد آؤنا چاہیدا اے۔';

  @override
  String get errDivisionByZero => 'صفر نال ونڈ نہیں ہو سکدی۔';

  @override
  String get errNonIntegerDivision =>
      'ایس پدھر تے ونڈ دا جواب پورا عدد ہونا چاہیدا اے۔';

  @override
  String get errNegativeSqrt => 'منفی عدداں دا جذر المربع نہیں ہوندا۔';

  @override
  String get errInvalidFactorial =>
      'فیکٹوریل صرف غیر منفی پورے عدداں دا ہوندا اے۔';

  @override
  String errFactorialTooLarge(int max) {
    return 'فیکٹوریل بہت وڈا اے (ودھ توں ودھ $max!)۔';
  }

  @override
  String get errUndefinedResult => 'ایس حساب نال کوئی ٹھیک نمبر نہیں نکلدا۔';

  @override
  String get errProfessorRejected =>
      'پروفیسر دا جانچن والا ایہ حساب نہیں من دا: 32536 تک دے پورے عدد، 9 تک دے عدداں والی قوت، اک ویلے اک ! تے پورے جذر ورتو۔';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'تفریق یا منفی دا نشان';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'ونڈ';

  @override
  String get opPower => 'قوت';

  @override
  String get opSqrt => 'جذر المربع';

  @override
  String get opCbrt => 'جذر المکعب';

  @override
  String get opFactorial => 'فیکٹوریل';

  @override
  String get opParenOpen => 'قوس کھولو';

  @override
  String get opParenClose => 'قوس بند کرو';

  @override
  String get opAbsOpen => 'مطلق قدر کھولو';

  @override
  String get opAbsClose => 'مطلق قدر بند کرو';

  @override
  String get opFloorOpen => 'تھلے ول گول کرنا کھولو';

  @override
  String get opFloorClose => 'تھلے ول گول کرنا بند کرو';

  @override
  String get opCeilOpen => 'اتے ول گول کرنا کھولو';

  @override
  String get opCeilClose => 'اتے ول گول کرنا بند کرو';

  @override
  String get opEquals => 'برابر';

  @override
  String get loginGuest => 'سائن ان کیتے بغیر کھیڈو';

  @override
  String get loginGuestHint =>
      'اکاؤنٹ توں بغیر تہاڈی ترقی صرف ایسے ڈیوائس تے رہے گی۔';

  @override
  String get accountTitle => 'اکاؤنٹ';

  @override
  String get accountButton => 'اکاؤنٹ';

  @override
  String get guestTitle => 'تسیں پروہنے وجوں کھیڈ رہے او';

  @override
  String get guestPrompt =>
      'اپنے نمبر کلاؤڈ وچ سانبھن، درجہ بندی وچ رلن تے دکان توں خریدن لئی سائن ان کرو یا اکاؤنٹ بناؤ۔';

  @override
  String get guestSignIn => 'سائن ان کرو یا اکاؤنٹ بناؤ';

  @override
  String get shopNeedsAccount => 'دکان توں خریدن لئی اکاؤنٹ وچ سائن ان کرو۔';

  @override
  String get close => 'بند کرو';

  @override
  String get loginOr => 'یا';

  @override
  String get signOutError => 'سائن آؤٹ نہیں ہو سکیا۔ فیر کوشش کرو۔';

  @override
  String get loginNoAccount => 'اکاؤنٹ نہیں اے؟';

  @override
  String get loginCreateAccount => 'اکاؤنٹ بناؤ';

  @override
  String get loginHasAccount => 'پہلاں توں اکاؤنٹ اے؟';

  @override
  String get loginSignInInstead => 'سائن ان';

  @override
  String get fuiSignIn => 'سائن ان';

  @override
  String get fuiRegister => 'اکاؤنٹ بناؤ';

  @override
  String get fuiEmail => 'ای میل';

  @override
  String get fuiPassword => 'پاس ورڈ';

  @override
  String get fuiConfirmPassword => 'پاس ورڈ دی تصدیق کرو';

  @override
  String get fuiForgotPassword => 'پاس ورڈ بھل گئے؟';

  @override
  String get fuiForgotPasswordTitle => 'پاس ورڈ بھل گئے';

  @override
  String get fuiForgotPasswordHint =>
      'اپنا ای میل لکھو، اسیں پاس ورڈ ری سیٹ کرن دا لنک گھلاں گے۔';

  @override
  String get fuiResetPassword => 'پاس ورڈ ری سیٹ کرو';

  @override
  String get fuiGoBack => 'پچھے جاؤ';

  @override
  String get fuiResetEmailSent =>
      'اسیں پاس ورڈ ری سیٹ کرن دے لنک نال ای میل گھل دتی اے۔ اپنا ان باکس ویکھو۔';

  @override
  String get fuiSignInWithGoogle => 'Google نال سائن ان کرو';

  @override
  String get fuiEmailRequired => 'ای میل ضروری اے';

  @override
  String get fuiEmailInvalid => 'ایہ ٹھیک ای میل نہیں';

  @override
  String get fuiPasswordRequired => 'پاس ورڈ ضروری اے';

  @override
  String get fuiConfirmPasswordRequired => 'پاس ورڈ دی تصدیق کرو';

  @override
  String get fuiPasswordsDontMatch => 'پاس ورڈ نہیں رلدے';

  @override
  String get fuiWrongPassword => 'غلط پاس ورڈ، یا اکاؤنٹ دا کوئی پاس ورڈ نہیں';

  @override
  String get fuiUserNotFound => 'ایس ای میل دا کوئی اکاؤنٹ نہیں';

  @override
  String get fuiEmailTaken => 'ایس ای میل دا اکاؤنٹ پہلاں توں موجود اے';

  @override
  String get fuiWeakPassword => 'پاس ورڈ وچ گھٹ توں گھٹ 6 اکھر ہونے چاہیدے نیں';

  @override
  String get fuiUnknownError => 'کجھ غلط ہو گیا۔ فیر کوشش کرو۔';

  @override
  String get tutorialTitle => 'پہلی کھیڈ';

  @override
  String tutorialStep(int step, int total) {
    return 'قدم $step وچوں $total';
  }

  @override
  String get tutorialDrag =>
      'پیلیٹ توں کوئی آپریٹر دو ہندسیاں وچکار خالی تھاں وچ کھچو۔ ایتھے: 1 تے 5 وچکار +، تے 2 تے 3 وچکار ×۔';

  @override
  String get tutorialEquals =>
      '= نوں اوتھے کھچو جتھے مساوات دو پاسیاں وچ ونڈی جاندی اے: 1 + 5 = 2 × 3۔';

  @override
  String get tutorialCheck =>
      'جانچو تے ٹھپو۔ جے دوویں پاسیاں دا مُل اکو جیہا ہووے تے تسیں ٹھیک او! کوئی ٹکڑا ہٹان لئی اوہنوں باہر کھچو یا دو وار ٹھپو۔';

  @override
  String get tutorialSkip => 'چھڈو';

  @override
  String get tutorialNext => 'اگلا';

  @override
  String get tutorialPlay => 'کھیڈو!';

  @override
  String get tutorialBack => 'پچھے';

  @override
  String get helpShowTutorial => 'سکھلائی ویکھو';
}
