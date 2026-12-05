// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'সমাধান করা সংখ্যাগুলো সংরক্ষণ করতে সাইন ইন করুন।';

  @override
  String get registerSubtitle =>
      'যে সংখ্যাগুলো সমাধান করবেন সেগুলো সংরক্ষণ করতে একটি অ্যাকাউন্ট খুলুন।';

  @override
  String get loginTeam => 'নির্মাতা';

  @override
  String get signOut => 'সাইন আউট';

  @override
  String get loadingSolved => 'আপনার সংখ্যাগুলো লোড হচ্ছে…';

  @override
  String get solvedLoadError =>
      'সমাধান করা সংখ্যাগুলো লোড করা যায়নি। নতুন সমাধান তবুও সংরক্ষিত হবে।';

  @override
  String get navPlay => 'খেলুন';

  @override
  String get navHelp => 'সাহায্য';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get helpTitle => 'কীভাবে খেলবেন';

  @override
  String get helpRuleGoal =>
      'সংখ্যাটির ৪টি অঙ্ক যে ক্রমে আছে সেই ক্রমেই ব্যবহার করে একটি সত্য সমীকরণ তৈরি করুন।';

  @override
  String get helpRuleDrag =>
      'অপারেটরগুলো অঙ্কের আগে, মাঝে বা পরে টেনে আনুন। কোনো টুকরো সরাতে সেটি বাইরে টেনে নিন বা দুবার ট্যাপ করুন।';

  @override
  String get helpRuleEquals =>
      '= চিহ্ন একটিই টুকরো: সমীকরণ যেখানে দুই ভাগ হয় সেখানে রাখুন।';

  @override
  String get helpRuleNoJoin =>
      'অঙ্কগুলো জোড়া লাগে না: 2 3 মানে 23 নয়। দুটি অঙ্কের মাঝে সবসময় একটি অপারেটর থাকতে হবে।';

  @override
  String get helpRuleLevels =>
      'স্তর যত কঠিন, অপারেটর তত কম। শুধু সহজ স্তরে এমন ভাগ চলে যার ফল পূর্ণসংখ্যা নয়।';

  @override
  String get helpRuleSolved =>
      'প্রতিটি সমাধান করা সংখ্যা আপনার অ্যাকাউন্টে সংরক্ষিত হয় এবং সেই স্তরে আর আসে না। আটকে গেলে এড়িয়ে যান চাপুন।';

  @override
  String get helpClose => 'বুঝেছি';

  @override
  String get helpRuleScore =>
      'প্রতিটি সমাধান করা সংখ্যা স্তর অনুযায়ী পয়েন্ট দেয়: সহজ 1, মাঝারি 2, উন্নত 3 এবং কঠিন 5। আপনার স্কোর অ্যাকাউন্টে সংরক্ষিত হয়।';

  @override
  String get helpRuleShop =>
      'দোকানে পয়েন্ট খরচ করে ভাঁড়ের পোশাক ও জয়ের ইফেক্ট কিনুন। র‍্যাঙ্কিং আপনার অর্জিত সব পয়েন্ট গোনে, খরচ করা পয়েন্টও।';

  @override
  String get navScores => 'স্কোর';

  @override
  String get navShop => 'দোকান';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points পয়েন্ট অর্জিত',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ব্যালেন্স: $points পয়েন্ট',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'স্কোর';

  @override
  String get scoresRanking => 'সামগ্রিক র‍্যাঙ্কিং';

  @override
  String get scoresMine => 'আমার সংখ্যা';

  @override
  String rankingNickname(String name) {
    return 'আপনার ডাকনাম: $name';
  }

  @override
  String get rankingEditNickname => 'পরিবর্তন';

  @override
  String get rankingNote =>
      'র‍্যাঙ্কিং প্রত্যেক খেলোয়াড়ের অর্জিত সব পয়েন্ট দিয়ে হয়; দোকানে খরচ করলে কারও স্থান নামে না।';

  @override
  String get rankingLoadError => 'র‍্যাঙ্কিং লোড করা যায়নি।';

  @override
  String get rankingEmpty => 'এখনও কেউ পয়েন্ট পায়নি। আপনিই প্রথম হোন!';

  @override
  String get rankingYou => 'আপনি';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'র‍্যাঙ্কিংয়ে আপনার ডাকনাম';

  @override
  String get nicknameHint => '1 থেকে 20 অক্ষর';

  @override
  String get shopTitle => 'দোকান';

  @override
  String get shopSkins => 'ভাঁড়ের পোশাক';

  @override
  String get shopEffects => 'জয়ের ইফেক্ট';

  @override
  String get shopEffectsHint =>
      'সংখ্যা সমাধান করলে পর্দায় যা দেখা যায়। দেখতে চেষ্টা করুন চাপুন।';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'কিনুন · $price',
      zero: 'বিনামূল্যে',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'আরও $points দরকার',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'ব্যবহার করুন';

  @override
  String get shopEquipped => 'ব্যবহৃত হচ্ছে';

  @override
  String get shopTry => 'চেষ্টা করুন';

  @override
  String get shopBought => 'কেনা হয়েছে! এখন ব্যবহৃত হচ্ছে।';

  @override
  String get shopNotEnough => 'যথেষ্ট পয়েন্ট নেই।';

  @override
  String get shopBuyError => 'কেনা সম্পূর্ণ হয়নি। আবার চেষ্টা করুন।';

  @override
  String get skinClassic => 'ক্লাসিক';

  @override
  String get skinWizard => 'জাদুকর';

  @override
  String get skinRobot => 'রোবট';

  @override
  String get skinPirate => 'জলদস্যু';

  @override
  String get skinNinja => 'নিনজা';

  @override
  String get skinAstronaut => 'নভোচারী';

  @override
  String get skinSkeleton => 'কঙ্কাল';

  @override
  String get effectClowns => 'ভাঁড়';

  @override
  String get effectConfetti => 'রঙিন কাগজ';

  @override
  String get effectStars => 'তারা';

  @override
  String get effectCoins => 'মুদ্রার বৃষ্টি';

  @override
  String get effectFireworks => 'আতশবাজি';

  @override
  String get musicVolume => 'সংগীতের ভলিউম';

  @override
  String get soundVolume => 'ইফেক্টের ভলিউম';

  @override
  String get scoreTitle => 'পয়েন্ট';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সংখ্যা সমাধান হয়েছে',
      zero: 'এখনও কোনো সংখ্যা সমাধান হয়নি',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points পয়েন্ট',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'আপনি এখনও কোনো সংখ্যা সমাধান করেননি। আপনার সমাধানগুলো এখানে দেখা যাবে।';

  @override
  String get historyLoadError => 'ইতিহাস লোড করা যায়নি।';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsTheme => 'থিম';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsAccount => 'অ্যাকাউন্ট';

  @override
  String get settingsMode => 'চেহারা';

  @override
  String get modeSystem => 'সিস্টেম';

  @override
  String get modeLight => 'হালকা';

  @override
  String get modeDark => 'গাঢ়';

  @override
  String get settingsAccent => 'প্রধান রং';

  @override
  String get accentTheme => 'থিমের';

  @override
  String get accentCoral => 'প্রবাল';

  @override
  String get accentSky => 'আকাশি';

  @override
  String get accentMint => 'পুদিনা';

  @override
  String get accentViolet => 'বেগুনি';

  @override
  String get accentRose => 'গোলাপি';

  @override
  String get settingsFont => 'লেখার ফন্ট';

  @override
  String get settingsTextSize => 'লেখার আকার';

  @override
  String get sizeSmall => 'ছোট';

  @override
  String get sizeMedium => 'মাঝারি';

  @override
  String get sizeLarge => 'বড়';

  @override
  String get sizeExtraLarge => 'খুব বড়';

  @override
  String get settingsPreview => 'খেলার লেখা দেখতে এমন হবে।';

  @override
  String get settingsSound => 'শব্দ';

  @override
  String get soundTurnOn => 'শব্দ চালু করুন';

  @override
  String get soundTurnOff => 'শব্দ বন্ধ করুন';

  @override
  String get musicTurnOn => 'সংগীত চালু করুন';

  @override
  String get musicTurnOff => 'সংগীত বন্ধ করুন';

  @override
  String get music => 'সংগীত';

  @override
  String get musicHint =>
      'খেলা নিজেই বাজায় এমন মৌলিক সংগীত। শুরুতে বন্ধ থাকে।';

  @override
  String get themeToLight => 'হালকা মোডে যান';

  @override
  String get themeToDark => 'গাঢ় মোডে যান';

  @override
  String get soundEffects => 'সাউন্ড ইফেক্ট';

  @override
  String get soundEffectsHint =>
      'সঠিক, ভুল, টুকরো ও এড়িয়ে যাওয়ার শব্দ। শুরুতে বন্ধ থাকে।';

  @override
  String settingsSignedInAs(String email) {
    return '$email হিসেবে সাইন ইন করা';
  }

  @override
  String get themeFelt => 'ফেল্ট';

  @override
  String get themeCosmic => 'মহাজাগতিক';

  @override
  String get themeMinimal => 'সাদামাটা';

  @override
  String get levelEasy => 'সহজ';

  @override
  String get levelIntermediate => 'মাঝারি';

  @override
  String get levelAdvanced => 'উন্নত';

  @override
  String get levelHard => 'কঠিন';

  @override
  String get gameInstructions =>
      '৪টি অঙ্ক দিয়ে একটি সত্য সমীকরণ বানাতে টুকরোগুলো টেনে আনুন।';

  @override
  String get gameRemoveHint =>
      'কোনো টুকরো সরাতে সেটি রাশির বাইরে টেনে নিন বা দুবার ট্যাপ করুন।';

  @override
  String get gameEqualsHolder => '= চিহ্নটি রাশিতে টেনে আনুন';

  @override
  String get gamePreviewEmpty => 'বানাতে বানাতে সূত্রটি এখানে দেখা যাবে।';

  @override
  String get gameCheck => 'যাচাই করুন';

  @override
  String get gameClear => 'মুছুন';

  @override
  String get gameSkip => 'এড়িয়ে যান';

  @override
  String get gameNext => 'পরের সংখ্যা';

  @override
  String get solvedDialogTitle => 'সঠিক!';

  @override
  String verdictCorrect(String value) {
    return 'সঠিক! দুই পক্ষই $value।';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'এখনও হয়নি: বাম পক্ষ $left এবং ডান পক্ষ $right।';
  }

  @override
  String get solvedTitle => 'সমাধান হয়েছে!';

  @override
  String get errMissingEquals => 'রাশিতে = চিহ্ন বসান।';

  @override
  String get errMultipleEquals => 'শুধু একটি = চিহ্ন ব্যবহার করুন।';

  @override
  String get errEmptyLeft => '= এর বাঁ দিকে কিছু নেই।';

  @override
  String get errEmptyRight => '= এর ডান দিকে কিছু নেই।';

  @override
  String get errDigitsMismatch => 'চারটি অঙ্ক তাদের আসল ক্রমেই থাকতে হবে।';

  @override
  String get errOperatorNotAllowed => 'এই স্তরে এই অপারেটর পাওয়া যায় না।';

  @override
  String get errMissingOperator =>
      'এখানে একটি অপারেটর নেই। অঙ্কগুলো জোড়া লাগে না: 2 3 মানে 23 নয়।';

  @override
  String get errMissingOperand => 'এই অপারেটরের পাশে একটি সংখ্যা বা রাশি নেই।';

  @override
  String get errUnclosedGroup => 'এই দলটি খোলা হয়েছে কিন্তু বন্ধ হয়নি।';

  @override
  String get errUnexpectedCloser => 'এই বন্ধনী কোনো খোলার সাথে মেলে না।';

  @override
  String get errMisplacedFactorial =>
      '! চিহ্নটি ঠিক কোনো সংখ্যা বা দলের পরে আসতে হবে।';

  @override
  String get errDivisionByZero => 'শূন্য দিয়ে ভাগ করা যায় না।';

  @override
  String get errNonIntegerDivision => 'এই স্তরে ভাগের ফল পূর্ণসংখ্যা হতে হবে।';

  @override
  String get errNegativeSqrt => 'ঋণাত্মক সংখ্যার বর্গমূল নেই।';

  @override
  String get errInvalidFactorial =>
      'ফ্যাক্টোরিয়াল শুধু অঋণাত্মক পূর্ণসংখ্যার হয়।';

  @override
  String errFactorialTooLarge(int max) {
    return 'ফ্যাক্টোরিয়াল খুব বড় (সর্বোচ্চ $max!)।';
  }

  @override
  String get errUndefinedResult => 'এই হিসাবে কোনো বৈধ সংখ্যা আসে না।';

  @override
  String get errProfessorRejected =>
      'অধ্যাপকের যাচাইকারী এটি গ্রহণ করে না: 32536 পর্যন্ত পূর্ণসংখ্যা, 9 পর্যন্ত সংখ্যার ঘাত, একবারে একটি ! এবং নিখুঁত মূল ব্যবহার করুন।';

  @override
  String get opPlus => 'যোগ';

  @override
  String get opMinus => 'বিয়োগ বা ঋণ চিহ্ন';

  @override
  String get opTimes => 'গুণ';

  @override
  String get opDivide => 'ভাগ';

  @override
  String get opPower => 'ঘাত';

  @override
  String get opSqrt => 'বর্গমূল';

  @override
  String get opCbrt => 'ঘনমূল';

  @override
  String get opFactorial => 'ফ্যাক্টোরিয়াল';

  @override
  String get opParenOpen => 'বন্ধনী খুলুন';

  @override
  String get opParenClose => 'বন্ধনী বন্ধ করুন';

  @override
  String get opAbsOpen => 'পরম মান খুলুন';

  @override
  String get opAbsClose => 'পরম মান বন্ধ করুন';

  @override
  String get opFloorOpen => 'নিচের দিকে পূর্ণকরণ খুলুন';

  @override
  String get opFloorClose => 'নিচের দিকে পূর্ণকরণ বন্ধ করুন';

  @override
  String get opCeilOpen => 'উপরের দিকে পূর্ণকরণ খুলুন';

  @override
  String get opCeilClose => 'উপরের দিকে পূর্ণকরণ বন্ধ করুন';

  @override
  String get opEquals => 'সমান';

  @override
  String get loginGuest => 'সাইন ইন না করে খেলুন';

  @override
  String get loginGuestHint =>
      'অ্যাকাউন্ট ছাড়া আপনার অগ্রগতি শুধু এই ডিভাইসে থাকবে।';

  @override
  String get accountTitle => 'অ্যাকাউন্ট';

  @override
  String get accountButton => 'অ্যাকাউন্ট';

  @override
  String get guestTitle => 'আপনি অতিথি হিসেবে খেলছেন';

  @override
  String get guestPrompt =>
      'আপনার সংখ্যাগুলো ক্লাউডে রাখতে, র‍্যাঙ্কিংয়ে আসতে ও দোকান থেকে কিনতে সাইন ইন করুন বা অ্যাকাউন্ট খুলুন।';

  @override
  String get guestSignIn => 'সাইন ইন বা অ্যাকাউন্ট খুলুন';

  @override
  String get shopNeedsAccount => 'দোকান থেকে কিনতে অ্যাকাউন্টে সাইন ইন করুন।';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get loginOr => 'অথবা';

  @override
  String get signOutError => 'সাইন আউট করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get loginNoAccount => 'অ্যাকাউন্ট নেই?';

  @override
  String get loginCreateAccount => 'অ্যাকাউন্ট খুলুন';

  @override
  String get loginHasAccount => 'আগে থেকেই অ্যাকাউন্ট আছে?';

  @override
  String get loginSignInInstead => 'সাইন ইন';

  @override
  String get fuiSignIn => 'সাইন ইন';

  @override
  String get fuiRegister => 'অ্যাকাউন্ট খুলুন';

  @override
  String get fuiEmail => 'ইমেল';

  @override
  String get fuiPassword => 'পাসওয়ার্ড';

  @override
  String get fuiConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get fuiForgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get fuiForgotPasswordTitle => 'পাসওয়ার্ড ভুলে গেছেন';

  @override
  String get fuiForgotPasswordHint =>
      'আপনার ইমেল দিন, পাসওয়ার্ড রিসেট করার লিংক পাঠানো হবে।';

  @override
  String get fuiResetPassword => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get fuiGoBack => 'ফিরে যান';

  @override
  String get fuiResetEmailSent =>
      'পাসওয়ার্ড রিসেটের লিংকসহ একটি ইমেল পাঠানো হয়েছে। আপনার ইনবক্স দেখুন।';

  @override
  String get fuiSignInWithGoogle => 'Google দিয়ে সাইন ইন করুন';

  @override
  String get fuiEmailRequired => 'ইমেল দিতে হবে';

  @override
  String get fuiEmailInvalid => 'এটি বৈধ ইমেল নয়';

  @override
  String get fuiPasswordRequired => 'পাসওয়ার্ড দিতে হবে';

  @override
  String get fuiConfirmPasswordRequired => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get fuiPasswordsDontMatch => 'পাসওয়ার্ড মেলেনি';

  @override
  String get fuiWrongPassword =>
      'ভুল পাসওয়ার্ড, বা অ্যাকাউন্টে পাসওয়ার্ড নেই';

  @override
  String get fuiUserNotFound => 'এই ইমেলে কোনো অ্যাকাউন্ট নেই';

  @override
  String get fuiEmailTaken => 'এই ইমেলে আগেই একটি অ্যাকাউন্ট আছে';

  @override
  String get fuiWeakPassword => 'পাসওয়ার্ডে অন্তত 6টি অক্ষর থাকতে হবে';

  @override
  String get fuiUnknownError => 'কিছু একটা ভুল হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get tutorialTitle => 'প্রথম খেলা';

  @override
  String tutorialStep(int step, int total) {
    return 'ধাপ $step / $total';
  }

  @override
  String get tutorialDrag =>
      'প্যালেট থেকে একটি অপারেটর দুটি অঙ্কের মাঝের ফাঁকে টেনে আনুন। এখানে: 1 আর 5-এর মাঝে +, আর 2 আর 3-এর মাঝে ×।';

  @override
  String get tutorialEquals =>
      '= চিহ্নটি সেখানে টেনে আনুন যেখানে সমীকরণ দুই পক্ষে ভাগ হয়: 1 + 5 = 2 × 3।';

  @override
  String get tutorialCheck =>
      'যাচাই করুন চাপুন। দুই পক্ষের মান সমান হলে আপনি ঠিক! কোনো টুকরো সরাতে সেটি বাইরে টেনে নিন বা দুবার ট্যাপ করুন।';

  @override
  String get tutorialSkip => 'এড়িয়ে যান';

  @override
  String get tutorialNext => 'পরের ধাপ';

  @override
  String get tutorialPlay => 'খেলুন!';

  @override
  String get tutorialBack => 'ফিরে যান';

  @override
  String get helpShowTutorial => 'টিউটোরিয়াল দেখুন';
}
