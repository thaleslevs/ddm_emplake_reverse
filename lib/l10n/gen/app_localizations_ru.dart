// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle => 'Войди, чтобы сохранять решённые числа.';

  @override
  String get registerSubtitle =>
      'Создай аккаунт, чтобы сохранять числа, которые решишь.';

  @override
  String get loginTeam => 'Авторы';

  @override
  String get signOut => 'Выйти';

  @override
  String get loadingSolved => 'Загружаем твои числа…';

  @override
  String get solvedLoadError =>
      'Не удалось загрузить решённые числа. Новые решения всё равно сохранятся.';

  @override
  String get navPlay => 'Играть';

  @override
  String get navHelp => 'Помощь';

  @override
  String get navSettings => 'Настройки';

  @override
  String get helpTitle => 'Как играть';

  @override
  String get helpRuleGoal =>
      'Составь верное равенство из 4 цифр числа в том порядке, в котором они стоят.';

  @override
  String get helpRuleDrag =>
      'Перетаскивай операторы перед цифрами, между ними или после них. Чтобы убрать фишку, вытащи её наружу или дважды коснись её.';

  @override
  String get helpRuleEquals =>
      'Знак = — одна фишка: поставь её туда, где равенство делится на две части.';

  @override
  String get helpRuleNoJoin =>
      'Цифры не склеиваются: 2 3 — это не 23. Между двумя цифрами всегда должен быть оператор.';

  @override
  String get helpRuleLevels =>
      'Чем сложнее уровень, тем меньше операторов. Только на Лёгком можно делить с остатком.';

  @override
  String get helpRuleSolved =>
      'Каждое решённое число сохраняется в аккаунте и больше не выпадает на этом уровне. Если застрял, нажми «Пропустить».';

  @override
  String get helpClose => 'Понятно';

  @override
  String get helpRuleScore =>
      'Каждое решённое число приносит очки по уровню: Лёгкий 1, Средний 2, Продвинутый 3 и Сложный 5. Счёт сохраняется в аккаунте.';

  @override
  String get helpRuleShop =>
      'Трать очки в Магазине на костюмы клоунов и эффекты победы. Рейтинг учитывает все заработанные очки, даже потраченные.';

  @override
  String get navScores => 'Очки';

  @override
  String get navShop => 'Магазин';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Заработано $points очка',
      many: 'Заработано $points очков',
      few: 'Заработано $points очка',
      one: 'Заработано $points очко',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Баланс: $points очка',
      many: 'Баланс: $points очков',
      few: 'Баланс: $points очка',
      one: 'Баланс: $points очко',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Очки';

  @override
  String get scoresRanking => 'Общий рейтинг';

  @override
  String get scoresMine => 'Мои числа';

  @override
  String rankingNickname(String name) {
    return 'Твой ник: $name';
  }

  @override
  String get rankingEditNickname => 'Изменить';

  @override
  String get rankingNote =>
      'Рейтинг учитывает все очки, которые игрок когда-либо заработал; покупки в магазине ни у кого не отнимают место.';

  @override
  String get rankingLoadError => 'Не удалось загрузить рейтинг.';

  @override
  String get rankingEmpty => 'Пока никто не набрал очков. Будь первым!';

  @override
  String get rankingYou => 'ты';

  @override
  String rankingPosition(int position) {
    return '$position-е';
  }

  @override
  String get nicknameDialogTitle => 'Твой ник в рейтинге';

  @override
  String get nicknameHint => 'От 1 до 20 символов';

  @override
  String get shopTitle => 'Магазин';

  @override
  String get shopSkins => 'Костюмы клоунов';

  @override
  String get shopEffects => 'Эффект победы';

  @override
  String get shopEffectsHint =>
      'Что появляется на экране, когда ты решаешь число. Нажми «Попробовать», чтобы увидеть.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Купить · $price',
      zero: 'Бесплатно',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Не хватает $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Надеть';

  @override
  String get shopEquipped => 'Используется';

  @override
  String get shopTry => 'Попробовать';

  @override
  String get shopBought => 'Куплено! Уже используется.';

  @override
  String get shopNotEnough => 'Недостаточно очков.';

  @override
  String get shopBuyError => 'Не удалось завершить покупку. Попробуй ещё раз.';

  @override
  String get skinClassic => 'Классика';

  @override
  String get skinWizard => 'Волшебник';

  @override
  String get skinRobot => 'Робот';

  @override
  String get skinPirate => 'Пират';

  @override
  String get skinNinja => 'Ниндзя';

  @override
  String get skinAstronaut => 'Космонавт';

  @override
  String get skinSkeleton => 'Скелет';

  @override
  String get effectClowns => 'Клоуны';

  @override
  String get effectConfetti => 'Конфетти';

  @override
  String get effectStars => 'Звёзды';

  @override
  String get effectCoins => 'Дождь из монет';

  @override
  String get effectFireworks => 'Фейерверк';

  @override
  String get musicVolume => 'Громкость музыки';

  @override
  String get soundVolume => 'Громкость эффектов';

  @override
  String get scoreTitle => 'Очки';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Решено $count числа',
      many: 'Решено $count чисел',
      few: 'Решено $count числа',
      one: 'Решено $count число',
      zero: 'Пока нет решённых чисел',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points очка',
      many: '+$points очков',
      few: '+$points очка',
      one: '+$points очко',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Ты ещё не решил ни одного числа. Здесь появятся твои решения.';

  @override
  String get historyLoadError => 'Не удалось загрузить историю.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsAccount => 'Аккаунт';

  @override
  String get settingsMode => 'Оформление';

  @override
  String get modeSystem => 'Как в системе';

  @override
  String get modeLight => 'Светлое';

  @override
  String get modeDark => 'Тёмное';

  @override
  String get settingsAccent => 'Акцентный цвет';

  @override
  String get accentTheme => 'Из темы';

  @override
  String get accentCoral => 'Коралловый';

  @override
  String get accentSky => 'Небесный';

  @override
  String get accentMint => 'Мятный';

  @override
  String get accentViolet => 'Фиолетовый';

  @override
  String get accentRose => 'Розовый';

  @override
  String get settingsFont => 'Шрифт текста';

  @override
  String get settingsTextSize => 'Размер текста';

  @override
  String get sizeSmall => 'Маленький';

  @override
  String get sizeMedium => 'Средний';

  @override
  String get sizeLarge => 'Большой';

  @override
  String get sizeExtraLarge => 'Очень большой';

  @override
  String get settingsPreview => 'Так выглядит текст игры.';

  @override
  String get settingsSound => 'Звук';

  @override
  String get soundTurnOn => 'Включить звук';

  @override
  String get soundTurnOff => 'Выключить звук';

  @override
  String get musicTurnOn => 'Включить музыку';

  @override
  String get musicTurnOff => 'Выключить музыку';

  @override
  String get music => 'Музыка';

  @override
  String get musicHint =>
      'Оригинальный саундтрек, который играет сама игра. По умолчанию выключен.';

  @override
  String get themeToLight => 'Перейти на светлую тему';

  @override
  String get themeToDark => 'Перейти на тёмную тему';

  @override
  String get soundEffects => 'Звуковые эффекты';

  @override
  String get soundEffectsHint =>
      'Звуки решения, ошибки, фишек и пропуска. По умолчанию выключены.';

  @override
  String settingsSignedInAs(String email) {
    return 'Вход выполнен: $email';
  }

  @override
  String get themeFelt => 'Сукно';

  @override
  String get themeCosmic => 'Космос';

  @override
  String get themeMinimal => 'Минимализм';

  @override
  String get levelEasy => 'Лёгкий';

  @override
  String get levelIntermediate => 'Средний';

  @override
  String get levelAdvanced => 'Продвинутый';

  @override
  String get levelHard => 'Сложный';

  @override
  String get gameInstructions =>
      'Перетаскивай фишки, чтобы составить верное равенство из 4 цифр.';

  @override
  String get gameRemoveHint =>
      'Чтобы убрать фишку, вытащи её из выражения или дважды коснись её.';

  @override
  String get gameEqualsHolder => 'Перетащи = в выражение';

  @override
  String get gamePreviewEmpty =>
      'Здесь появится формула, пока ты её собираешь.';

  @override
  String get gameCheck => 'Проверить';

  @override
  String get gameClear => 'Очистить';

  @override
  String get gameSkip => 'Пропустить';

  @override
  String get gameNext => 'Следующее число';

  @override
  String get solvedDialogTitle => 'Верно!';

  @override
  String verdictCorrect(String value) {
    return 'Правильно! Обе части равны $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Пока нет: левая часть равна $left, а правая — $right.';
  }

  @override
  String get solvedTitle => 'Решено!';

  @override
  String get errMissingEquals => 'Поставь знак = в выражение.';

  @override
  String get errMultipleEquals => 'Используй только один знак =.';

  @override
  String get errEmptyLeft => 'Слева от = чего-то не хватает.';

  @override
  String get errEmptyRight => 'Справа от = чего-то не хватает.';

  @override
  String get errDigitsMismatch =>
      'Четыре цифры должны остаться в исходном порядке.';

  @override
  String get errOperatorNotAllowed =>
      'Этот оператор недоступен на этом уровне.';

  @override
  String get errMissingOperator =>
      'Здесь не хватает оператора. Цифры не склеиваются: 2 3 — это не 23.';

  @override
  String get errMissingOperand =>
      'Рядом с этим оператором не хватает числа или выражения.';

  @override
  String get errUnclosedGroup => 'Эта группа открыта, но не закрыта.';

  @override
  String get errUnexpectedCloser =>
      'Эта закрывающая фишка не подходит ни к одной открывающей.';

  @override
  String get errMisplacedFactorial =>
      'Знак ! должен стоять сразу после числа или группы.';

  @override
  String get errDivisionByZero => 'На ноль делить нельзя.';

  @override
  String get errNonIntegerDivision =>
      'На этом уровне деление должно давать целое число.';

  @override
  String get errNegativeSqrt => 'У отрицательных чисел нет квадратного корня.';

  @override
  String get errInvalidFactorial =>
      'Факториал существует только для неотрицательных целых чисел.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Слишком большой факториал (максимум $max!).';
  }

  @override
  String get errUndefinedResult => 'Это вычисление не даёт допустимого числа.';

  @override
  String get errProfessorRejected =>
      'Проверка преподавателя это не принимает: целые числа до 32536, степени с числами до 9, по одному ! и точные корни.';

  @override
  String get opPlus => 'Сложение';

  @override
  String get opMinus => 'Вычитание или знак минус';

  @override
  String get opTimes => 'Умножение';

  @override
  String get opDivide => 'Деление';

  @override
  String get opPower => 'Степень';

  @override
  String get opSqrt => 'Квадратный корень';

  @override
  String get opCbrt => 'Кубический корень';

  @override
  String get opFactorial => 'Факториал';

  @override
  String get opParenOpen => 'Открыть скобку';

  @override
  String get opParenClose => 'Закрыть скобку';

  @override
  String get opAbsOpen => 'Открыть модуль';

  @override
  String get opAbsClose => 'Закрыть модуль';

  @override
  String get opFloorOpen => 'Открыть округление вниз';

  @override
  String get opFloorClose => 'Закрыть округление вниз';

  @override
  String get opCeilOpen => 'Открыть округление вверх';

  @override
  String get opCeilClose => 'Закрыть округление вверх';

  @override
  String get opEquals => 'Равно';

  @override
  String get loginGuest => 'Играть без входа';

  @override
  String get loginGuestHint =>
      'Без аккаунта прогресс хранится только на этом устройстве.';

  @override
  String get accountTitle => 'Аккаунт';

  @override
  String get accountButton => 'Аккаунт';

  @override
  String get guestTitle => 'Ты играешь как гость';

  @override
  String get guestPrompt =>
      'Войди или создай аккаунт, чтобы хранить числа в облаке, попасть в рейтинг и покупать в магазине.';

  @override
  String get guestSignIn => 'Войти или создать аккаунт';

  @override
  String get shopNeedsAccount => 'Войди в аккаунт, чтобы покупать в магазине.';

  @override
  String get close => 'Закрыть';

  @override
  String get loginOr => 'или';

  @override
  String get signOutError => 'Не удалось выйти. Попробуй ещё раз.';

  @override
  String get loginNoAccount => 'Нет аккаунта?';

  @override
  String get loginCreateAccount => 'Создать аккаунт';

  @override
  String get loginHasAccount => 'Уже есть аккаунт?';

  @override
  String get loginSignInInstead => 'Войти';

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
  String get tutorialTitle => 'Первая игра';

  @override
  String tutorialStep(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get tutorialDrag =>
      'Перетащите оператор с палитры в промежуток между двумя цифрами. Здесь: + между 1 и 5 и × между 2 и 3.';

  @override
  String get tutorialEquals =>
      'Перетащите = туда, где равенство делится на две части: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Нажмите «Проверить». Если обе части равны, вы угадали! Чтобы убрать фишку, вытащите её наружу или коснитесь её дважды.';

  @override
  String get tutorialSkip => 'Пропустить';

  @override
  String get tutorialNext => 'Далее';

  @override
  String get tutorialPlay => 'Играть!';

  @override
  String get tutorialBack => 'Назад';

  @override
  String get helpShowTutorial => 'Показать обучение';
}
