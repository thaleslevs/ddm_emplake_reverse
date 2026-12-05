// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => '登录后即可保存你已解出的数字。';

  @override
  String get registerSubtitle => '创建账号，保存你解出的数字。';

  @override
  String get loginTeam => '制作者';

  @override
  String get signOut => '退出登录';

  @override
  String get loadingSolved => '正在加载你的数字…';

  @override
  String get solvedLoadError => '无法加载已解出的数字。新的解答仍会被保存。';

  @override
  String get navPlay => '开始';

  @override
  String get navHelp => '帮助';

  @override
  String get navSettings => '设置';

  @override
  String get helpTitle => '玩法';

  @override
  String get helpRuleGoal => '按出现顺序使用这个数的 4 个数字，组成一个成立的等式。';

  @override
  String get helpRuleDrag => '把运算符拖到数字之前、之间或之后。要移除一个块，把它拖出去或双击它。';

  @override
  String get helpRuleEquals => '= 号是一个单独的块：把它放在等式分成两边的位置。';

  @override
  String get helpRuleNoJoin => '数字不能连在一起：2 3 不是 23。两个数字之间必须有运算符。';

  @override
  String get helpRuleLevels => '难度越高，可用的运算符越少。只有“简单”允许除不尽的除法。';

  @override
  String get helpRuleSolved => '每个解出的数字都会保存在你的账号里，在该难度下不会再出现。卡住时可以点“跳过”。';

  @override
  String get helpClose => '知道了';

  @override
  String get helpRuleScore => '每解出一个数字按难度得分：简单 1、中等 2、进阶 3、困难 5。分数保存在你的账号里。';

  @override
  String get helpRuleShop => '在商店里用积分购买小丑服装和答对特效。排行榜计算你获得过的所有积分，包括已经花掉的。';

  @override
  String get navScores => '积分';

  @override
  String get navShop => '商店';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '已获得 $points 分',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '余额：$points 分',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => '积分';

  @override
  String get scoresRanking => '总排行榜';

  @override
  String get scoresMine => '我的数字';

  @override
  String rankingNickname(String name) {
    return '你的昵称：$name';
  }

  @override
  String get rankingEditNickname => '修改';

  @override
  String get rankingNote => '排行榜按每位玩家获得过的全部积分排名；在商店消费不会让任何人掉名次。';

  @override
  String get rankingLoadError => '无法加载排行榜。';

  @override
  String get rankingEmpty => '还没有人得分。来当第一名吧！';

  @override
  String get rankingYou => '你';

  @override
  String rankingPosition(int position) {
    return '第 $position 名';
  }

  @override
  String get nicknameDialogTitle => '你在排行榜上的昵称';

  @override
  String get nicknameHint => '1 到 20 个字符';

  @override
  String get shopTitle => '商店';

  @override
  String get shopSkins => '小丑服装';

  @override
  String get shopEffects => '答对特效';

  @override
  String get shopEffectsHint => '答对时屏幕上出现的效果。点“试试”看看。';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: '购买 · $price',
      zero: '免费',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '还差 $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => '使用';

  @override
  String get shopEquipped => '使用中';

  @override
  String get shopTry => '试试';

  @override
  String get shopBought => '已购买！现已使用。';

  @override
  String get shopNotEnough => '积分不足。';

  @override
  String get shopBuyError => '购买未完成，请重试。';

  @override
  String get skinClassic => '经典';

  @override
  String get skinWizard => '巫师';

  @override
  String get skinRobot => '机器人';

  @override
  String get skinPirate => '海盗';

  @override
  String get skinNinja => '忍者';

  @override
  String get skinAstronaut => '宇航员';

  @override
  String get skinSkeleton => '骷髅';

  @override
  String get effectClowns => '小丑';

  @override
  String get effectConfetti => '彩纸';

  @override
  String get effectStars => '星星';

  @override
  String get effectCoins => '金币雨';

  @override
  String get effectFireworks => '烟花';

  @override
  String get musicVolume => '音乐音量';

  @override
  String get soundVolume => '音效音量';

  @override
  String get scoreTitle => '积分';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已解出 $count 个数字',
      zero: '还没有解出的数字',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points 分',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => '你还没有解出任何数字。解出的数字会显示在这里。';

  @override
  String get historyLoadError => '无法加载历史记录。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsTheme => '主题';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsAccount => '账号';

  @override
  String get settingsMode => '外观';

  @override
  String get modeSystem => '跟随系统';

  @override
  String get modeLight => '浅色';

  @override
  String get modeDark => '深色';

  @override
  String get settingsAccent => '强调色';

  @override
  String get accentTheme => '主题默认';

  @override
  String get accentCoral => '珊瑚';

  @override
  String get accentSky => '天蓝';

  @override
  String get accentMint => '薄荷';

  @override
  String get accentViolet => '紫罗兰';

  @override
  String get accentRose => '玫瑰';

  @override
  String get settingsFont => '文字字体';

  @override
  String get settingsTextSize => '文字大小';

  @override
  String get sizeSmall => '小';

  @override
  String get sizeMedium => '中';

  @override
  String get sizeLarge => '大';

  @override
  String get sizeExtraLarge => '特大';

  @override
  String get settingsPreview => '游戏文字会是这个样子。';

  @override
  String get settingsSound => '声音';

  @override
  String get soundTurnOn => '打开声音';

  @override
  String get soundTurnOff => '关闭声音';

  @override
  String get musicTurnOn => '打开音乐';

  @override
  String get musicTurnOff => '关闭音乐';

  @override
  String get music => '音乐';

  @override
  String get musicHint => '由游戏自己演奏的原创配乐。默认关闭。';

  @override
  String get themeToLight => '切换到浅色模式';

  @override
  String get themeToDark => '切换到深色模式';

  @override
  String get soundEffects => '音效';

  @override
  String get soundEffectsHint => '答对、出错、放置块和跳过时的声音。默认关闭。';

  @override
  String settingsSignedInAs(String email) {
    return '已登录：$email';
  }

  @override
  String get themeFelt => '绒布';

  @override
  String get themeCosmic => '宇宙';

  @override
  String get themeMinimal => '极简';

  @override
  String get levelEasy => '简单';

  @override
  String get levelIntermediate => '中等';

  @override
  String get levelAdvanced => '进阶';

  @override
  String get levelHard => '困难';

  @override
  String get gameInstructions => '拖动块，用这 4 个数字组成一个成立的等式。';

  @override
  String get gameRemoveHint => '要移除一个块，把它拖出算式或双击它。';

  @override
  String get gameEqualsHolder => '把 = 拖进算式';

  @override
  String get gamePreviewEmpty => '你搭建时，公式会显示在这里。';

  @override
  String get gameCheck => '检查';

  @override
  String get gameClear => '清除';

  @override
  String get gameSkip => '跳过';

  @override
  String get gameNext => '下一个数字';

  @override
  String get solvedDialogTitle => '答对了！';

  @override
  String verdictCorrect(String value) {
    return '正确！两边都等于 $value。';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return '还不对：左边等于 $left，右边等于 $right。';
  }

  @override
  String get solvedTitle => '已解出！';

  @override
  String get errMissingEquals => '请在算式中放入 = 号。';

  @override
  String get errMultipleEquals => '只能用一个 = 号。';

  @override
  String get errEmptyLeft => '= 号左边缺少内容。';

  @override
  String get errEmptyRight => '= 号右边缺少内容。';

  @override
  String get errDigitsMismatch => '四个数字必须保持原来的顺序。';

  @override
  String get errOperatorNotAllowed => '这个难度不能用这个运算符。';

  @override
  String get errMissingOperator => '这里缺少运算符。数字不能连在一起：2 3 不是 23。';

  @override
  String get errMissingOperand => '这个运算符旁边缺少数字或算式。';

  @override
  String get errUnclosedGroup => '这个括号打开了但没有关闭。';

  @override
  String get errUnexpectedCloser => '这个右括号没有对应的左括号。';

  @override
  String get errMisplacedFactorial => '! 必须紧跟在数字或括号后面。';

  @override
  String get errDivisionByZero => '不能除以零。';

  @override
  String get errNonIntegerDivision => '这个难度下，除法结果必须是整数。';

  @override
  String get errNegativeSqrt => '负数没有平方根。';

  @override
  String get errInvalidFactorial => '只有非负整数才有阶乘。';

  @override
  String errFactorialTooLarge(int max) {
    return '阶乘太大（最大为 $max!）。';
  }

  @override
  String get errUndefinedResult => '这个计算得不到有效的数字。';

  @override
  String get errProfessorRejected =>
      '老师的判定程序不接受此算式：只能用不超过 32536 的整数、底数和指数不超过 9 的幂、每次一个 !，且开方要开得尽。';

  @override
  String get opPlus => '加法';

  @override
  String get opMinus => '减法或负号';

  @override
  String get opTimes => '乘法';

  @override
  String get opDivide => '除法';

  @override
  String get opPower => '乘方';

  @override
  String get opSqrt => '平方根';

  @override
  String get opCbrt => '立方根';

  @override
  String get opFactorial => '阶乘';

  @override
  String get opParenOpen => '左括号';

  @override
  String get opParenClose => '右括号';

  @override
  String get opAbsOpen => '左绝对值符号';

  @override
  String get opAbsClose => '右绝对值符号';

  @override
  String get opFloorOpen => '左向下取整符号';

  @override
  String get opFloorClose => '右向下取整符号';

  @override
  String get opCeilOpen => '左向上取整符号';

  @override
  String get opCeilClose => '右向上取整符号';

  @override
  String get opEquals => '等号';

  @override
  String get loginGuest => '不登录直接玩';

  @override
  String get loginGuestHint => '没有账号时，进度只保存在这台设备上。';

  @override
  String get accountTitle => '账号';

  @override
  String get accountButton => '账号';

  @override
  String get guestTitle => '你正在以访客身份游戏';

  @override
  String get guestPrompt => '登录或创建账号，即可把数字保存到云端、进入排行榜并在商店购买。';

  @override
  String get guestSignIn => '登录或创建账号';

  @override
  String get shopNeedsAccount => '请登录账号后再在商店购买。';

  @override
  String get close => '关闭';

  @override
  String get loginOr => '或';

  @override
  String get signOutError => '无法退出登录，请重试。';

  @override
  String get loginNoAccount => '还没有账号？';

  @override
  String get loginCreateAccount => '创建账号';

  @override
  String get loginHasAccount => '已有账号？';

  @override
  String get loginSignInInstead => '登录';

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
  String get tutorialTitle => '第一局';

  @override
  String tutorialStep(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get tutorialDrag =>
      '把调色板里的运算符拖到两个数字之间的空位。这里：在 1 和 5 之间放 +，在 2 和 3 之间放 ×。';

  @override
  String get tutorialEquals => '把 = 拖到等式分成左右两边的地方：1 + 5 = 2 × 3。';

  @override
  String get tutorialCheck => '点“检查”。如果两边的值相同，你就答对了！要拿掉一块，把它拖出去或双击它。';

  @override
  String get tutorialSkip => '跳过';

  @override
  String get tutorialNext => '下一步';

  @override
  String get tutorialPlay => '开始玩！';

  @override
  String get tutorialBack => '返回';

  @override
  String get helpShowTutorial => '查看教程';
}
