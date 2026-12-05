// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'ログインすると、解いた数字を保存できます。';

  @override
  String get registerSubtitle => 'アカウントを作成して、解いた数字を保存しましょう。';

  @override
  String get loginTeam => '制作';

  @override
  String get signOut => 'ログアウト';

  @override
  String get loadingSolved => '数字を読み込み中…';

  @override
  String get solvedLoadError => '解いた数字を読み込めませんでした。新しい正解は保存されます。';

  @override
  String get navPlay => 'プレイ';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navSettings => '設定';

  @override
  String get helpTitle => '遊び方';

  @override
  String get helpRuleGoal => '数字の4つの桁を、並んでいる順番のまま使って、正しい等式を作ります。';

  @override
  String get helpRuleDrag =>
      '演算子を桁の前・間・後ろにドラッグします。ピースを外すには、外にドラッグするかダブルタップします。';

  @override
  String get helpRuleEquals => '= は1つのピースです。等式が左右に分かれる場所に置きます。';

  @override
  String get helpRuleNoJoin => '桁はつながりません。2 3 は 23 ではありません。2つの桁の間には必ず演算子が必要です。';

  @override
  String get helpRuleLevels => '難しいレベルほど使える演算子が減ります。割り切れない割り算は「かんたん」でだけ使えます。';

  @override
  String get helpRuleSolved =>
      '解いた数字はアカウントに保存され、そのレベルでは二度と出ません。行き詰まったら「スキップ」を使いましょう。';

  @override
  String get helpClose => 'わかった';

  @override
  String get helpRuleScore =>
      '解いた数字はレベルごとに得点になります：かんたん 1、ふつう 2、上級 3、むずかしい 5。得点はアカウントに保存されます。';

  @override
  String get helpRuleShop =>
      'ショップでポイントを使って、ピエロの衣装や正解エフェクトを買えます。ランキングは使ったポイントも含めた、これまでの全獲得ポイントで決まります。';

  @override
  String get navScores => 'スコア';

  @override
  String get navShop => 'ショップ';

  @override
  String get cancel => 'キャンセル';

  @override
  String get save => '保存';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '獲得 $points ポイント',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '残高：$points ポイント',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'スコア';

  @override
  String get scoresRanking => '総合ランキング';

  @override
  String get scoresMine => '自分の数字';

  @override
  String rankingNickname(String name) {
    return 'ニックネーム：$name';
  }

  @override
  String get rankingEditNickname => '変更';

  @override
  String get rankingNote =>
      'ランキングは各プレイヤーがこれまでに獲得した全ポイントで決まります。ショップで使っても順位は下がりません。';

  @override
  String get rankingLoadError => 'ランキングを読み込めませんでした。';

  @override
  String get rankingEmpty => 'まだ誰も得点していません。一番乗りしよう！';

  @override
  String get rankingYou => 'あなた';

  @override
  String rankingPosition(int position) {
    return '$position位';
  }

  @override
  String get nicknameDialogTitle => 'ランキングのニックネーム';

  @override
  String get nicknameHint => '1〜20文字';

  @override
  String get shopTitle => 'ショップ';

  @override
  String get shopSkins => 'ピエロの衣装';

  @override
  String get shopEffects => '正解エフェクト';

  @override
  String get shopEffectsHint => '正解したときに画面に出る演出です。「試す」をタップして見てみましょう。';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: '購入 · $price',
      zero: '無料',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'あと $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => '使う';

  @override
  String get shopEquipped => '使用中';

  @override
  String get shopTry => '試す';

  @override
  String get shopBought => '購入しました！使用中です。';

  @override
  String get shopNotEnough => 'ポイントが足りません。';

  @override
  String get shopBuyError => '購入できませんでした。もう一度お試しください。';

  @override
  String get skinClassic => 'クラシック';

  @override
  String get skinWizard => '魔法使い';

  @override
  String get skinRobot => 'ロボット';

  @override
  String get skinPirate => '海賊';

  @override
  String get skinNinja => '忍者';

  @override
  String get skinAstronaut => '宇宙飛行士';

  @override
  String get skinSkeleton => 'ガイコツ';

  @override
  String get effectClowns => 'ピエロ';

  @override
  String get effectConfetti => '紙吹雪';

  @override
  String get effectStars => '星';

  @override
  String get effectCoins => 'コインの雨';

  @override
  String get effectFireworks => '花火';

  @override
  String get musicVolume => '音楽の音量';

  @override
  String get soundVolume => '効果音の音量';

  @override
  String get scoreTitle => 'スコア';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個の数字を解きました',
      zero: 'まだ解いた数字はありません',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points ポイント',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'まだ数字を解いていません。解いた数字はここに表示されます。';

  @override
  String get historyLoadError => '履歴を読み込めませんでした。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsAccount => 'アカウント';

  @override
  String get settingsMode => '外観';

  @override
  String get modeSystem => 'システム';

  @override
  String get modeLight => 'ライト';

  @override
  String get modeDark => 'ダーク';

  @override
  String get settingsAccent => 'アクセントカラー';

  @override
  String get accentTheme => 'テーマの色';

  @override
  String get accentCoral => 'コーラル';

  @override
  String get accentSky => 'スカイ';

  @override
  String get accentMint => 'ミント';

  @override
  String get accentViolet => 'バイオレット';

  @override
  String get accentRose => 'ローズ';

  @override
  String get settingsFont => '文字のフォント';

  @override
  String get settingsTextSize => '文字の大きさ';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '大';

  @override
  String get sizeExtraLarge => '特大';

  @override
  String get settingsPreview => 'ゲームの文字はこのように表示されます。';

  @override
  String get settingsSound => 'サウンド';

  @override
  String get soundTurnOn => 'サウンドをオン';

  @override
  String get soundTurnOff => 'サウンドをオフ';

  @override
  String get musicTurnOn => '音楽をオン';

  @override
  String get musicTurnOff => '音楽をオフ';

  @override
  String get music => '音楽';

  @override
  String get musicHint => 'ゲーム自身が演奏するオリジナル曲。最初はオフです。';

  @override
  String get themeToLight => 'ライトモードに切り替え';

  @override
  String get themeToDark => 'ダークモードに切り替え';

  @override
  String get soundEffects => '効果音';

  @override
  String get soundEffectsHint => '正解・ミス・ピース・スキップの音。最初はオフです。';

  @override
  String settingsSignedInAs(String email) {
    return '$email でログイン中';
  }

  @override
  String get themeFelt => 'フェルト';

  @override
  String get themeCosmic => 'コズミック';

  @override
  String get themeMinimal => 'ミニマル';

  @override
  String get levelEasy => 'かんたん';

  @override
  String get levelIntermediate => 'ふつう';

  @override
  String get levelAdvanced => '上級';

  @override
  String get levelHard => 'むずかしい';

  @override
  String get gameInstructions => 'ピースをドラッグして、4つの桁で正しい等式を作りましょう。';

  @override
  String get gameRemoveHint => 'ピースを外すには、式の外にドラッグするかダブルタップします。';

  @override
  String get gameEqualsHolder => '= を式にドラッグ';

  @override
  String get gamePreviewEmpty => '組み立てると、ここに数式が表示されます。';

  @override
  String get gameCheck => 'チェック';

  @override
  String get gameClear => 'クリア';

  @override
  String get gameSkip => 'スキップ';

  @override
  String get gameNext => '次の数字';

  @override
  String get solvedDialogTitle => '正解！';

  @override
  String verdictCorrect(String value) {
    return '正解！両辺とも $value です。';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'まだです：左辺は $left、右辺は $right です。';
  }

  @override
  String get solvedTitle => '解けました！';

  @override
  String get errMissingEquals => '式に = を置いてください。';

  @override
  String get errMultipleEquals => '= は1つだけ使ってください。';

  @override
  String get errEmptyLeft => '= の左側に何か足りません。';

  @override
  String get errEmptyRight => '= の右側に何か足りません。';

  @override
  String get errDigitsMismatch => '4つの桁は元の順番のままにしてください。';

  @override
  String get errOperatorNotAllowed => 'この演算子はこのレベルでは使えません。';

  @override
  String get errMissingOperator => 'ここに演算子が足りません。桁はつながりません：2 3 は 23 ではありません。';

  @override
  String get errMissingOperand => 'この演算子の隣に数字か式が足りません。';

  @override
  String get errUnclosedGroup => 'このかっこは開いたまま閉じられていません。';

  @override
  String get errUnexpectedCloser => 'この閉じかっこに対応する開きかっこがありません。';

  @override
  String get errMisplacedFactorial => '! は数字かかっこのすぐ後ろに置いてください。';

  @override
  String get errDivisionByZero => '0 で割ることはできません。';

  @override
  String get errNonIntegerDivision => 'このレベルでは、割り算の答えは整数でなければなりません。';

  @override
  String get errNegativeSqrt => '負の数には平方根がありません。';

  @override
  String get errInvalidFactorial => '階乗は0以上の整数にしかありません。';

  @override
  String errFactorialTooLarge(int max) {
    return '階乗が大きすぎます（最大は $max!）。';
  }

  @override
  String get errUndefinedResult => 'この計算は有効な数になりません。';

  @override
  String get errProfessorRejected =>
      '先生の判定プログラムはこの式を受け付けません：32536 までの整数、9 までの数のべき乗、! は一度に 1 つ、割り切れる根だけを使ってください。';

  @override
  String get opPlus => '足し算';

  @override
  String get opMinus => '引き算またはマイナス記号';

  @override
  String get opTimes => 'かけ算';

  @override
  String get opDivide => '割り算';

  @override
  String get opPower => '累乗';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFactorial => '階乗';

  @override
  String get opParenOpen => '開きかっこ';

  @override
  String get opParenClose => '閉じかっこ';

  @override
  String get opAbsOpen => '絶対値を開く';

  @override
  String get opAbsClose => '絶対値を閉じる';

  @override
  String get opFloorOpen => '切り捨てを開く';

  @override
  String get opFloorClose => '切り捨てを閉じる';

  @override
  String get opCeilOpen => '切り上げを開く';

  @override
  String get opCeilClose => '切り上げを閉じる';

  @override
  String get opEquals => 'イコール';

  @override
  String get loginGuest => 'ログインせずに遊ぶ';

  @override
  String get loginGuestHint => 'アカウントがない場合、進行状況はこの端末にだけ保存されます。';

  @override
  String get accountTitle => 'アカウント';

  @override
  String get accountButton => 'アカウント';

  @override
  String get guestTitle => 'ゲストとしてプレイ中';

  @override
  String get guestPrompt =>
      'ログインまたはアカウントを作成すると、数字をクラウドに保存し、ランキングに参加し、ショップで買い物ができます。';

  @override
  String get guestSignIn => 'ログインまたはアカウント作成';

  @override
  String get shopNeedsAccount => 'ショップで買うにはアカウントでログインしてください。';

  @override
  String get close => '閉じる';

  @override
  String get loginOr => 'または';

  @override
  String get signOutError => 'ログアウトできませんでした。もう一度お試しください。';

  @override
  String get loginNoAccount => 'アカウントをお持ちでないですか？';

  @override
  String get loginCreateAccount => 'アカウント作成';

  @override
  String get loginHasAccount => 'アカウントをお持ちですか？';

  @override
  String get loginSignInInstead => 'ログイン';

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
  String get tutorialTitle => 'はじめての1問';

  @override
  String tutorialStep(int step, int total) {
    return 'ステップ $step / $total';
  }

  @override
  String get tutorialDrag =>
      'パレットの演算子を2つの数字の間にドラッグします。ここでは 1 と 5 の間に +、2 と 3 の間に × を置きます。';

  @override
  String get tutorialEquals => '= を式が左右に分かれる場所にドラッグします：1 + 5 = 2 × 3。';

  @override
  String get tutorialCheck =>
      '「チェック」をタップ。両辺が同じ値なら正解！ピースを外すには、外へドラッグするかダブルタップします。';

  @override
  String get tutorialSkip => 'スキップ';

  @override
  String get tutorialNext => '次へ';

  @override
  String get tutorialPlay => 'プレイ！';

  @override
  String get tutorialBack => '戻る';

  @override
  String get helpShowTutorial => 'チュートリアルを見る';
}
