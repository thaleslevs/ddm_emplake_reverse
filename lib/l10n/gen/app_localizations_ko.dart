// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => '로그인하면 푼 숫자를 저장할 수 있어요.';

  @override
  String get registerSubtitle => '계정을 만들어 푼 숫자를 저장하세요.';

  @override
  String get loginTeam => '만든 사람';

  @override
  String get signOut => '로그아웃';

  @override
  String get loadingSolved => '숫자를 불러오는 중…';

  @override
  String get solvedLoadError => '푼 숫자를 불러오지 못했어요. 새로 푼 숫자는 계속 저장돼요.';

  @override
  String get navPlay => '플레이';

  @override
  String get navHelp => '도움말';

  @override
  String get navSettings => '설정';

  @override
  String get helpTitle => '게임 방법';

  @override
  String get helpRuleGoal => '숫자의 네 자리를 나온 순서대로 써서 참인 등식을 만드세요.';

  @override
  String get helpRuleDrag =>
      '연산자를 자리 앞, 사이, 뒤로 끌어다 놓으세요. 조각을 빼려면 밖으로 끌어내거나 두 번 탭하세요.';

  @override
  String get helpRuleEquals => '= 기호는 조각 하나예요. 등식이 양쪽으로 나뉘는 곳에 놓으세요.';

  @override
  String get helpRuleNoJoin =>
      '자리는 붙지 않아요. 2 3은 23이 아니에요. 두 자리 사이에는 항상 연산자가 있어야 해요.';

  @override
  String get helpRuleLevels =>
      '어려운 단계일수록 연산자가 적어요. 나누어떨어지지 않는 나눗셈은 쉬움 단계에서만 돼요.';

  @override
  String get helpRuleSolved =>
      '푼 숫자는 계정에 저장되고 그 단계에서는 다시 나오지 않아요. 막히면 건너뛰기를 쓰세요.';

  @override
  String get helpClose => '알겠어요';

  @override
  String get helpRuleScore =>
      '푼 숫자는 단계별로 점수가 있어요: 쉬움 1, 보통 2, 고급 3, 어려움 5. 점수는 계정에 저장돼요.';

  @override
  String get helpRuleShop =>
      '상점에서 포인트로 광대 의상과 정답 효과를 사세요. 랭킹은 쓴 포인트까지 포함해 지금까지 얻은 모든 포인트로 정해져요.';

  @override
  String get navScores => '점수';

  @override
  String get navShop => '상점';

  @override
  String get cancel => '취소';

  @override
  String get save => '저장';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points점 획득',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '잔액: $points점',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => '점수';

  @override
  String get scoresRanking => '전체 랭킹';

  @override
  String get scoresMine => '내 숫자';

  @override
  String rankingNickname(String name) {
    return '내 닉네임: $name';
  }

  @override
  String get rankingEditNickname => '변경';

  @override
  String get rankingNote =>
      '랭킹은 각 플레이어가 지금까지 얻은 모든 포인트로 정해져요. 상점에서 써도 순위는 내려가지 않아요.';

  @override
  String get rankingLoadError => '랭킹을 불러오지 못했어요.';

  @override
  String get rankingEmpty => '아직 아무도 점수를 얻지 못했어요. 첫 번째가 되어 보세요!';

  @override
  String get rankingYou => '나';

  @override
  String rankingPosition(int position) {
    return '$position위';
  }

  @override
  String get nicknameDialogTitle => '랭킹 닉네임';

  @override
  String get nicknameHint => '1~20자';

  @override
  String get shopTitle => '상점';

  @override
  String get shopSkins => '광대 의상';

  @override
  String get shopEffects => '정답 효과';

  @override
  String get shopEffectsHint => '숫자를 맞혔을 때 화면에 나오는 효과예요. 체험을 눌러 보세요.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: '구매 · $price',
      zero: '무료',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points 부족',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => '사용';

  @override
  String get shopEquipped => '사용 중';

  @override
  String get shopTry => '체험';

  @override
  String get shopBought => '구매 완료! 지금 사용 중이에요.';

  @override
  String get shopNotEnough => '포인트가 부족해요.';

  @override
  String get shopBuyError => '구매를 마치지 못했어요. 다시 시도하세요.';

  @override
  String get skinClassic => '클래식';

  @override
  String get skinWizard => '마법사';

  @override
  String get skinRobot => '로봇';

  @override
  String get skinPirate => '해적';

  @override
  String get skinNinja => '닌자';

  @override
  String get skinAstronaut => '우주비행사';

  @override
  String get skinSkeleton => '해골';

  @override
  String get effectClowns => '광대';

  @override
  String get effectConfetti => '색종이';

  @override
  String get effectStars => '별';

  @override
  String get effectCoins => '동전 비';

  @override
  String get effectFireworks => '불꽃놀이';

  @override
  String get musicVolume => '음악 음량';

  @override
  String get soundVolume => '효과음 음량';

  @override
  String get scoreTitle => '점수';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '숫자 $count개를 풀었어요',
      zero: '아직 푼 숫자가 없어요',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points점',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => '아직 푼 숫자가 없어요. 푼 숫자는 여기에 나와요.';

  @override
  String get historyLoadError => '기록을 불러오지 못했어요.';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsTheme => '테마';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsAccount => '계정';

  @override
  String get settingsMode => '화면 모드';

  @override
  String get modeSystem => '시스템';

  @override
  String get modeLight => '라이트';

  @override
  String get modeDark => '다크';

  @override
  String get settingsAccent => '강조 색';

  @override
  String get accentTheme => '테마 색';

  @override
  String get accentCoral => '코랄';

  @override
  String get accentSky => '하늘';

  @override
  String get accentMint => '민트';

  @override
  String get accentViolet => '바이올렛';

  @override
  String get accentRose => '로즈';

  @override
  String get settingsFont => '글꼴';

  @override
  String get settingsTextSize => '글자 크기';

  @override
  String get sizeSmall => '작게';

  @override
  String get sizeMedium => '보통';

  @override
  String get sizeLarge => '크게';

  @override
  String get sizeExtraLarge => '아주 크게';

  @override
  String get settingsPreview => '게임 글자는 이렇게 보여요.';

  @override
  String get settingsSound => '소리';

  @override
  String get soundTurnOn => '소리 켜기';

  @override
  String get soundTurnOff => '소리 끄기';

  @override
  String get musicTurnOn => '음악 켜기';

  @override
  String get musicTurnOff => '음악 끄기';

  @override
  String get music => '음악';

  @override
  String get musicHint => '게임이 직접 연주하는 오리지널 음악이에요. 처음에는 꺼져 있어요.';

  @override
  String get themeToLight => '라이트 모드로 전환';

  @override
  String get themeToDark => '다크 모드로 전환';

  @override
  String get soundEffects => '효과음';

  @override
  String get soundEffectsHint => '정답, 오답, 조각, 건너뛰기 소리예요. 처음에는 꺼져 있어요.';

  @override
  String settingsSignedInAs(String email) {
    return '$email(으)로 로그인됨';
  }

  @override
  String get themeFelt => '펠트';

  @override
  String get themeCosmic => '우주';

  @override
  String get themeMinimal => '미니멀';

  @override
  String get levelEasy => '쉬움';

  @override
  String get levelIntermediate => '보통';

  @override
  String get levelAdvanced => '고급';

  @override
  String get levelHard => '어려움';

  @override
  String get gameInstructions => '조각을 끌어서 네 자리로 참인 등식을 만드세요.';

  @override
  String get gameRemoveHint => '조각을 빼려면 식 밖으로 끌어내거나 두 번 탭하세요.';

  @override
  String get gameEqualsHolder => '= 기호를 식으로 끌어오세요';

  @override
  String get gamePreviewEmpty => '식을 만들면 여기에 수식이 나와요.';

  @override
  String get gameCheck => '확인';

  @override
  String get gameClear => '지우기';

  @override
  String get gameSkip => '건너뛰기';

  @override
  String get gameNext => '다음 숫자';

  @override
  String get solvedDialogTitle => '정답!';

  @override
  String verdictCorrect(String value) {
    return '정답이에요! 양쪽 모두 $value예요.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return '아직 아니에요: 왼쪽은 $left, 오른쪽은 $right예요.';
  }

  @override
  String get solvedTitle => '풀었어요!';

  @override
  String get errMissingEquals => '식에 = 기호를 놓으세요.';

  @override
  String get errMultipleEquals => '= 기호는 하나만 쓰세요.';

  @override
  String get errEmptyLeft => '= 왼쪽에 뭔가 빠졌어요.';

  @override
  String get errEmptyRight => '= 오른쪽에 뭔가 빠졌어요.';

  @override
  String get errDigitsMismatch => '네 자리는 원래 순서를 지켜야 해요.';

  @override
  String get errOperatorNotAllowed => '이 단계에서는 이 연산자를 쓸 수 없어요.';

  @override
  String get errMissingOperator => '여기에 연산자가 빠졌어요. 자리는 붙지 않아요: 2 3은 23이 아니에요.';

  @override
  String get errMissingOperand => '이 연산자 옆에 숫자나 식이 빠졌어요.';

  @override
  String get errUnclosedGroup => '이 괄호는 열렸지만 닫히지 않았어요.';

  @override
  String get errUnexpectedCloser => '이 닫는 괄호와 맞는 여는 괄호가 없어요.';

  @override
  String get errMisplacedFactorial => '! 는 숫자나 괄호 바로 뒤에 와야 해요.';

  @override
  String get errDivisionByZero => '0으로 나눌 수 없어요.';

  @override
  String get errNonIntegerDivision => '이 단계에서는 나눗셈 결과가 정수여야 해요.';

  @override
  String get errNegativeSqrt => '음수에는 제곱근이 없어요.';

  @override
  String get errInvalidFactorial => '팩토리얼은 0 이상의 정수에만 있어요.';

  @override
  String errFactorialTooLarge(int max) {
    return '팩토리얼이 너무 커요(최대 $max!).';
  }

  @override
  String get errUndefinedResult => '이 계산은 올바른 수가 나오지 않아요.';

  @override
  String get errProfessorRejected =>
      '교수님의 채점기가 이 식을 받아들이지 않습니다: 32536 이하의 정수, 9 이하 수의 거듭제곱, 한 번에 ! 하나, 나누어떨어지는 근만 쓰세요.';

  @override
  String get opPlus => '덧셈';

  @override
  String get opMinus => '뺄셈 또는 음수 기호';

  @override
  String get opTimes => '곱셈';

  @override
  String get opDivide => '나눗셈';

  @override
  String get opPower => '거듭제곱';

  @override
  String get opSqrt => '제곱근';

  @override
  String get opCbrt => '세제곱근';

  @override
  String get opFactorial => '팩토리얼';

  @override
  String get opParenOpen => '여는 괄호';

  @override
  String get opParenClose => '닫는 괄호';

  @override
  String get opAbsOpen => '절댓값 열기';

  @override
  String get opAbsClose => '절댓값 닫기';

  @override
  String get opFloorOpen => '내림 열기';

  @override
  String get opFloorClose => '내림 닫기';

  @override
  String get opCeilOpen => '올림 열기';

  @override
  String get opCeilClose => '올림 닫기';

  @override
  String get opEquals => '등호';

  @override
  String get loginGuest => '로그인 없이 플레이';

  @override
  String get loginGuestHint => '계정이 없으면 진행 상황은 이 기기에만 남아요.';

  @override
  String get accountTitle => '계정';

  @override
  String get accountButton => '계정';

  @override
  String get guestTitle => '게스트로 플레이 중이에요';

  @override
  String get guestPrompt =>
      '로그인하거나 계정을 만들면 숫자를 클라우드에 저장하고, 랭킹에 오르고, 상점에서 살 수 있어요.';

  @override
  String get guestSignIn => '로그인 또는 계정 만들기';

  @override
  String get shopNeedsAccount => '상점에서 사려면 계정으로 로그인하세요.';

  @override
  String get close => '닫기';

  @override
  String get loginOr => '또는';

  @override
  String get signOutError => '로그아웃하지 못했어요. 다시 시도하세요.';

  @override
  String get loginNoAccount => '계정이 없나요?';

  @override
  String get loginCreateAccount => '계정 만들기';

  @override
  String get loginHasAccount => '이미 계정이 있나요?';

  @override
  String get loginSignInInstead => '로그인';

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
  String get tutorialTitle => '첫 게임';

  @override
  String tutorialStep(int step, int total) {
    return '$total단계 중 $step단계';
  }

  @override
  String get tutorialDrag =>
      '팔레트의 연산자를 두 숫자 사이의 빈칸으로 끌어다 놓으세요. 여기서는 1과 5 사이에 +, 2와 3 사이에 ×.';

  @override
  String get tutorialEquals => '= 를 등식이 양쪽으로 나뉘는 곳으로 끌어다 놓으세요: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      '확인을 누르세요. 양쪽 값이 같으면 정답! 조각을 빼려면 밖으로 끌어내거나 두 번 탭하세요.';

  @override
  String get tutorialSkip => '건너뛰기';

  @override
  String get tutorialNext => '다음';

  @override
  String get tutorialPlay => '시작!';

  @override
  String get tutorialBack => '뒤로';

  @override
  String get helpShowTutorial => '튜토리얼 보기';
}
