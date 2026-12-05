// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Sign in to keep track of the numbers you\'ve solved.';

  @override
  String get registerSubtitle =>
      'Create an account to keep track of the numbers you solve.';

  @override
  String get loginTeam => 'Made by';

  @override
  String get signOut => 'Sign out';

  @override
  String get loadingSolved => 'Loading your numbers…';

  @override
  String get solvedLoadError =>
      'Couldn\'t load your solved numbers. New solves will still be saved.';

  @override
  String get navPlay => 'Play';

  @override
  String get navHelp => 'Help';

  @override
  String get navSettings => 'Settings';

  @override
  String get helpTitle => 'How to play';

  @override
  String get helpRuleGoal =>
      'Build a true equality using the 4 digits of the number, in the order they appear.';

  @override
  String get helpRuleDrag =>
      'Drag operators before, between or after the digits. To remove a piece, drag it out or double-tap it.';

  @override
  String get helpRuleEquals =>
      'The = sign is a single piece: place it where the equality splits.';

  @override
  String get helpRuleNoJoin =>
      'Digits don\'t join: 2 3 is not 23. There must always be an operator between two digits.';

  @override
  String get helpRuleLevels =>
      'The harder the level, the fewer the operators. Only Easy accepts divisions that don\'t give a whole number.';

  @override
  String get helpRuleSolved =>
      'Every number you solve is saved to your account and won\'t show up again at that level. If you get stuck, use Skip.';

  @override
  String get helpClose => 'Got it';

  @override
  String get helpRuleScore =>
      'Every solved number is worth points by level: Easy 1, Intermediate 2, Advanced 3 and Hard 5. Your score is saved to your account.';

  @override
  String get helpRuleShop =>
      'Spend points in the Shop on clown skins and win effects. The ranking counts every point you have ever earned, even the ones you spent.';

  @override
  String get navScores => 'Scores';

  @override
  String get navShop => 'Shop';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points earned',
      one: '1 point earned',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Balance: $points points',
      one: 'Balance: 1 point',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Scores';

  @override
  String get scoresRanking => 'Global ranking';

  @override
  String get scoresMine => 'My numbers';

  @override
  String rankingNickname(String name) {
    return 'Your nickname: $name';
  }

  @override
  String get rankingEditNickname => 'Change';

  @override
  String get rankingNote =>
      'The ranking uses every point each player has ever earned; spending in the shop doesn\'t drop anyone.';

  @override
  String get rankingLoadError => 'Couldn\'t load the ranking.';

  @override
  String get rankingEmpty => 'Nobody has scored yet. Be the first!';

  @override
  String get rankingYou => 'you';

  @override
  String rankingPosition(int position) {
    return '#$position';
  }

  @override
  String get nicknameDialogTitle => 'Your ranking nickname';

  @override
  String get nicknameHint => '1 to 20 characters';

  @override
  String get shopTitle => 'Shop';

  @override
  String get shopSkins => 'Clown skins';

  @override
  String get shopEffects => 'Win effect';

  @override
  String get shopEffectsHint =>
      'What shows up on screen when you solve a number. Tap Try to see it.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Buy · $price',
      zero: 'Free',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points more needed',
      one: '1 more needed',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Use';

  @override
  String get shopEquipped => 'In use';

  @override
  String get shopTry => 'Try';

  @override
  String get shopBought => 'Bought! It\'s now in use.';

  @override
  String get shopNotEnough => 'Not enough points.';

  @override
  String get shopBuyError => 'Couldn\'t complete the purchase. Try again.';

  @override
  String get skinClassic => 'Classic';

  @override
  String get skinWizard => 'Wizard';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Pirate';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronaut';

  @override
  String get skinSkeleton => 'Skeleton';

  @override
  String get effectClowns => 'Clowns';

  @override
  String get effectConfetti => 'Confetti';

  @override
  String get effectStars => 'Stars';

  @override
  String get effectCoins => 'Coin rain';

  @override
  String get effectFireworks => 'Fireworks';

  @override
  String get musicVolume => 'Music volume';

  @override
  String get soundVolume => 'Effects volume';

  @override
  String get scoreTitle => 'Score';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count numbers solved',
      one: '1 number solved',
      zero: 'No numbers solved yet',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points points',
      one: '+1 point',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'You haven\'t solved any number yet. Your solves show up here.';

  @override
  String get historyLoadError => 'Couldn\'t load your history.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAccount => 'Account';

  @override
  String get settingsMode => 'Appearance';

  @override
  String get modeSystem => 'System';

  @override
  String get modeLight => 'Light';

  @override
  String get modeDark => 'Dark';

  @override
  String get settingsAccent => 'Accent color';

  @override
  String get accentTheme => 'Theme\'s';

  @override
  String get accentCoral => 'Coral';

  @override
  String get accentSky => 'Sky';

  @override
  String get accentMint => 'Mint';

  @override
  String get accentViolet => 'Violet';

  @override
  String get accentRose => 'Rose';

  @override
  String get settingsFont => 'Text font';

  @override
  String get settingsTextSize => 'Text size';

  @override
  String get sizeSmall => 'Small';

  @override
  String get sizeMedium => 'Medium';

  @override
  String get sizeLarge => 'Large';

  @override
  String get sizeExtraLarge => 'Extra large';

  @override
  String get settingsPreview => 'This is how the game text looks.';

  @override
  String get settingsSound => 'Sound';

  @override
  String get soundTurnOn => 'Turn sound on';

  @override
  String get soundTurnOff => 'Turn sound off';

  @override
  String get musicTurnOn => 'Turn music on';

  @override
  String get musicTurnOff => 'Turn music off';

  @override
  String get music => 'Music';

  @override
  String get musicHint =>
      'Original soundtrack, played by the game itself. Off by default.';

  @override
  String get themeToLight => 'Switch to light mode';

  @override
  String get themeToDark => 'Switch to dark mode';

  @override
  String get soundEffects => 'Sound effects';

  @override
  String get soundEffectsHint =>
      'Sounds for solving, mistakes, pieces and skipping. Off by default.';

  @override
  String settingsSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get themeFelt => 'Felt';

  @override
  String get themeCosmic => 'Cosmic';

  @override
  String get themeMinimal => 'Minimal';

  @override
  String get levelEasy => 'Easy';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String get levelHard => 'Hard';

  @override
  String get gameInstructions =>
      'Drag the pieces to build a true equality with the 4 digits.';

  @override
  String get gameRemoveHint =>
      'To remove a piece, drag it out of the expression or double-tap it.';

  @override
  String get gameEqualsHolder => 'Drag the = into the expression';

  @override
  String get gamePreviewEmpty => 'The formula shows up here as you build it.';

  @override
  String get gameCheck => 'Check';

  @override
  String get gameClear => 'Clear';

  @override
  String get gameSkip => 'Skip';

  @override
  String get gameNext => 'Next number';

  @override
  String get solvedDialogTitle => 'You got it!';

  @override
  String verdictCorrect(String value) {
    return 'Correct! Both sides equal $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Not yet: the left side is $left and the right side is $right.';
  }

  @override
  String get solvedTitle => 'Solved!';

  @override
  String get errMissingEquals => 'Place the = sign in the expression.';

  @override
  String get errMultipleEquals => 'Use only one = sign.';

  @override
  String get errEmptyLeft => 'Something is missing on the left of the =.';

  @override
  String get errEmptyRight => 'Something is missing on the right of the =.';

  @override
  String get errDigitsMismatch =>
      'The four digits must stay in their original order.';

  @override
  String get errOperatorNotAllowed =>
      'This operator is not available at this level.';

  @override
  String get errMissingOperator =>
      'An operator is missing here. Digits don\'t join: 2 3 is not 23.';

  @override
  String get errMissingOperand =>
      'A number or expression is missing next to this operator.';

  @override
  String get errUnclosedGroup => 'This group was opened but never closed.';

  @override
  String get errUnexpectedCloser =>
      'This closing piece doesn\'t match any opening.';

  @override
  String get errMisplacedFactorial =>
      'The ! must come right after a number or group.';

  @override
  String get errDivisionByZero => 'You can\'t divide by zero.';

  @override
  String get errNonIntegerDivision =>
      'At this level, divisions must result in a whole number.';

  @override
  String get errNegativeSqrt => 'Negative numbers have no square root.';

  @override
  String get errInvalidFactorial =>
      'Factorial only exists for non-negative integers.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Factorial too large (the maximum is $max!).';
  }

  @override
  String get errUndefinedResult =>
      'This calculation doesn\'t produce a valid number.';

  @override
  String get errProfessorRejected =>
      'The professor\'s checker doesn\'t accept this: use whole numbers up to 32536, powers with numbers up to 9, one ! at a time and exact roots.';

  @override
  String get opPlus => 'Addition';

  @override
  String get opMinus => 'Subtraction or negative sign';

  @override
  String get opTimes => 'Multiplication';

  @override
  String get opDivide => 'Division';

  @override
  String get opPower => 'Power';

  @override
  String get opSqrt => 'Square root';

  @override
  String get opCbrt => 'Cube root';

  @override
  String get opFactorial => 'Factorial';

  @override
  String get opParenOpen => 'Open parenthesis';

  @override
  String get opParenClose => 'Close parenthesis';

  @override
  String get opAbsOpen => 'Open absolute value';

  @override
  String get opAbsClose => 'Close absolute value';

  @override
  String get opFloorOpen => 'Open floor (round down)';

  @override
  String get opFloorClose => 'Close floor';

  @override
  String get opCeilOpen => 'Open ceiling (round up)';

  @override
  String get opCeilClose => 'Close ceiling';

  @override
  String get opEquals => 'Equals';

  @override
  String get loginGuest => 'Play without signing in';

  @override
  String get loginGuestHint =>
      'Without an account, your progress stays on this device only.';

  @override
  String get accountTitle => 'Account';

  @override
  String get accountButton => 'Account';

  @override
  String get guestTitle => 'You\'re playing as a guest';

  @override
  String get guestPrompt =>
      'Sign in or create an account to save your numbers in the cloud, join the ranking and buy in the shop.';

  @override
  String get guestSignIn => 'Sign in or create account';

  @override
  String get shopNeedsAccount => 'Sign in with an account to buy in the shop.';

  @override
  String get close => 'Close';

  @override
  String get loginOr => 'or';

  @override
  String get signOutError => 'Couldn\'t sign out. Try again.';

  @override
  String get loginNoAccount => 'Don\'t have an account?';

  @override
  String get loginCreateAccount => 'Create account';

  @override
  String get loginHasAccount => 'Already have an account?';

  @override
  String get loginSignInInstead => 'Sign in';

  @override
  String get fuiSignIn => 'Sign in';

  @override
  String get fuiRegister => 'Register';

  @override
  String get fuiEmail => 'Email';

  @override
  String get fuiPassword => 'Password';

  @override
  String get fuiConfirmPassword => 'Confirm password';

  @override
  String get fuiForgotPassword => 'Forgot password?';

  @override
  String get fuiForgotPasswordTitle => 'Forgot password';

  @override
  String get fuiForgotPasswordHint =>
      'Enter your email and we\'ll send you a link to reset your password.';

  @override
  String get fuiResetPassword => 'Reset password';

  @override
  String get fuiGoBack => 'Go back';

  @override
  String get fuiResetEmailSent =>
      'We sent you an email with a link to reset your password. Check your inbox.';

  @override
  String get fuiSignInWithGoogle => 'Sign in with Google';

  @override
  String get fuiEmailRequired => 'Email is required';

  @override
  String get fuiEmailInvalid => 'This is not a valid email';

  @override
  String get fuiPasswordRequired => 'Password is required';

  @override
  String get fuiConfirmPasswordRequired => 'Please confirm your password';

  @override
  String get fuiPasswordsDontMatch => 'Passwords don\'t match';

  @override
  String get fuiWrongPassword =>
      'Wrong password, or the account has no password';

  @override
  String get fuiUserNotFound => 'There is no account with this email';

  @override
  String get fuiEmailTaken => 'An account with this email already exists';

  @override
  String get fuiWeakPassword => 'The password must have at least 6 characters';

  @override
  String get fuiUnknownError => 'Something went wrong. Try again.';

  @override
  String get tutorialTitle => 'First game';

  @override
  String tutorialStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get tutorialDrag =>
      'Drag an operator from the palette into the space between two digits. Here: + between 1 and 5, and × between 2 and 3.';

  @override
  String get tutorialEquals =>
      'Drag the = to where the equation splits into two sides: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Tap Check. If both sides have the same value, you got it! To remove a piece, drag it out or double-tap it.';

  @override
  String get tutorialSkip => 'Skip';

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialPlay => 'Play!';

  @override
  String get tutorialBack => 'Back';

  @override
  String get helpShowTutorial => 'Show tutorial';
}
