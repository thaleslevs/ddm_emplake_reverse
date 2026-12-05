// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'سجّل الدخول لحفظ الأرقام التي حللتها.';

  @override
  String get registerSubtitle => 'أنشئ حسابًا لحفظ الأرقام التي تحلها.';

  @override
  String get loginTeam => 'من إعداد';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get loadingSolved => 'جارٍ تحميل أرقامك…';

  @override
  String get solvedLoadError =>
      'تعذّر تحميل الأرقام التي حللتها. سيستمر حفظ الحلول الجديدة.';

  @override
  String get navPlay => 'العب';

  @override
  String get navHelp => 'مساعدة';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get helpTitle => 'طريقة اللعب';

  @override
  String get helpRuleGoal =>
      'كوّن مساواة صحيحة باستخدام أرقام العدد الأربعة بالترتيب الذي تظهر به.';

  @override
  String get helpRuleDrag =>
      'اسحب العوامل قبل الأرقام أو بينها أو بعدها. لإزالة قطعة، اسحبها إلى الخارج أو انقر عليها مرتين.';

  @override
  String get helpRuleEquals =>
      'علامة = قطعة واحدة: ضعها حيث تنقسم المساواة إلى طرفين.';

  @override
  String get helpRuleNoJoin =>
      'الأرقام لا تلتصق: 2 3 ليست 23. يجب أن يكون بين كل رقمين عامل دائمًا.';

  @override
  String get helpRuleLevels =>
      'كلما صعب المستوى قلّت العوامل. المستوى السهل وحده يقبل القسمة التي لا تعطي عددًا صحيحًا.';

  @override
  String get helpRuleSolved =>
      'كل عدد تحله يُحفظ في حسابك ولا يظهر مرة أخرى في ذلك المستوى. إذا علقت، استخدم «تخطَّ».';

  @override
  String get helpClose => 'فهمت';

  @override
  String get helpRuleScore =>
      'لكل عدد محلول نقاط حسب المستوى: سهل 1، متوسط 2، متقدم 3، صعب 5. تُحفظ نقاطك في حسابك.';

  @override
  String get helpRuleShop =>
      'أنفق النقاط في المتجر على أزياء المهرجين ومؤثرات الفوز. الترتيب يحسب كل النقاط التي كسبتها، حتى التي أنفقتها.';

  @override
  String get navScores => 'النقاط';

  @override
  String get navShop => 'المتجر';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points نقطة مكتسبة',
      few: '$points نقاط مكتسبة',
      two: 'نقطتان مكتسبتان',
      one: 'نقطة واحدة مكتسبة',
      zero: 'لا نقاط مكتسبة بعد',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'الرصيد: $points نقطة',
      few: 'الرصيد: $points نقاط',
      two: 'الرصيد: نقطتان',
      one: 'الرصيد: نقطة واحدة',
      zero: 'الرصيد: 0 نقطة',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'النقاط';

  @override
  String get scoresRanking => 'الترتيب العام';

  @override
  String get scoresMine => 'أرقامي';

  @override
  String rankingNickname(String name) {
    return 'اسمك المستعار: $name';
  }

  @override
  String get rankingEditNickname => 'تغيير';

  @override
  String get rankingNote =>
      'يعتمد الترتيب على كل النقاط التي كسبها كل لاعب؛ الشراء من المتجر لا يُنزل أحدًا من مكانه.';

  @override
  String get rankingLoadError => 'تعذّر تحميل الترتيب.';

  @override
  String get rankingEmpty => 'لم يسجّل أحد نقاطًا بعد. كن الأول!';

  @override
  String get rankingYou => 'أنت';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'اسمك المستعار في الترتيب';

  @override
  String get nicknameHint => 'من 1 إلى 20 حرفًا';

  @override
  String get shopTitle => 'المتجر';

  @override
  String get shopSkins => 'أزياء المهرجين';

  @override
  String get shopEffects => 'مؤثر الفوز';

  @override
  String get shopEffectsHint =>
      'ما يظهر على الشاشة عندما تحل عددًا. انقر «جرّب» لتراه.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'شراء · $price',
      zero: 'مجاني',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'ينقصك $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'استخدم';

  @override
  String get shopEquipped => 'قيد الاستخدام';

  @override
  String get shopTry => 'جرّب';

  @override
  String get shopBought => 'تم الشراء! وهو قيد الاستخدام الآن.';

  @override
  String get shopNotEnough => 'النقاط غير كافية.';

  @override
  String get shopBuyError => 'تعذّر إتمام الشراء. حاول مرة أخرى.';

  @override
  String get skinClassic => 'كلاسيكي';

  @override
  String get skinWizard => 'ساحر';

  @override
  String get skinRobot => 'روبوت';

  @override
  String get skinPirate => 'قرصان';

  @override
  String get skinNinja => 'نينجا';

  @override
  String get skinAstronaut => 'رائد فضاء';

  @override
  String get skinSkeleton => 'هيكل عظمي';

  @override
  String get effectClowns => 'مهرجون';

  @override
  String get effectConfetti => 'قصاصات ملونة';

  @override
  String get effectStars => 'نجوم';

  @override
  String get effectCoins => 'مطر من العملات';

  @override
  String get effectFireworks => 'ألعاب نارية';

  @override
  String get musicVolume => 'مستوى صوت الموسيقى';

  @override
  String get soundVolume => 'مستوى صوت المؤثرات';

  @override
  String get scoreTitle => 'النقاط';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حللت $count عددًا',
      few: 'حللت $count أعداد',
      two: 'حللت عددين',
      one: 'حللت عددًا واحدًا',
      zero: 'لم تحل أي عدد بعد',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points نقطة',
      few: '+$points نقاط',
      two: '+نقطتان',
      one: '+نقطة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'لم تحل أي عدد بعد. ستظهر حلولك هنا.';

  @override
  String get historyLoadError => 'تعذّر تحميل السجل.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsTheme => 'السمة';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsAccount => 'الحساب';

  @override
  String get settingsMode => 'المظهر';

  @override
  String get modeSystem => 'النظام';

  @override
  String get modeLight => 'فاتح';

  @override
  String get modeDark => 'داكن';

  @override
  String get settingsAccent => 'لون التمييز';

  @override
  String get accentTheme => 'لون السمة';

  @override
  String get accentCoral => 'مرجاني';

  @override
  String get accentSky => 'سماوي';

  @override
  String get accentMint => 'نعناعي';

  @override
  String get accentViolet => 'بنفسجي';

  @override
  String get accentRose => 'وردي';

  @override
  String get settingsFont => 'خط النص';

  @override
  String get settingsTextSize => 'حجم النص';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get sizeExtraLarge => 'كبير جدًا';

  @override
  String get settingsPreview => 'هكذا يبدو نص اللعبة.';

  @override
  String get settingsSound => 'الصوت';

  @override
  String get soundTurnOn => 'تشغيل الصوت';

  @override
  String get soundTurnOff => 'إيقاف الصوت';

  @override
  String get musicTurnOn => 'تشغيل الموسيقى';

  @override
  String get musicTurnOff => 'إيقاف الموسيقى';

  @override
  String get music => 'الموسيقى';

  @override
  String get musicHint =>
      'موسيقى أصلية تعزفها اللعبة نفسها. متوقفة في البداية.';

  @override
  String get themeToLight => 'التبديل إلى الوضع الفاتح';

  @override
  String get themeToDark => 'التبديل إلى الوضع الداكن';

  @override
  String get soundEffects => 'المؤثرات الصوتية';

  @override
  String get soundEffectsHint =>
      'أصوات الحل والخطأ والقطع والتخطي. متوقفة في البداية.';

  @override
  String settingsSignedInAs(String email) {
    return 'تم تسجيل الدخول باسم $email';
  }

  @override
  String get themeFelt => 'لباد';

  @override
  String get themeCosmic => 'كوني';

  @override
  String get themeMinimal => 'بسيط';

  @override
  String get levelEasy => 'سهل';

  @override
  String get levelIntermediate => 'متوسط';

  @override
  String get levelAdvanced => 'متقدم';

  @override
  String get levelHard => 'صعب';

  @override
  String get gameInstructions =>
      'اسحب القطع لتكوين مساواة صحيحة بالأرقام الأربعة.';

  @override
  String get gameRemoveHint =>
      'لإزالة قطعة، اسحبها خارج التعبير أو انقر عليها مرتين.';

  @override
  String get gameEqualsHolder => 'اسحب = إلى التعبير';

  @override
  String get gamePreviewEmpty => 'تظهر الصيغة هنا أثناء بنائها.';

  @override
  String get gameCheck => 'تحقّق';

  @override
  String get gameClear => 'امسح';

  @override
  String get gameSkip => 'تخطَّ';

  @override
  String get gameNext => 'العدد التالي';

  @override
  String get solvedDialogTitle => 'أحسنت!';

  @override
  String verdictCorrect(String value) {
    return 'صحيح! كلا الطرفين يساوي $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'ليس بعد: الطرف الأيسر يساوي $left والطرف الأيمن يساوي $right.';
  }

  @override
  String get solvedTitle => 'تم الحل!';

  @override
  String get errMissingEquals => 'ضع علامة = في التعبير.';

  @override
  String get errMultipleEquals => 'استخدم علامة = واحدة فقط.';

  @override
  String get errEmptyLeft => 'ينقص شيء على يسار علامة =.';

  @override
  String get errEmptyRight => 'ينقص شيء على يمين علامة =.';

  @override
  String get errDigitsMismatch =>
      'يجب أن تبقى الأرقام الأربعة بترتيبها الأصلي.';

  @override
  String get errOperatorNotAllowed => 'هذا العامل غير متاح في هذا المستوى.';

  @override
  String get errMissingOperator =>
      'ينقص عامل هنا. الأرقام لا تلتصق: 2 3 ليست 23.';

  @override
  String get errMissingOperand => 'ينقص عدد أو تعبير بجانب هذا العامل.';

  @override
  String get errUnclosedGroup => 'فُتحت هذه المجموعة ولم تُغلق.';

  @override
  String get errUnexpectedCloser => 'هذا الإغلاق لا يطابق أي فتح.';

  @override
  String get errMisplacedFactorial => 'يجب أن تأتي ! مباشرة بعد عدد أو مجموعة.';

  @override
  String get errDivisionByZero => 'لا يمكن القسمة على صفر.';

  @override
  String get errNonIntegerDivision =>
      'في هذا المستوى يجب أن تعطي القسمة عددًا صحيحًا.';

  @override
  String get errNegativeSqrt => 'الأعداد السالبة ليس لها جذر تربيعي.';

  @override
  String get errInvalidFactorial =>
      'المضروب موجود فقط للأعداد الصحيحة غير السالبة.';

  @override
  String errFactorialTooLarge(int max) {
    return 'المضروب كبير جدًا (الحد الأقصى $max!).';
  }

  @override
  String get errUndefinedResult => 'هذه العملية لا تعطي عددًا صالحًا.';

  @override
  String get errProfessorRejected =>
      'مُصحِّح الأستاذ لا يقبل هذه العملية: استخدم أعدادًا صحيحة حتى 32536، وقوى بأعداد حتى 9، وعلامة ! واحدة في كل مرة، وجذورًا تامة.';

  @override
  String get opPlus => 'جمع';

  @override
  String get opMinus => 'طرح أو إشارة سالبة';

  @override
  String get opTimes => 'ضرب';

  @override
  String get opDivide => 'قسمة';

  @override
  String get opPower => 'أس';

  @override
  String get opSqrt => 'جذر تربيعي';

  @override
  String get opCbrt => 'جذر تكعيبي';

  @override
  String get opFactorial => 'مضروب';

  @override
  String get opParenOpen => 'فتح قوس';

  @override
  String get opParenClose => 'إغلاق قوس';

  @override
  String get opAbsOpen => 'فتح القيمة المطلقة';

  @override
  String get opAbsClose => 'إغلاق القيمة المطلقة';

  @override
  String get opFloorOpen => 'فتح التقريب للأسفل';

  @override
  String get opFloorClose => 'إغلاق التقريب للأسفل';

  @override
  String get opCeilOpen => 'فتح التقريب للأعلى';

  @override
  String get opCeilClose => 'إغلاق التقريب للأعلى';

  @override
  String get opEquals => 'يساوي';

  @override
  String get loginGuest => 'العب دون تسجيل الدخول';

  @override
  String get loginGuestHint => 'بدون حساب يبقى تقدمك على هذا الجهاز فقط.';

  @override
  String get accountTitle => 'الحساب';

  @override
  String get accountButton => 'الحساب';

  @override
  String get guestTitle => 'أنت تلعب كضيف';

  @override
  String get guestPrompt =>
      'سجّل الدخول أو أنشئ حسابًا لحفظ أرقامك في السحابة ودخول الترتيب والشراء من المتجر.';

  @override
  String get guestSignIn => 'تسجيل الدخول أو إنشاء حساب';

  @override
  String get shopNeedsAccount => 'سجّل الدخول بحساب للشراء من المتجر.';

  @override
  String get close => 'إغلاق';

  @override
  String get loginOr => 'أو';

  @override
  String get signOutError => 'تعذّر تسجيل الخروج. حاول مرة أخرى.';

  @override
  String get loginNoAccount => 'ليس لديك حساب؟';

  @override
  String get loginCreateAccount => 'إنشاء حساب';

  @override
  String get loginHasAccount => 'لديك حساب بالفعل؟';

  @override
  String get loginSignInInstead => 'تسجيل الدخول';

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
  String get tutorialTitle => 'أول لعبة';

  @override
  String tutorialStep(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get tutorialDrag =>
      'اسحب عاملًا من اللوحة إلى المسافة بين رقمين. هنا: + بين 1 و5، و× بين 2 و3.';

  @override
  String get tutorialEquals =>
      'اسحب = إلى حيث تنقسم المساواة إلى طرفين: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'اضغط تحقّق. إذا كان للطرفين القيمة نفسها فقد أصبت! لإزالة قطعة، اسحبها إلى الخارج أو انقر عليها مرتين.';

  @override
  String get tutorialSkip => 'تخطَّ';

  @override
  String get tutorialNext => 'التالي';

  @override
  String get tutorialPlay => 'العب!';

  @override
  String get tutorialBack => 'رجوع';

  @override
  String get helpShowTutorial => 'عرض الشرح';
}
