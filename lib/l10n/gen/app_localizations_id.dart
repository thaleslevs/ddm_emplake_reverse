// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Masuk untuk menyimpan angka yang sudah kamu pecahkan.';

  @override
  String get registerSubtitle =>
      'Buat akun untuk menyimpan angka yang kamu pecahkan.';

  @override
  String get loginTeam => 'Dibuat oleh';

  @override
  String get signOut => 'Keluar';

  @override
  String get loadingSolved => 'Memuat angkamu…';

  @override
  String get solvedLoadError =>
      'Angka yang sudah dipecahkan tidak bisa dimuat. Jawaban baru tetap akan disimpan.';

  @override
  String get navPlay => 'Main';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get helpTitle => 'Cara bermain';

  @override
  String get helpRuleGoal =>
      'Buat persamaan yang benar memakai 4 digit angka itu, sesuai urutan kemunculannya.';

  @override
  String get helpRuleDrag =>
      'Seret operator ke depan, di antara, atau di belakang digit. Untuk membuang keping, seret keluar atau ketuk dua kali.';

  @override
  String get helpRuleEquals =>
      'Tanda = adalah satu keping: letakkan di tempat persamaan terbagi dua.';

  @override
  String get helpRuleNoJoin =>
      'Digit tidak bisa digabung: 2 3 bukan 23. Di antara dua digit harus selalu ada operator.';

  @override
  String get helpRuleLevels =>
      'Makin sulit levelnya, makin sedikit operatornya. Hanya level Mudah yang menerima pembagian yang tidak menghasilkan bilangan bulat.';

  @override
  String get helpRuleSolved =>
      'Setiap angka yang kamu pecahkan disimpan di akunmu dan tidak muncul lagi di level itu. Kalau buntu, pakai Lewati.';

  @override
  String get helpClose => 'Mengerti';

  @override
  String get helpRuleScore =>
      'Setiap angka yang dipecahkan bernilai poin sesuai level: Mudah 1, Menengah 2, Mahir 3, dan Sulit 5. Skormu disimpan di akun.';

  @override
  String get helpRuleShop =>
      'Belanjakan poin di Toko untuk kostum badut dan efek kemenangan. Peringkat menghitung semua poin yang pernah kamu dapat, termasuk yang sudah dibelanjakan.';

  @override
  String get navScores => 'Skor';

  @override
  String get navShop => 'Toko';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points poin didapat',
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
    return 'Nama panggilanmu: $name';
  }

  @override
  String get rankingEditNickname => 'Ubah';

  @override
  String get rankingNote =>
      'Peringkat memakai semua poin yang pernah didapat setiap pemain; belanja di toko tidak menurunkan posisi siapa pun.';

  @override
  String get rankingLoadError => 'Peringkat tidak bisa dimuat.';

  @override
  String get rankingEmpty =>
      'Belum ada yang mencetak poin. Jadilah yang pertama!';

  @override
  String get rankingYou => 'kamu';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'Nama panggilanmu di peringkat';

  @override
  String get nicknameHint => '1 sampai 20 karakter';

  @override
  String get shopTitle => 'Toko';

  @override
  String get shopSkins => 'Kostum badut';

  @override
  String get shopEffects => 'Efek kemenangan';

  @override
  String get shopEffectsHint =>
      'Yang muncul di layar saat kamu memecahkan angka. Ketuk Coba untuk melihatnya.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Beli · $price',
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
  String get shopEquip => 'Pakai';

  @override
  String get shopEquipped => 'Dipakai';

  @override
  String get shopTry => 'Coba';

  @override
  String get shopBought => 'Terbeli! Sekarang sedang dipakai.';

  @override
  String get shopNotEnough => 'Poin tidak cukup.';

  @override
  String get shopBuyError => 'Pembelian tidak bisa diselesaikan. Coba lagi.';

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
  String get skinAstronaut => 'Astronaut';

  @override
  String get skinSkeleton => 'Tengkorak';

  @override
  String get effectClowns => 'Badut';

  @override
  String get effectConfetti => 'Konfeti';

  @override
  String get effectStars => 'Bintang';

  @override
  String get effectCoins => 'Hujan koin';

  @override
  String get effectFireworks => 'Kembang api';

  @override
  String get musicVolume => 'Volume musik';

  @override
  String get soundVolume => 'Volume efek';

  @override
  String get scoreTitle => 'Poin';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count angka dipecahkan',
      zero: 'Belum ada angka yang dipecahkan',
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
      'Kamu belum memecahkan angka apa pun. Jawabanmu akan muncul di sini.';

  @override
  String get historyLoadError => 'Riwayat tidak bisa dimuat.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsAccount => 'Akun';

  @override
  String get settingsMode => 'Tampilan';

  @override
  String get modeSystem => 'Sistem';

  @override
  String get modeLight => 'Terang';

  @override
  String get modeDark => 'Gelap';

  @override
  String get settingsAccent => 'Warna aksen';

  @override
  String get accentTheme => 'Dari tema';

  @override
  String get accentCoral => 'Koral';

  @override
  String get accentSky => 'Langit';

  @override
  String get accentMint => 'Mint';

  @override
  String get accentViolet => 'Ungu';

  @override
  String get accentRose => 'Mawar';

  @override
  String get settingsFont => 'Fon teks';

  @override
  String get settingsTextSize => 'Ukuran teks';

  @override
  String get sizeSmall => 'Kecil';

  @override
  String get sizeMedium => 'Sedang';

  @override
  String get sizeLarge => 'Besar';

  @override
  String get sizeExtraLarge => 'Sangat besar';

  @override
  String get settingsPreview => 'Beginilah teks permainan terlihat.';

  @override
  String get settingsSound => 'Suara';

  @override
  String get soundTurnOn => 'Nyalakan suara';

  @override
  String get soundTurnOff => 'Matikan suara';

  @override
  String get musicTurnOn => 'Nyalakan musik';

  @override
  String get musicTurnOff => 'Matikan musik';

  @override
  String get music => 'Musik';

  @override
  String get musicHint =>
      'Lagu orisinal yang dimainkan oleh game ini sendiri. Awalnya mati.';

  @override
  String get themeToLight => 'Beralih ke mode terang';

  @override
  String get themeToDark => 'Beralih ke mode gelap';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get soundEffectsHint =>
      'Suara saat benar, salah, keping, dan melewati. Awalnya mati.';

  @override
  String settingsSignedInAs(String email) {
    return 'Masuk sebagai $email';
  }

  @override
  String get themeFelt => 'Flanel';

  @override
  String get themeCosmic => 'Kosmik';

  @override
  String get themeMinimal => 'Minimalis';

  @override
  String get levelEasy => 'Mudah';

  @override
  String get levelIntermediate => 'Menengah';

  @override
  String get levelAdvanced => 'Mahir';

  @override
  String get levelHard => 'Sulit';

  @override
  String get gameInstructions =>
      'Seret keping untuk membuat persamaan yang benar dengan 4 digit.';

  @override
  String get gameRemoveHint =>
      'Untuk membuang keping, seret keluar dari ekspresi atau ketuk dua kali.';

  @override
  String get gameEqualsHolder => 'Seret = ke dalam ekspresi';

  @override
  String get gamePreviewEmpty =>
      'Rumusnya muncul di sini saat kamu menyusunnya.';

  @override
  String get gameCheck => 'Periksa';

  @override
  String get gameClear => 'Hapus';

  @override
  String get gameSkip => 'Lewati';

  @override
  String get gameNext => 'Angka berikutnya';

  @override
  String get solvedDialogTitle => 'Benar!';

  @override
  String verdictCorrect(String value) {
    return 'Benar! Kedua sisi bernilai $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Belum: sisi kiri bernilai $left dan sisi kanan bernilai $right.';
  }

  @override
  String get solvedTitle => 'Terpecahkan!';

  @override
  String get errMissingEquals => 'Letakkan tanda = di ekspresi.';

  @override
  String get errMultipleEquals => 'Pakai satu tanda = saja.';

  @override
  String get errEmptyLeft => 'Ada yang kurang di kiri tanda =.';

  @override
  String get errEmptyRight => 'Ada yang kurang di kanan tanda =.';

  @override
  String get errDigitsMismatch =>
      'Keempat digit harus tetap pada urutan aslinya.';

  @override
  String get errOperatorNotAllowed =>
      'Operator ini tidak tersedia di level ini.';

  @override
  String get errMissingOperator =>
      'Di sini kurang operator. Digit tidak bisa digabung: 2 3 bukan 23.';

  @override
  String get errMissingOperand =>
      'Di samping operator ini kurang angka atau ekspresi.';

  @override
  String get errUnclosedGroup => 'Kelompok ini dibuka tetapi tidak ditutup.';

  @override
  String get errUnexpectedCloser =>
      'Penutup ini tidak cocok dengan pembuka mana pun.';

  @override
  String get errMisplacedFactorial =>
      'Tanda ! harus tepat setelah angka atau kelompok.';

  @override
  String get errDivisionByZero => 'Tidak bisa membagi dengan nol.';

  @override
  String get errNonIntegerDivision =>
      'Di level ini, pembagian harus menghasilkan bilangan bulat.';

  @override
  String get errNegativeSqrt => 'Bilangan negatif tidak punya akar kuadrat.';

  @override
  String get errInvalidFactorial =>
      'Faktorial hanya ada untuk bilangan bulat tidak negatif.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Faktorial terlalu besar (maksimum $max!).';
  }

  @override
  String get errUndefinedResult =>
      'Perhitungan ini tidak menghasilkan angka yang sah.';

  @override
  String get errProfessorRejected =>
      'Pemeriksa dari dosen tidak menerima hitungan ini: pakai bilangan bulat sampai 32536, pangkat dengan angka sampai 9, satu ! sekali, dan akar yang pas.';

  @override
  String get opPlus => 'Penjumlahan';

  @override
  String get opMinus => 'Pengurangan atau tanda negatif';

  @override
  String get opTimes => 'Perkalian';

  @override
  String get opDivide => 'Pembagian';

  @override
  String get opPower => 'Pangkat';

  @override
  String get opSqrt => 'Akar kuadrat';

  @override
  String get opCbrt => 'Akar pangkat tiga';

  @override
  String get opFactorial => 'Faktorial';

  @override
  String get opParenOpen => 'Buka kurung';

  @override
  String get opParenClose => 'Tutup kurung';

  @override
  String get opAbsOpen => 'Buka nilai mutlak';

  @override
  String get opAbsClose => 'Tutup nilai mutlak';

  @override
  String get opFloorOpen => 'Buka pembulatan ke bawah';

  @override
  String get opFloorClose => 'Tutup pembulatan ke bawah';

  @override
  String get opCeilOpen => 'Buka pembulatan ke atas';

  @override
  String get opCeilClose => 'Tutup pembulatan ke atas';

  @override
  String get opEquals => 'Sama dengan';

  @override
  String get loginGuest => 'Main tanpa masuk';

  @override
  String get loginGuestHint =>
      'Tanpa akun, kemajuanmu hanya tersimpan di perangkat ini.';

  @override
  String get accountTitle => 'Akun';

  @override
  String get accountButton => 'Akun';

  @override
  String get guestTitle => 'Kamu bermain sebagai tamu';

  @override
  String get guestPrompt =>
      'Masuk atau buat akun untuk menyimpan angkamu di cloud, masuk peringkat, dan belanja di toko.';

  @override
  String get guestSignIn => 'Masuk atau buat akun';

  @override
  String get shopNeedsAccount => 'Masuk dengan akun untuk belanja di toko.';

  @override
  String get close => 'Tutup';

  @override
  String get loginOr => 'atau';

  @override
  String get signOutError => 'Tidak bisa keluar. Coba lagi.';

  @override
  String get loginNoAccount => 'Belum punya akun?';

  @override
  String get loginCreateAccount => 'Buat akun';

  @override
  String get loginHasAccount => 'Sudah punya akun?';

  @override
  String get loginSignInInstead => 'Masuk';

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
  String get tutorialTitle => 'Permainan pertama';

  @override
  String tutorialStep(int step, int total) {
    return 'Langkah $step dari $total';
  }

  @override
  String get tutorialDrag =>
      'Seret operator dari palet ke celah di antara dua digit. Di sini: + di antara 1 dan 5, dan × di antara 2 dan 3.';

  @override
  String get tutorialEquals =>
      'Seret = ke tempat persamaan terbagi menjadi dua sisi: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Ketuk Periksa. Jika kedua sisi bernilai sama, kamu benar! Untuk melepas kepingan, seret keluar atau ketuk dua kali.';

  @override
  String get tutorialSkip => 'Lewati';

  @override
  String get tutorialNext => 'Berikutnya';

  @override
  String get tutorialPlay => 'Main!';

  @override
  String get tutorialBack => 'Kembali';

  @override
  String get helpShowTutorial => 'Lihat tutorial';
}
