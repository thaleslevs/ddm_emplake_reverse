// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'حل کیے ہوئے نمبر محفوظ رکھنے کے لیے سائن ان کریں۔';

  @override
  String get registerSubtitle =>
      'جو نمبر آپ حل کریں انہیں محفوظ رکھنے کے لیے اکاؤنٹ بنائیں۔';

  @override
  String get loginTeam => 'تخلیق کار';

  @override
  String get signOut => 'سائن آؤٹ';

  @override
  String get loadingSolved => 'آپ کے نمبر لوڈ ہو رہے ہیں…';

  @override
  String get solvedLoadError =>
      'حل کیے ہوئے نمبر لوڈ نہیں ہو سکے۔ نئے حل پھر بھی محفوظ ہوں گے۔';

  @override
  String get navPlay => 'کھیلیں';

  @override
  String get navHelp => 'مدد';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get helpTitle => 'کیسے کھیلیں';

  @override
  String get helpRuleGoal =>
      'نمبر کے 4 ہندسوں کو اسی ترتیب میں استعمال کرتے ہوئے ایک درست مساوات بنائیں۔';

  @override
  String get helpRuleDrag =>
      'آپریٹرز کو ہندسوں سے پہلے، درمیان یا بعد میں گھسیٹیں۔ کوئی ٹکڑا ہٹانے کے لیے اسے باہر گھسیٹیں یا دو بار تھپتھپائیں۔';

  @override
  String get helpRuleEquals =>
      '= کا نشان ایک ہی ٹکڑا ہے: اسے وہاں رکھیں جہاں مساوات دو حصوں میں بٹتی ہے۔';

  @override
  String get helpRuleNoJoin =>
      'ہندسے آپس میں نہیں جڑتے: 2 3 کا مطلب 23 نہیں۔ دو ہندسوں کے درمیان ہمیشہ ایک آپریٹر ہونا چاہیے۔';

  @override
  String get helpRuleLevels =>
      'سطح جتنی مشکل، آپریٹر اتنے کم۔ صرف آسان سطح پر ایسی تقسیم چلتی ہے جس کا جواب پورا عدد نہ ہو۔';

  @override
  String get helpRuleSolved =>
      'آپ کا حل کیا ہر نمبر آپ کے اکاؤنٹ میں محفوظ ہوتا ہے اور اس سطح پر دوبارہ نہیں آتا۔ اٹک جائیں تو چھوڑیں دبائیں۔';

  @override
  String get helpClose => 'سمجھ گیا';

  @override
  String get helpRuleScore =>
      'ہر حل شدہ نمبر سطح کے مطابق پوائنٹس دیتا ہے: آسان 1، درمیانہ 2، اعلیٰ 3 اور مشکل 5۔ آپ کا اسکور اکاؤنٹ میں محفوظ ہوتا ہے۔';

  @override
  String get helpRuleShop =>
      'دکان میں پوائنٹس خرچ کر کے مسخرے کے لباس اور جیت کے اثرات خریدیں۔ درجہ بندی آپ کے کمائے ہوئے تمام پوائنٹس گنتی ہے، خرچ شدہ بھی۔';

  @override
  String get navScores => 'اسکور';

  @override
  String get navShop => 'دکان';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points پوائنٹس حاصل کیے',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'بیلنس: $points پوائنٹس',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'اسکور';

  @override
  String get scoresRanking => 'مجموعی درجہ بندی';

  @override
  String get scoresMine => 'میرے نمبر';

  @override
  String rankingNickname(String name) {
    return 'آپ کا عرفی نام: $name';
  }

  @override
  String get rankingEditNickname => 'تبدیل کریں';

  @override
  String get rankingNote =>
      'درجہ بندی ہر کھلاڑی کے کمائے ہوئے تمام پوائنٹس سے ہوتی ہے؛ دکان میں خرچ کرنے سے کسی کا مقام کم نہیں ہوتا۔';

  @override
  String get rankingLoadError => 'درجہ بندی لوڈ نہیں ہو سکی۔';

  @override
  String get rankingEmpty => 'ابھی تک کسی نے پوائنٹس نہیں کمائے۔ پہلے آپ بنیں!';

  @override
  String get rankingYou => 'آپ';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'درجہ بندی میں آپ کا عرفی نام';

  @override
  String get nicknameHint => '1 سے 20 حروف';

  @override
  String get shopTitle => 'دکان';

  @override
  String get shopSkins => 'مسخرے کے لباس';

  @override
  String get shopEffects => 'جیت کا اثر';

  @override
  String get shopEffectsHint =>
      'جب آپ نمبر حل کرتے ہیں تو اسکرین پر یہ نظر آتا ہے۔ دیکھنے کے لیے آزمائیں دبائیں۔';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'خریدیں · $price',
      zero: 'مفت',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'مزید $points درکار',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'استعمال کریں';

  @override
  String get shopEquipped => 'زیرِ استعمال';

  @override
  String get shopTry => 'آزمائیں';

  @override
  String get shopBought => 'خرید لیا! اب زیرِ استعمال ہے۔';

  @override
  String get shopNotEnough => 'پوائنٹس کافی نہیں۔';

  @override
  String get shopBuyError => 'خریداری مکمل نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get skinClassic => 'کلاسک';

  @override
  String get skinWizard => 'جادوگر';

  @override
  String get skinRobot => 'روبوٹ';

  @override
  String get skinPirate => 'بحری قزاق';

  @override
  String get skinNinja => 'ننجا';

  @override
  String get skinAstronaut => 'خلا باز';

  @override
  String get skinSkeleton => 'ڈھانچا';

  @override
  String get effectClowns => 'مسخرے';

  @override
  String get effectConfetti => 'رنگین کاغذ';

  @override
  String get effectStars => 'ستارے';

  @override
  String get effectCoins => 'سکوں کی بارش';

  @override
  String get effectFireworks => 'آتش بازی';

  @override
  String get musicVolume => 'موسیقی کی آواز';

  @override
  String get soundVolume => 'اثرات کی آواز';

  @override
  String get scoreTitle => 'پوائنٹس';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نمبر حل ہوئے',
      zero: 'ابھی کوئی نمبر حل نہیں ہوا',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points پوائنٹس',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'آپ نے ابھی تک کوئی نمبر حل نہیں کیا۔ آپ کے حل یہاں نظر آئیں گے۔';

  @override
  String get historyLoadError => 'تاریخچہ لوڈ نہیں ہو سکا۔';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsAccount => 'اکاؤنٹ';

  @override
  String get settingsMode => 'ظاہری شکل';

  @override
  String get modeSystem => 'سسٹم';

  @override
  String get modeLight => 'روشن';

  @override
  String get modeDark => 'تاریک';

  @override
  String get settingsAccent => 'نمایاں رنگ';

  @override
  String get accentTheme => 'تھیم کا';

  @override
  String get accentCoral => 'مرجانی';

  @override
  String get accentSky => 'آسمانی';

  @override
  String get accentMint => 'پودینہ';

  @override
  String get accentViolet => 'بنفشی';

  @override
  String get accentRose => 'گلابی';

  @override
  String get settingsFont => 'تحریر کا فونٹ';

  @override
  String get settingsTextSize => 'تحریر کا سائز';

  @override
  String get sizeSmall => 'چھوٹا';

  @override
  String get sizeMedium => 'درمیانہ';

  @override
  String get sizeLarge => 'بڑا';

  @override
  String get sizeExtraLarge => 'بہت بڑا';

  @override
  String get settingsPreview => 'کھیل کی تحریر ایسی نظر آئے گی۔';

  @override
  String get settingsSound => 'آواز';

  @override
  String get soundTurnOn => 'آواز چلائیں';

  @override
  String get soundTurnOff => 'آواز بند کریں';

  @override
  String get musicTurnOn => 'موسیقی چلائیں';

  @override
  String get musicTurnOff => 'موسیقی بند کریں';

  @override
  String get music => 'موسیقی';

  @override
  String get musicHint =>
      'اصل موسیقی جو کھیل خود بجاتا ہے۔ شروع میں بند ہوتی ہے۔';

  @override
  String get themeToLight => 'روشن موڈ پر جائیں';

  @override
  String get themeToDark => 'تاریک موڈ پر جائیں';

  @override
  String get soundEffects => 'صوتی اثرات';

  @override
  String get soundEffectsHint =>
      'درست، غلط، ٹکڑوں اور چھوڑنے کی آوازیں۔ شروع میں بند ہوتی ہیں۔';

  @override
  String settingsSignedInAs(String email) {
    return '$email کے طور پر سائن ان';
  }

  @override
  String get themeFelt => 'فیلٹ';

  @override
  String get themeCosmic => 'کائناتی';

  @override
  String get themeMinimal => 'سادہ';

  @override
  String get levelEasy => 'آسان';

  @override
  String get levelIntermediate => 'درمیانہ';

  @override
  String get levelAdvanced => 'اعلیٰ';

  @override
  String get levelHard => 'مشکل';

  @override
  String get gameInstructions =>
      '4 ہندسوں سے درست مساوات بنانے کے لیے ٹکڑے گھسیٹیں۔';

  @override
  String get gameRemoveHint =>
      'کوئی ٹکڑا ہٹانے کے لیے اسے عبارت سے باہر گھسیٹیں یا دو بار تھپتھپائیں۔';

  @override
  String get gameEqualsHolder => '= کو عبارت میں گھسیٹیں';

  @override
  String get gamePreviewEmpty =>
      'جیسے جیسے آپ بنائیں گے، فارمولا یہاں نظر آئے گا۔';

  @override
  String get gameCheck => 'جانچیں';

  @override
  String get gameClear => 'صاف کریں';

  @override
  String get gameSkip => 'چھوڑیں';

  @override
  String get gameNext => 'اگلا نمبر';

  @override
  String get solvedDialogTitle => 'درست!';

  @override
  String verdictCorrect(String value) {
    return 'درست! دونوں طرف $value ہے۔';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'ابھی نہیں: بایاں طرف $left اور دایاں طرف $right ہے۔';
  }

  @override
  String get solvedTitle => 'حل ہو گیا!';

  @override
  String get errMissingEquals => 'عبارت میں = کا نشان لگائیں۔';

  @override
  String get errMultipleEquals => 'صرف ایک = کا نشان استعمال کریں۔';

  @override
  String get errEmptyLeft => '= کے بائیں طرف کچھ کمی ہے۔';

  @override
  String get errEmptyRight => '= کے دائیں طرف کچھ کمی ہے۔';

  @override
  String get errDigitsMismatch => 'چاروں ہندسے اپنی اصل ترتیب میں رہنے چاہئیں۔';

  @override
  String get errOperatorNotAllowed => 'یہ آپریٹر اس سطح پر دستیاب نہیں۔';

  @override
  String get errMissingOperator =>
      'یہاں ایک آپریٹر کم ہے۔ ہندسے آپس میں نہیں جڑتے: 2 3 کا مطلب 23 نہیں۔';

  @override
  String get errMissingOperand => 'اس آپریٹر کے ساتھ کوئی نمبر یا عبارت کم ہے۔';

  @override
  String get errUnclosedGroup => 'یہ گروپ کھولا گیا مگر بند نہیں کیا گیا۔';

  @override
  String get errUnexpectedCloser => 'یہ بندش کسی کھلنے سے میل نہیں کھاتی۔';

  @override
  String get errMisplacedFactorial =>
      '! کا نشان کسی نمبر یا گروپ کے فوراً بعد آنا چاہیے۔';

  @override
  String get errDivisionByZero => 'صفر سے تقسیم نہیں ہو سکتی۔';

  @override
  String get errNonIntegerDivision =>
      'اس سطح پر تقسیم کا جواب پورا عدد ہونا چاہیے۔';

  @override
  String get errNegativeSqrt => 'منفی اعداد کا جذر المربع نہیں ہوتا۔';

  @override
  String get errInvalidFactorial =>
      'فیکٹوریل صرف غیر منفی پورے اعداد کا ہوتا ہے۔';

  @override
  String errFactorialTooLarge(int max) {
    return 'فیکٹوریل بہت بڑا ہے (زیادہ سے زیادہ $max!)۔';
  }

  @override
  String get errUndefinedResult => 'اس حساب سے کوئی درست نمبر نہیں نکلتا۔';

  @override
  String get errProfessorRejected =>
      'پروفیسر کا جانچنے والا یہ حساب قبول نہیں کرتا: 32536 تک کے پورے اعداد، 9 تک کے اعداد والی قوت، ایک وقت میں ایک ! اور مکمل جذر استعمال کریں۔';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'تفریق یا منفی کا نشان';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'تقسیم';

  @override
  String get opPower => 'قوت';

  @override
  String get opSqrt => 'جذر المربع';

  @override
  String get opCbrt => 'جذر المکعب';

  @override
  String get opFactorial => 'فیکٹوریل';

  @override
  String get opParenOpen => 'قوس کھولیں';

  @override
  String get opParenClose => 'قوس بند کریں';

  @override
  String get opAbsOpen => 'مطلق قدر کھولیں';

  @override
  String get opAbsClose => 'مطلق قدر بند کریں';

  @override
  String get opFloorOpen => 'نیچے کی طرف گول کرنا کھولیں';

  @override
  String get opFloorClose => 'نیچے کی طرف گول کرنا بند کریں';

  @override
  String get opCeilOpen => 'اوپر کی طرف گول کرنا کھولیں';

  @override
  String get opCeilClose => 'اوپر کی طرف گول کرنا بند کریں';

  @override
  String get opEquals => 'برابر';

  @override
  String get loginGuest => 'سائن ان کیے بغیر کھیلیں';

  @override
  String get loginGuestHint =>
      'اکاؤنٹ کے بغیر آپ کی پیش رفت صرف اسی ڈیوائس پر رہے گی۔';

  @override
  String get accountTitle => 'اکاؤنٹ';

  @override
  String get accountButton => 'اکاؤنٹ';

  @override
  String get guestTitle => 'آپ مہمان کے طور پر کھیل رہے ہیں';

  @override
  String get guestPrompt =>
      'اپنے نمبر کلاؤڈ میں محفوظ کرنے، درجہ بندی میں شامل ہونے اور دکان سے خریدنے کے لیے سائن ان کریں یا اکاؤنٹ بنائیں۔';

  @override
  String get guestSignIn => 'سائن ان کریں یا اکاؤنٹ بنائیں';

  @override
  String get shopNeedsAccount =>
      'دکان سے خریدنے کے لیے اکاؤنٹ میں سائن ان کریں۔';

  @override
  String get close => 'بند کریں';

  @override
  String get loginOr => 'یا';

  @override
  String get signOutError => 'سائن آؤٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get loginNoAccount => 'اکاؤنٹ نہیں ہے؟';

  @override
  String get loginCreateAccount => 'اکاؤنٹ بنائیں';

  @override
  String get loginHasAccount => 'پہلے سے اکاؤنٹ ہے؟';

  @override
  String get loginSignInInstead => 'سائن ان';

  @override
  String get fuiSignIn => 'سائن ان';

  @override
  String get fuiRegister => 'اکاؤنٹ بنائیں';

  @override
  String get fuiEmail => 'ای میل';

  @override
  String get fuiPassword => 'پاس ورڈ';

  @override
  String get fuiConfirmPassword => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get fuiForgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get fuiForgotPasswordTitle => 'پاس ورڈ بھول گئے';

  @override
  String get fuiForgotPasswordHint =>
      'اپنا ای میل درج کریں، ہم پاس ورڈ ری سیٹ کرنے کا لنک بھیجیں گے۔';

  @override
  String get fuiResetPassword => 'پاس ورڈ ری سیٹ کریں';

  @override
  String get fuiGoBack => 'واپس جائیں';

  @override
  String get fuiResetEmailSent =>
      'ہم نے پاس ورڈ ری سیٹ کرنے کے لنک کے ساتھ ای میل بھیج دی ہے۔ اپنا ان باکس دیکھیں۔';

  @override
  String get fuiSignInWithGoogle => 'Google کے ساتھ سائن ان کریں';

  @override
  String get fuiEmailRequired => 'ای میل ضروری ہے';

  @override
  String get fuiEmailInvalid => 'یہ درست ای میل نہیں';

  @override
  String get fuiPasswordRequired => 'پاس ورڈ ضروری ہے';

  @override
  String get fuiConfirmPasswordRequired => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get fuiPasswordsDontMatch => 'پاس ورڈ میل نہیں کھاتے';

  @override
  String get fuiWrongPassword => 'غلط پاس ورڈ، یا اکاؤنٹ کا کوئی پاس ورڈ نہیں';

  @override
  String get fuiUserNotFound => 'اس ای میل کا کوئی اکاؤنٹ نہیں';

  @override
  String get fuiEmailTaken => 'اس ای میل کا اکاؤنٹ پہلے سے موجود ہے';

  @override
  String get fuiWeakPassword => 'پاس ورڈ میں کم از کم 6 حروف ہونے چاہئیں';

  @override
  String get fuiUnknownError => 'کچھ غلط ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get tutorialTitle => 'پہلا کھیل';

  @override
  String tutorialStep(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get tutorialDrag =>
      'پیلیٹ سے کوئی آپریٹر دو ہندسوں کے درمیان خالی جگہ میں گھسیٹیں۔ یہاں: 1 اور 5 کے درمیان +، اور 2 اور 3 کے درمیان ×۔';

  @override
  String get tutorialEquals =>
      '= کو وہاں گھسیٹیں جہاں مساوات دو طرفوں میں بٹتی ہے: 1 + 5 = 2 × 3۔';

  @override
  String get tutorialCheck =>
      'جانچیں پر ٹیپ کریں۔ اگر دونوں طرف کی قدر ایک جیسی ہو تو آپ درست ہیں! کوئی ٹکڑا ہٹانے کے لیے اسے باہر گھسیٹیں یا دو بار تھپتھپائیں۔';

  @override
  String get tutorialSkip => 'چھوڑیں';

  @override
  String get tutorialNext => 'اگلا';

  @override
  String get tutorialPlay => 'کھیلیں!';

  @override
  String get tutorialBack => 'واپس';

  @override
  String get helpShowTutorial => 'ٹیوٹوریل دیکھیں';
}
