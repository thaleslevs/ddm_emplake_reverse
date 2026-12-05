// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Javanese (`jv`).
class AppLocalizationsJv extends AppLocalizations {
  AppLocalizationsJv([String locale = 'jv']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Mlebu supaya angka sing wis kok pecahke kasimpen.';

  @override
  String get registerSubtitle =>
      'Gawe akun supaya angka sing kok pecahke kasimpen.';

  @override
  String get loginTeam => 'Digawe dening';

  @override
  String get signOut => 'Metu';

  @override
  String get loadingSolved => 'Lagi ngemot angkamu…';

  @override
  String get solvedLoadError =>
      'Angka sing wis dipecahke ora bisa diemot. Jawaban anyar tetep bakal disimpen.';

  @override
  String get navPlay => 'Dolanan';

  @override
  String get navHelp => 'Pitulung';

  @override
  String get navSettings => 'Setelan';

  @override
  String get helpTitle => 'Cara dolanan';

  @override
  String get helpRuleGoal =>
      'Gawe persamaan sing bener nganggo 4 digit angka kuwi, miturut urutané.';

  @override
  String get helpRuleDrag =>
      'Seret operator menyang ngarep, tengah, utawa mburi digit. Kanggo mbuwang kepingan, seret metu utawa tutul kaping pindho.';

  @override
  String get helpRuleEquals =>
      'Tandha = iku siji kepingan: selehna ing panggonan persamaan kapérang dadi loro.';

  @override
  String get helpRuleNoJoin =>
      'Digit ora bisa digabung: 2 3 dudu 23. Ing antarané rong digit kudu tansah ana operator.';

  @override
  String get helpRuleLevels =>
      'Saya angel levelé, saya sithik operatoré. Mung level Gampang sing nampa pambagian sing ora dadi angka wutuh.';

  @override
  String get helpRuleSolved =>
      'Saben angka sing kok pecahke disimpen ing akunmu lan ora metu manèh ing level kuwi. Yèn macet, pencet Liwati.';

  @override
  String get helpClose => 'Ngerti';

  @override
  String get helpRuleScore =>
      'Saben angka sing dipecahke éntuk poin miturut level: Gampang 1, Tengahan 2, Lanjut 3 lan Angel 5. Skormu disimpen ing akun.';

  @override
  String get helpRuleShop =>
      'Blanjakna poin ing Toko kanggo klambi badhut lan èfèk menang. Peringkat ngétung kabèh poin sing tau kok éntuk, kalebu sing wis diblanjakaké.';

  @override
  String get navScores => 'Skor';

  @override
  String get navShop => 'Toko';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpen';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points poin dientuk',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Saldo: $points poin',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Skor';

  @override
  String get scoresRanking => 'Peringkat umum';

  @override
  String get scoresMine => 'Angkaku';

  @override
  String rankingNickname(String name) {
    return 'Jeneng celukanmu: $name';
  }

  @override
  String get rankingEditNickname => 'Ganti';

  @override
  String get rankingNote =>
      'Peringkat nganggo kabèh poin sing tau dientuk saben pemain; blanja ing toko ora nyuda panggonané sapa waé.';

  @override
  String get rankingLoadError => 'Peringkat ora bisa diemot.';

  @override
  String get rankingEmpty => 'Durung ana sing éntuk poin. Dadia sing kapisan!';

  @override
  String get rankingYou => 'kowé';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'Jeneng celukanmu ing peringkat';

  @override
  String get nicknameHint => '1 nganti 20 aksara';

  @override
  String get shopTitle => 'Toko';

  @override
  String get shopSkins => 'Klambi badhut';

  @override
  String get shopEffects => 'Èfèk menang';

  @override
  String get shopEffectsHint =>
      'Sing katon ing layar nalika kowé mecahke angka. Tutul Jajal kanggo ndeleng.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Tuku · $price',
      zero: 'Gratis',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Kurang $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Anggo';

  @override
  String get shopEquipped => 'Dianggo';

  @override
  String get shopTry => 'Jajal';

  @override
  String get shopBought => 'Wis dituku! Saiki lagi dianggo.';

  @override
  String get shopNotEnough => 'Poiné ora cukup.';

  @override
  String get shopBuyError => 'Tukuné ora bisa rampung. Jajal manèh.';

  @override
  String get skinClassic => 'Klasik';

  @override
  String get skinWizard => 'Penyihir';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Bajak laut';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronot';

  @override
  String get skinSkeleton => 'Balung';

  @override
  String get effectClowns => 'Badhut';

  @override
  String get effectConfetti => 'Konfeti';

  @override
  String get effectStars => 'Lintang';

  @override
  String get effectCoins => 'Udan dhuwit';

  @override
  String get effectFireworks => 'Kembang api';

  @override
  String get musicVolume => 'Volume musik';

  @override
  String get soundVolume => 'Volume èfèk';

  @override
  String get scoreTitle => 'Poin';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count angka wis dipecahke',
      zero: 'Durung ana angka sing dipecahke',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points poin',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Kowé durung mecahke angka apa waé. Jawabanmu bakal katon ing kéné.';

  @override
  String get historyLoadError => 'Riwayat ora bisa diemot.';

  @override
  String get settingsTitle => 'Setelan';

  @override
  String get settingsTheme => 'Téma';

  @override
  String get settingsLanguage => 'Basa';

  @override
  String get settingsAccount => 'Akun';

  @override
  String get settingsMode => 'Tampilan';

  @override
  String get modeSystem => 'Sistem';

  @override
  String get modeLight => 'Padhang';

  @override
  String get modeDark => 'Peteng';

  @override
  String get settingsAccent => 'Werna aksen';

  @override
  String get accentTheme => 'Saka téma';

  @override
  String get accentCoral => 'Koral';

  @override
  String get accentSky => 'Langit';

  @override
  String get accentMint => 'Mint';

  @override
  String get accentViolet => 'Wungu';

  @override
  String get accentRose => 'Mawar';

  @override
  String get settingsFont => 'Font teks';

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String get sizeSmall => 'Cilik';

  @override
  String get sizeMedium => 'Sedheng';

  @override
  String get sizeLarge => 'Gedhé';

  @override
  String get sizeExtraLarge => 'Gedhé banget';

  @override
  String get settingsPreview => 'Kaya ngéné teks dolanané.';

  @override
  String get settingsSound => 'Swara';

  @override
  String get soundTurnOn => 'Uripna swara';

  @override
  String get soundTurnOff => 'Patènana swara';

  @override
  String get musicTurnOn => 'Uripna musik';

  @override
  String get musicTurnOff => 'Patènana musik';

  @override
  String get music => 'Musik';

  @override
  String get musicHint =>
      'Musik asli sing dimainké dhéwé déning dolanan iki. Wiwitané mati.';

  @override
  String get themeToLight => 'Ganti menyang mode padhang';

  @override
  String get themeToDark => 'Ganti menyang mode peteng';

  @override
  String get soundEffects => 'Èfèk swara';

  @override
  String get soundEffectsHint =>
      'Swara nalika bener, salah, kepingan lan nglewati. Wiwitané mati.';

  @override
  String settingsSignedInAs(String email) {
    return 'Mlebu minangka $email';
  }

  @override
  String get themeFelt => 'Flanel';

  @override
  String get themeCosmic => 'Kosmik';

  @override
  String get themeMinimal => 'Minimalis';

  @override
  String get levelEasy => 'Gampang';

  @override
  String get levelIntermediate => 'Tengahan';

  @override
  String get levelAdvanced => 'Lanjut';

  @override
  String get levelHard => 'Angel';

  @override
  String get gameInstructions =>
      'Seret kepingan kanggo nggawe persamaan sing bener nganggo 4 digit.';

  @override
  String get gameRemoveHint =>
      'Kanggo mbuwang kepingan, seret metu saka ekspresi utawa tutul kaping pindho.';

  @override
  String get gameEqualsHolder => 'Seret = menyang ekspresi';

  @override
  String get gamePreviewEmpty => 'Rumusé katon ing kéné nalika kok susun.';

  @override
  String get gameCheck => 'Priksa';

  @override
  String get gameClear => 'Busak';

  @override
  String get gameSkip => 'Liwati';

  @override
  String get gameNext => 'Angka sabanjuré';

  @override
  String get solvedDialogTitle => 'Bener!';

  @override
  String verdictCorrect(String value) {
    return 'Bener! Loro-loroné regané $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Durung: sisih kiwa regané $left lan sisih tengen regané $right.';
  }

  @override
  String get solvedTitle => 'Wis kapecahke!';

  @override
  String get errMissingEquals => 'Selehna tandha = ing ekspresi.';

  @override
  String get errMultipleEquals => 'Anggonen mung siji tandha =.';

  @override
  String get errEmptyLeft => 'Ana sing kurang ing sisih kiwa =.';

  @override
  String get errEmptyRight => 'Ana sing kurang ing sisih tengen =.';

  @override
  String get errDigitsMismatch => 'Papat digit kudu tetep ing urutan asliné.';

  @override
  String get errOperatorNotAllowed => 'Operator iki ora ana ing level iki.';

  @override
  String get errMissingOperator =>
      'Ing kéné kurang operator. Digit ora bisa digabung: 2 3 dudu 23.';

  @override
  String get errMissingOperand =>
      'Ing sandhingé operator iki kurang angka utawa ekspresi.';

  @override
  String get errUnclosedGroup => 'Klompok iki dibukak nanging ora ditutup.';

  @override
  String get errUnexpectedCloser =>
      'Panutup iki ora cocog karo pambuka apa waé.';

  @override
  String get errMisplacedFactorial =>
      'Tandha ! kudu langsung sawisé angka utawa klompok.';

  @override
  String get errDivisionByZero => 'Ora bisa dibagi nol.';

  @override
  String get errNonIntegerDivision =>
      'Ing level iki, pambagian kudu dadi angka wutuh.';

  @override
  String get errNegativeSqrt => 'Angka negatif ora duwé oyod kuadrat.';

  @override
  String get errInvalidFactorial =>
      'Faktorial mung ana kanggo angka wutuh sing ora negatif.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Faktorialé kegedhèn (paling gedhé $max!).';
  }

  @override
  String get errUndefinedResult => 'Itungan iki ora ngasilaké angka sing sah.';

  @override
  String get errProfessorRejected =>
      'Pamriksané dosen ora nampa itungan iki: anggonen angka wutuh nganti 32536, pangkat nganggo angka nganti 9, siji ! saben wektu, lan oyod sing pas.';

  @override
  String get opPlus => 'Penjumlahan';

  @override
  String get opMinus => 'Pengurangan utawa tandha negatif';

  @override
  String get opTimes => 'Perkalian';

  @override
  String get opDivide => 'Pembagian';

  @override
  String get opPower => 'Pangkat';

  @override
  String get opSqrt => 'Oyod kuadrat';

  @override
  String get opCbrt => 'Oyod kubik';

  @override
  String get opFactorial => 'Faktorial';

  @override
  String get opParenOpen => 'Bukak kurung';

  @override
  String get opParenClose => 'Tutup kurung';

  @override
  String get opAbsOpen => 'Bukak nilai mutlak';

  @override
  String get opAbsClose => 'Tutup nilai mutlak';

  @override
  String get opFloorOpen => 'Bukak pembulatan mudhun';

  @override
  String get opFloorClose => 'Tutup pembulatan mudhun';

  @override
  String get opCeilOpen => 'Bukak pembulatan munggah';

  @override
  String get opCeilClose => 'Tutup pembulatan munggah';

  @override
  String get opEquals => 'Padha karo';

  @override
  String get loginGuest => 'Dolanan tanpa mlebu';

  @override
  String get loginGuestHint =>
      'Tanpa akun, kemajuanmu mung kasimpen ing piranti iki.';

  @override
  String get accountTitle => 'Akun';

  @override
  String get accountButton => 'Akun';

  @override
  String get guestTitle => 'Kowé dolanan minangka tamu';

  @override
  String get guestPrompt =>
      'Mlebu utawa gawe akun kanggo nyimpen angkamu ing cloud, mlebu peringkat, lan blanja ing toko.';

  @override
  String get guestSignIn => 'Mlebu utawa gawe akun';

  @override
  String get shopNeedsAccount => 'Mlebu nganggo akun kanggo blanja ing toko.';

  @override
  String get close => 'Tutup';

  @override
  String get loginOr => 'utawa';

  @override
  String get signOutError => 'Ora bisa metu. Jajal manèh.';

  @override
  String get loginNoAccount => 'Durung duwé akun?';

  @override
  String get loginCreateAccount => 'Gawe akun';

  @override
  String get loginHasAccount => 'Wis duwé akun?';

  @override
  String get loginSignInInstead => 'Mlebu';

  @override
  String get fuiSignIn => 'Mlebu';

  @override
  String get fuiRegister => 'Gawe akun';

  @override
  String get fuiEmail => 'Email';

  @override
  String get fuiPassword => 'Tembung sandi';

  @override
  String get fuiConfirmPassword => 'Konfirmasi tembung sandi';

  @override
  String get fuiForgotPassword => 'Lali tembung sandi?';

  @override
  String get fuiForgotPasswordTitle => 'Lali tembung sandi';

  @override
  String get fuiForgotPasswordHint =>
      'Lebokna emailmu lan awaké dhéwé bakal ngirim link kanggo ngreset tembung sandi.';

  @override
  String get fuiResetPassword => 'Reset tembung sandi';

  @override
  String get fuiGoBack => 'Bali';

  @override
  String get fuiResetEmailSent =>
      'Awaké dhéwé wis ngirim email isi link kanggo ngreset tembung sandi. Priksa kothak mlebumu.';

  @override
  String get fuiSignInWithGoogle => 'Mlebu nganggo Google';

  @override
  String get fuiEmailRequired => 'Email kudu diisi';

  @override
  String get fuiEmailInvalid => 'Iki dudu email sing sah';

  @override
  String get fuiPasswordRequired => 'Tembung sandi kudu diisi';

  @override
  String get fuiConfirmPasswordRequired => 'Konfirmasi tembung sandimu';

  @override
  String get fuiPasswordsDontMatch => 'Tembung sandiné ora padha';

  @override
  String get fuiWrongPassword =>
      'Tembung sandi salah, utawa akuné ora duwé tembung sandi';

  @override
  String get fuiUserNotFound => 'Ora ana akun nganggo email iki';

  @override
  String get fuiEmailTaken => 'Wis ana akun nganggo email iki';

  @override
  String get fuiWeakPassword => 'Tembung sandi kudu paling sethithik 6 aksara';

  @override
  String get fuiUnknownError => 'Ana sing salah. Jajal manèh.';

  @override
  String get tutorialTitle => 'Dolanan kapisan';

  @override
  String tutorialStep(int step, int total) {
    return 'Langkah $step saka $total';
  }

  @override
  String get tutorialDrag =>
      'Seret operator saka palet menyang longkangan ing antarané rong digit. Ing kéné: + ing antarané 1 lan 5, lan × ing antarané 2 lan 3.';

  @override
  String get tutorialEquals =>
      'Seret = menyang panggonan persamaan kapérang dadi rong sisih: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Tutul Priksa. Yèn loro-loroné regané padha, kowé bener! Kanggo mbuwang kepingan, seret metu utawa tutul kaping pindho.';

  @override
  String get tutorialSkip => 'Liwati';

  @override
  String get tutorialNext => 'Sabanjuré';

  @override
  String get tutorialPlay => 'Dolanan!';

  @override
  String get tutorialBack => 'Bali';

  @override
  String get helpShowTutorial => 'Deleng tutorial';
}
