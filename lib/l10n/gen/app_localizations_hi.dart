// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'हल की गई संख्याएँ सहेजने के लिए साइन इन करें।';

  @override
  String get registerSubtitle => 'हल की गई संख्याएँ सहेजने के लिए खाता बनाएँ।';

  @override
  String get loginTeam => 'निर्माता';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get loadingSolved => 'आपकी संख्याएँ लोड हो रही हैं…';

  @override
  String get solvedLoadError =>
      'हल की गई संख्याएँ लोड नहीं हो सकीं। नए हल फिर भी सहेजे जाएँगे।';

  @override
  String get navPlay => 'खेलें';

  @override
  String get navHelp => 'मदद';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get helpTitle => 'कैसे खेलें';

  @override
  String get helpRuleGoal =>
      'संख्या के 4 अंकों को उसी क्रम में इस्तेमाल करके एक सही समीकरण बनाएँ।';

  @override
  String get helpRuleDrag =>
      'संक्रियाओं को अंकों के पहले, बीच में या बाद में खींचें। किसी टुकड़े को हटाने के लिए उसे बाहर खींचें या दो बार टैप करें।';

  @override
  String get helpRuleEquals =>
      '= चिह्न एक ही टुकड़ा है: इसे वहाँ रखें जहाँ समीकरण दो भागों में बँटता है।';

  @override
  String get helpRuleNoJoin =>
      'अंक आपस में नहीं जुड़ते: 2 3 का मतलब 23 नहीं है। दो अंकों के बीच हमेशा एक संक्रिया होनी चाहिए।';

  @override
  String get helpRuleLevels =>
      'स्तर जितना कठिन, संक्रियाएँ उतनी कम। केवल आसान स्तर में ऐसा भाग चलता है जिसका उत्तर पूर्ण संख्या न हो।';

  @override
  String get helpRuleSolved =>
      'हल की गई हर संख्या आपके खाते में सहेजी जाती है और उस स्तर में दोबारा नहीं आती। अटक जाएँ तो छोड़ें दबाएँ।';

  @override
  String get helpClose => 'समझ गया';

  @override
  String get helpRuleScore =>
      'हर हल की गई संख्या स्तर के अनुसार अंक देती है: आसान 1, मध्यम 2, उन्नत 3 और कठिन 5। आपका स्कोर खाते में सहेजा जाता है।';

  @override
  String get helpRuleShop =>
      'दुकान में अंक खर्च करके जोकरों की पोशाकें और जीत के इफ़ेक्ट लें। रैंकिंग आपके कमाए सभी अंक गिनती है, खर्च किए गए भी।';

  @override
  String get navScores => 'स्कोर';

  @override
  String get navShop => 'दुकान';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points अंक कमाए',
      one: '$points अंक कमाया',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'शेष: $points अंक',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'स्कोर';

  @override
  String get scoresRanking => 'कुल रैंकिंग';

  @override
  String get scoresMine => 'मेरी संख्याएँ';

  @override
  String rankingNickname(String name) {
    return 'आपका उपनाम: $name';
  }

  @override
  String get rankingEditNickname => 'बदलें';

  @override
  String get rankingNote =>
      'रैंकिंग हर खिलाड़ी के कमाए सभी अंकों से बनती है; दुकान में खर्च करने से किसी का स्थान नहीं गिरता।';

  @override
  String get rankingLoadError => 'रैंकिंग लोड नहीं हो सकी।';

  @override
  String get rankingEmpty => 'अभी तक किसी ने अंक नहीं बनाए। पहले बनिए!';

  @override
  String get rankingYou => 'आप';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'रैंकिंग में आपका उपनाम';

  @override
  String get nicknameHint => '1 से 20 अक्षर';

  @override
  String get shopTitle => 'दुकान';

  @override
  String get shopSkins => 'जोकरों की पोशाकें';

  @override
  String get shopEffects => 'जीत का इफ़ेक्ट';

  @override
  String get shopEffectsHint =>
      'संख्या हल करने पर स्क्रीन पर क्या दिखता है। देखने के लिए आज़माएँ पर टैप करें।';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'खरीदें · $price',
      zero: 'मुफ़्त',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points और चाहिए',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'इस्तेमाल करें';

  @override
  String get shopEquipped => 'इस्तेमाल में';

  @override
  String get shopTry => 'आज़माएँ';

  @override
  String get shopBought => 'खरीद लिया! अब इस्तेमाल में है।';

  @override
  String get shopNotEnough => 'पर्याप्त अंक नहीं हैं।';

  @override
  String get shopBuyError => 'खरीदारी पूरी नहीं हो सकी। फिर कोशिश करें।';

  @override
  String get skinClassic => 'क्लासिक';

  @override
  String get skinWizard => 'जादूगर';

  @override
  String get skinRobot => 'रोबोट';

  @override
  String get skinPirate => 'समुद्री डाकू';

  @override
  String get skinNinja => 'निंजा';

  @override
  String get skinAstronaut => 'अंतरिक्ष यात्री';

  @override
  String get skinSkeleton => 'कंकाल';

  @override
  String get effectClowns => 'जोकर';

  @override
  String get effectConfetti => 'रंगीन कागज़';

  @override
  String get effectStars => 'तारे';

  @override
  String get effectCoins => 'सिक्कों की बारिश';

  @override
  String get effectFireworks => 'आतिशबाज़ी';

  @override
  String get musicVolume => 'संगीत की आवाज़';

  @override
  String get soundVolume => 'इफ़ेक्ट की आवाज़';

  @override
  String get scoreTitle => 'अंक';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count संख्याएँ हल कीं',
      zero: 'अभी तक कोई संख्या हल नहीं हुई',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points अंक',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'आपने अभी तक कोई संख्या हल नहीं की है। आपके हल यहाँ दिखेंगे।';

  @override
  String get historyLoadError => 'इतिहास लोड नहीं हो सका।';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsAccount => 'खाता';

  @override
  String get settingsMode => 'रूप';

  @override
  String get modeSystem => 'सिस्टम';

  @override
  String get modeLight => 'हल्का';

  @override
  String get modeDark => 'गहरा';

  @override
  String get settingsAccent => 'मुख्य रंग';

  @override
  String get accentTheme => 'थीम का';

  @override
  String get accentCoral => 'मूँगा';

  @override
  String get accentSky => 'आसमानी';

  @override
  String get accentMint => 'पुदीना';

  @override
  String get accentViolet => 'बैंगनी';

  @override
  String get accentRose => 'गुलाबी';

  @override
  String get settingsFont => 'अक्षरों का फ़ॉन्ट';

  @override
  String get settingsTextSize => 'अक्षरों का आकार';

  @override
  String get sizeSmall => 'छोटा';

  @override
  String get sizeMedium => 'मध्यम';

  @override
  String get sizeLarge => 'बड़ा';

  @override
  String get sizeExtraLarge => 'बहुत बड़ा';

  @override
  String get settingsPreview => 'खेल का टेक्स्ट ऐसा दिखता है।';

  @override
  String get settingsSound => 'आवाज़';

  @override
  String get soundTurnOn => 'आवाज़ चालू करें';

  @override
  String get soundTurnOff => 'आवाज़ बंद करें';

  @override
  String get musicTurnOn => 'संगीत चालू करें';

  @override
  String get musicTurnOff => 'संगीत बंद करें';

  @override
  String get music => 'संगीत';

  @override
  String get musicHint =>
      'खेल खुद बजाता है यह मूल संगीत। शुरुआत में बंद रहता है।';

  @override
  String get themeToLight => 'हल्के मोड पर जाएँ';

  @override
  String get themeToDark => 'गहरे मोड पर जाएँ';

  @override
  String get soundEffects => 'साउंड इफ़ेक्ट';

  @override
  String get soundEffectsHint =>
      'हल, गलती, टुकड़ों और छोड़ने की आवाज़ें। शुरुआत में बंद रहती हैं।';

  @override
  String settingsSignedInAs(String email) {
    return '$email के रूप में साइन इन';
  }

  @override
  String get themeFelt => 'फ़ेल्ट';

  @override
  String get themeCosmic => 'ब्रह्मांड';

  @override
  String get themeMinimal => 'सादा';

  @override
  String get levelEasy => 'आसान';

  @override
  String get levelIntermediate => 'मध्यम';

  @override
  String get levelAdvanced => 'उन्नत';

  @override
  String get levelHard => 'कठिन';

  @override
  String get gameInstructions =>
      'टुकड़ों को खींचकर 4 अंकों से एक सही समीकरण बनाएँ।';

  @override
  String get gameRemoveHint =>
      'किसी टुकड़े को हटाने के लिए उसे व्यंजक से बाहर खींचें या दो बार टैप करें।';

  @override
  String get gameEqualsHolder => '= को व्यंजक में खींचें';

  @override
  String get gamePreviewEmpty => 'जैसे-जैसे आप बनाएँगे, सूत्र यहाँ दिखेगा।';

  @override
  String get gameCheck => 'जाँचें';

  @override
  String get gameClear => 'साफ़ करें';

  @override
  String get gameSkip => 'छोड़ें';

  @override
  String get gameNext => 'अगली संख्या';

  @override
  String get solvedDialogTitle => 'सही जवाब!';

  @override
  String verdictCorrect(String value) {
    return 'सही! दोनों पक्ष $value के बराबर हैं।';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'अभी नहीं: बायाँ पक्ष $left है और दायाँ पक्ष $right है।';
  }

  @override
  String get solvedTitle => 'हल हो गया!';

  @override
  String get errMissingEquals => 'व्यंजक में = चिह्न रखें।';

  @override
  String get errMultipleEquals => 'केवल एक = चिह्न इस्तेमाल करें।';

  @override
  String get errEmptyLeft => '= के बाईं ओर कुछ कमी है।';

  @override
  String get errEmptyRight => '= के दाईं ओर कुछ कमी है।';

  @override
  String get errDigitsMismatch => 'चारों अंक अपने मूल क्रम में ही रहने चाहिए।';

  @override
  String get errOperatorNotAllowed => 'यह संक्रिया इस स्तर में उपलब्ध नहीं है।';

  @override
  String get errMissingOperator =>
      'यहाँ एक संक्रिया कम है। अंक आपस में नहीं जुड़ते: 2 3 का मतलब 23 नहीं है।';

  @override
  String get errMissingOperand =>
      'इस संक्रिया के पास कोई संख्या या व्यंजक कम है।';

  @override
  String get errUnclosedGroup => 'यह समूह खोला गया पर बंद नहीं हुआ।';

  @override
  String get errUnexpectedCloser =>
      'यह बंद करने वाला टुकड़ा किसी खोलने वाले से मेल नहीं खाता।';

  @override
  String get errMisplacedFactorial =>
      '! किसी संख्या या समूह के ठीक बाद आना चाहिए।';

  @override
  String get errDivisionByZero => 'शून्य से भाग नहीं दिया जा सकता।';

  @override
  String get errNonIntegerDivision =>
      'इस स्तर में भाग का उत्तर पूर्ण संख्या होना चाहिए।';

  @override
  String get errNegativeSqrt => 'ऋणात्मक संख्याओं का वर्गमूल नहीं होता।';

  @override
  String get errInvalidFactorial =>
      'क्रमगुणित केवल अऋणात्मक पूर्णांकों का होता है।';

  @override
  String errFactorialTooLarge(int max) {
    return 'क्रमगुणित बहुत बड़ा है (अधिकतम $max!)।';
  }

  @override
  String get errUndefinedResult => 'इस गणना से कोई मान्य संख्या नहीं बनती।';

  @override
  String get errProfessorRejected =>
      'प्रोफ़ेसर का जाँचकर्ता इसे स्वीकार नहीं करता: 32536 तक के पूर्णांक, 9 तक की संख्याओं वाली घात, एक बार में एक ! और पूर्ण मूल ही इस्तेमाल करें।';

  @override
  String get opPlus => 'जोड़';

  @override
  String get opMinus => 'घटाव या ऋण चिह्न';

  @override
  String get opTimes => 'गुणा';

  @override
  String get opDivide => 'भाग';

  @override
  String get opPower => 'घात';

  @override
  String get opSqrt => 'वर्गमूल';

  @override
  String get opCbrt => 'घनमूल';

  @override
  String get opFactorial => 'क्रमगुणित';

  @override
  String get opParenOpen => 'कोष्ठक खोलें';

  @override
  String get opParenClose => 'कोष्ठक बंद करें';

  @override
  String get opAbsOpen => 'निरपेक्ष मान खोलें';

  @override
  String get opAbsClose => 'निरपेक्ष मान बंद करें';

  @override
  String get opFloorOpen => 'नीचे की ओर पूर्णांकन खोलें';

  @override
  String get opFloorClose => 'नीचे की ओर पूर्णांकन बंद करें';

  @override
  String get opCeilOpen => 'ऊपर की ओर पूर्णांकन खोलें';

  @override
  String get opCeilClose => 'ऊपर की ओर पूर्णांकन बंद करें';

  @override
  String get opEquals => 'बराबर';

  @override
  String get loginGuest => 'बिना साइन इन खेलें';

  @override
  String get loginGuestHint =>
      'खाते के बिना आपकी प्रगति केवल इसी डिवाइस पर रहती है।';

  @override
  String get accountTitle => 'खाता';

  @override
  String get accountButton => 'खाता';

  @override
  String get guestTitle => 'आप मेहमान के रूप में खेल रहे हैं';

  @override
  String get guestPrompt =>
      'अपनी संख्याएँ क्लाउड में सहेजने, रैंकिंग में आने और दुकान से खरीदने के लिए साइन इन करें या खाता बनाएँ।';

  @override
  String get guestSignIn => 'साइन इन करें या खाता बनाएँ';

  @override
  String get shopNeedsAccount => 'दुकान से खरीदने के लिए खाते से साइन इन करें।';

  @override
  String get close => 'बंद करें';

  @override
  String get loginOr => 'या';

  @override
  String get signOutError => 'साइन आउट नहीं हो सका। फिर कोशिश करें।';

  @override
  String get loginNoAccount => 'खाता नहीं है?';

  @override
  String get loginCreateAccount => 'खाता बनाएँ';

  @override
  String get loginHasAccount => 'पहले से खाता है?';

  @override
  String get loginSignInInstead => 'साइन इन करें';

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
  String get tutorialTitle => 'पहला खेल';

  @override
  String tutorialStep(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get tutorialDrag =>
      'पैलेट से किसी ऑपरेटर को दो अंकों के बीच की जगह में खींचें। यहाँ: 1 और 5 के बीच +, और 2 और 3 के बीच ×।';

  @override
  String get tutorialEquals =>
      '= को वहाँ खींचें जहाँ समीकरण दो पक्षों में बँटता है: 1 + 5 = 2 × 3।';

  @override
  String get tutorialCheck =>
      'जाँचें पर टैप करें। अगर दोनों पक्षों का मान बराबर है, तो आप सही हैं! किसी टुकड़े को हटाने के लिए उसे बाहर खींचें या दो बार टैप करें।';

  @override
  String get tutorialSkip => 'छोड़ें';

  @override
  String get tutorialNext => 'आगे';

  @override
  String get tutorialPlay => 'खेलें!';

  @override
  String get tutorialBack => 'पीछे';

  @override
  String get helpShowTutorial => 'ट्यूटोरियल देखें';
}
