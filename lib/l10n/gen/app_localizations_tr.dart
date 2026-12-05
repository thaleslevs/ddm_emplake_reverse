// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'Çözdüğün sayıları kaydetmek için giriş yap.';

  @override
  String get registerSubtitle =>
      'Çözdüğün sayıları kaydetmek için bir hesap oluştur.';

  @override
  String get loginTeam => 'Geliştirenler';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get loadingSolved => 'Sayıların yükleniyor…';

  @override
  String get solvedLoadError =>
      'Çözdüğün sayılar yüklenemedi. Yeni çözümler yine de kaydedilecek.';

  @override
  String get navPlay => 'Oyna';

  @override
  String get navHelp => 'Yardım';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get helpTitle => 'Nasıl oynanır';

  @override
  String get helpRuleGoal =>
      'Sayının 4 rakamını göründükleri sırayla kullanarak doğru bir eşitlik kur.';

  @override
  String get helpRuleDrag =>
      'Operatörleri rakamların önüne, arasına ya da arkasına sürükle. Bir parçayı kaldırmak için dışarı sürükle ya da iki kez dokun.';

  @override
  String get helpRuleEquals =>
      '= işareti tek bir parçadır: eşitliğin ikiye ayrıldığı yere koy.';

  @override
  String get helpRuleNoJoin =>
      'Rakamlar birleşmez: 2 3, 23 değildir. İki rakam arasında her zaman bir operatör olmalı.';

  @override
  String get helpRuleLevels =>
      'Seviye zorlaştıkça operatör azalır. Yalnızca Kolay seviye tam sayı vermeyen bölmeleri kabul eder.';

  @override
  String get helpRuleSolved =>
      'Çözdüğün her sayı hesabına kaydedilir ve o seviyede bir daha çıkmaz. Takılırsan Geç\'i kullan.';

  @override
  String get helpClose => 'Anladım';

  @override
  String get helpRuleScore =>
      'Her çözülen sayı seviyeye göre puan verir: Kolay 1, Orta 2, İleri 3 ve Zor 5. Puanın hesabına kaydedilir.';

  @override
  String get helpRuleShop =>
      'Puanlarını Mağaza\'da palyaço kostümlerine ve kazanma efektlerine harca. Sıralama, harcadıkların dahil kazandığın tüm puanları sayar.';

  @override
  String get navScores => 'Puanlar';

  @override
  String get navShop => 'Mağaza';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points puan kazanıldı',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Bakiye: $points puan',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Puanlar';

  @override
  String get scoresRanking => 'Genel sıralama';

  @override
  String get scoresMine => 'Sayılarım';

  @override
  String rankingNickname(String name) {
    return 'Takma adın: $name';
  }

  @override
  String get rankingEditNickname => 'Değiştir';

  @override
  String get rankingNote =>
      'Sıralama, her oyuncunun kazandığı tüm puanları sayar; mağazada harcamak kimseyi geriye düşürmez.';

  @override
  String get rankingLoadError => 'Sıralama yüklenemedi.';

  @override
  String get rankingEmpty => 'Henüz kimse puan almadı. İlk sen ol!';

  @override
  String get rankingYou => 'sen';

  @override
  String rankingPosition(int position) {
    return '$position.';
  }

  @override
  String get nicknameDialogTitle => 'Sıralamadaki takma adın';

  @override
  String get nicknameHint => '1 ile 20 karakter arası';

  @override
  String get shopTitle => 'Mağaza';

  @override
  String get shopSkins => 'Palyaço kostümleri';

  @override
  String get shopEffects => 'Kazanma efekti';

  @override
  String get shopEffectsHint =>
      'Bir sayıyı çözdüğünde ekranda görünen şey. Görmek için Dene\'ye dokun.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Satın al · $price',
      zero: 'Ücretsiz',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points eksik',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Kullan';

  @override
  String get shopEquipped => 'Kullanımda';

  @override
  String get shopTry => 'Dene';

  @override
  String get shopBought => 'Satın alındı! Artık kullanımda.';

  @override
  String get shopNotEnough => 'Yeterli puan yok.';

  @override
  String get shopBuyError => 'Satın alma tamamlanamadı. Tekrar dene.';

  @override
  String get skinClassic => 'Klasik';

  @override
  String get skinWizard => 'Büyücü';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Korsan';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronot';

  @override
  String get skinSkeleton => 'İskelet';

  @override
  String get effectClowns => 'Palyaçolar';

  @override
  String get effectConfetti => 'Konfeti';

  @override
  String get effectStars => 'Yıldızlar';

  @override
  String get effectCoins => 'Para yağmuru';

  @override
  String get effectFireworks => 'Havai fişek';

  @override
  String get musicVolume => 'Müzik sesi';

  @override
  String get soundVolume => 'Efekt sesi';

  @override
  String get scoreTitle => 'Puan';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sayı çözüldü',
      zero: 'Henüz çözülen sayı yok',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points puan',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Henüz hiç sayı çözmedin. Çözümlerin burada görünür.';

  @override
  String get historyLoadError => 'Geçmiş yüklenemedi.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsAccount => 'Hesap';

  @override
  String get settingsMode => 'Görünüm';

  @override
  String get modeSystem => 'Sistem';

  @override
  String get modeLight => 'Açık';

  @override
  String get modeDark => 'Koyu';

  @override
  String get settingsAccent => 'Vurgu rengi';

  @override
  String get accentTheme => 'Temanın';

  @override
  String get accentCoral => 'Mercan';

  @override
  String get accentSky => 'Gök';

  @override
  String get accentMint => 'Nane';

  @override
  String get accentViolet => 'Mor';

  @override
  String get accentRose => 'Pembe';

  @override
  String get settingsFont => 'Yazı tipi';

  @override
  String get settingsTextSize => 'Yazı boyutu';

  @override
  String get sizeSmall => 'Küçük';

  @override
  String get sizeMedium => 'Orta';

  @override
  String get sizeLarge => 'Büyük';

  @override
  String get sizeExtraLarge => 'Çok büyük';

  @override
  String get settingsPreview => 'Oyun yazısı böyle görünür.';

  @override
  String get settingsSound => 'Ses';

  @override
  String get soundTurnOn => 'Sesi aç';

  @override
  String get soundTurnOff => 'Sesi kapat';

  @override
  String get musicTurnOn => 'Müziği aç';

  @override
  String get musicTurnOff => 'Müziği kapat';

  @override
  String get music => 'Müzik';

  @override
  String get musicHint => 'Oyunun kendi çaldığı özgün müzik. Başta kapalı.';

  @override
  String get themeToLight => 'Açık moda geç';

  @override
  String get themeToDark => 'Koyu moda geç';

  @override
  String get soundEffects => 'Ses efektleri';

  @override
  String get soundEffectsHint =>
      'Çözme, hata, parça ve geçme sesleri. Başta kapalı.';

  @override
  String settingsSignedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get themeFelt => 'Keçe';

  @override
  String get themeCosmic => 'Kozmik';

  @override
  String get themeMinimal => 'Sade';

  @override
  String get levelEasy => 'Kolay';

  @override
  String get levelIntermediate => 'Orta';

  @override
  String get levelAdvanced => 'İleri';

  @override
  String get levelHard => 'Zor';

  @override
  String get gameInstructions =>
      '4 rakamla doğru bir eşitlik kurmak için parçaları sürükle.';

  @override
  String get gameRemoveHint =>
      'Bir parçayı kaldırmak için ifadenin dışına sürükle ya da iki kez dokun.';

  @override
  String get gameEqualsHolder => '= işaretini ifadeye sürükle';

  @override
  String get gamePreviewEmpty => 'Kurdukça formül burada görünür.';

  @override
  String get gameCheck => 'Kontrol et';

  @override
  String get gameClear => 'Temizle';

  @override
  String get gameSkip => 'Geç';

  @override
  String get gameNext => 'Sonraki sayı';

  @override
  String get solvedDialogTitle => 'Bildin!';

  @override
  String verdictCorrect(String value) {
    return 'Doğru! İki taraf da $value ediyor.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Henüz değil: sol taraf $left, sağ taraf $right ediyor.';
  }

  @override
  String get solvedTitle => 'Çözüldü!';

  @override
  String get errMissingEquals => '= işaretini ifadeye koy.';

  @override
  String get errMultipleEquals => 'Yalnızca bir = işareti kullan.';

  @override
  String get errEmptyLeft => '= işaretinin solunda bir şey eksik.';

  @override
  String get errEmptyRight => '= işaretinin sağında bir şey eksik.';

  @override
  String get errDigitsMismatch => 'Dört rakam ilk sıralarında kalmalı.';

  @override
  String get errOperatorNotAllowed => 'Bu operatör bu seviyede kullanılamaz.';

  @override
  String get errMissingOperator =>
      'Burada bir operatör eksik. Rakamlar birleşmez: 2 3, 23 değildir.';

  @override
  String get errMissingOperand =>
      'Bu operatörün yanında bir sayı ya da ifade eksik.';

  @override
  String get errUnclosedGroup => 'Bu grup açıldı ama kapatılmadı.';

  @override
  String get errUnexpectedCloser => 'Bu kapanış hiçbir açılışla eşleşmiyor.';

  @override
  String get errMisplacedFactorial =>
      '! işareti bir sayının ya da grubun hemen ardından gelmeli.';

  @override
  String get errDivisionByZero => 'Sıfıra bölünemez.';

  @override
  String get errNonIntegerDivision => 'Bu seviyede bölmeler tam sayı vermeli.';

  @override
  String get errNegativeSqrt => 'Negatif sayıların karekökü yoktur.';

  @override
  String get errInvalidFactorial =>
      'Faktöriyel yalnızca negatif olmayan tam sayılar için vardır.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Faktöriyel çok büyük (en fazla $max!).';
  }

  @override
  String get errUndefinedResult => 'Bu işlem geçerli bir sayı vermiyor.';

  @override
  String get errProfessorRejected =>
      'Hocanın denetleyicisi bunu kabul etmiyor: 32536\'ya kadar tam sayılar, 9\'a kadar sayılarla üs, tek seferde bir ! ve tam kökler kullanın.';

  @override
  String get opPlus => 'Toplama';

  @override
  String get opMinus => 'Çıkarma veya eksi işareti';

  @override
  String get opTimes => 'Çarpma';

  @override
  String get opDivide => 'Bölme';

  @override
  String get opPower => 'Üs';

  @override
  String get opSqrt => 'Karekök';

  @override
  String get opCbrt => 'Küpkök';

  @override
  String get opFactorial => 'Faktöriyel';

  @override
  String get opParenOpen => 'Parantez aç';

  @override
  String get opParenClose => 'Parantez kapat';

  @override
  String get opAbsOpen => 'Mutlak değer aç';

  @override
  String get opAbsClose => 'Mutlak değer kapat';

  @override
  String get opFloorOpen => 'Aşağı yuvarlama aç';

  @override
  String get opFloorClose => 'Aşağı yuvarlama kapat';

  @override
  String get opCeilOpen => 'Yukarı yuvarlama aç';

  @override
  String get opCeilClose => 'Yukarı yuvarlama kapat';

  @override
  String get opEquals => 'Eşittir';

  @override
  String get loginGuest => 'Giriş yapmadan oyna';

  @override
  String get loginGuestHint =>
      'Hesap olmadan ilerlemen yalnızca bu cihazda kalır.';

  @override
  String get accountTitle => 'Hesap';

  @override
  String get accountButton => 'Hesap';

  @override
  String get guestTitle => 'Misafir olarak oynuyorsun';

  @override
  String get guestPrompt =>
      'Sayılarını bulutta saklamak, sıralamaya girmek ve mağazadan almak için giriş yap ya da hesap oluştur.';

  @override
  String get guestSignIn => 'Giriş yap veya hesap oluştur';

  @override
  String get shopNeedsAccount => 'Mağazadan almak için bir hesapla giriş yap.';

  @override
  String get close => 'Kapat';

  @override
  String get loginOr => 'veya';

  @override
  String get signOutError => 'Çıkış yapılamadı. Tekrar dene.';

  @override
  String get loginNoAccount => 'Hesabın yok mu?';

  @override
  String get loginCreateAccount => 'Hesap oluştur';

  @override
  String get loginHasAccount => 'Zaten hesabın var mı?';

  @override
  String get loginSignInInstead => 'Giriş yap';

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
  String get tutorialTitle => 'İlk oyun';

  @override
  String tutorialStep(int step, int total) {
    return 'Adım $step/$total';
  }

  @override
  String get tutorialDrag =>
      'Paletten bir operatörü iki rakamın arasındaki boşluğa sürükleyin. Burada: 1 ile 5 arasına +, 2 ile 3 arasına ×.';

  @override
  String get tutorialEquals =>
      '= işaretini eşitliğin iki tarafa ayrıldığı yere sürükleyin: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Kontrol et düğmesine dokunun. İki taraf aynı değerdeyse doğru bildiniz! Bir parçayı kaldırmak için dışarı sürükleyin veya iki kez dokunun.';

  @override
  String get tutorialSkip => 'Geç';

  @override
  String get tutorialNext => 'İleri';

  @override
  String get tutorialPlay => 'Oyna!';

  @override
  String get tutorialBack => 'Geri';

  @override
  String get helpShowTutorial => 'Öğreticiyi göster';
}
