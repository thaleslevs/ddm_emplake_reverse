// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Connecte-toi pour garder les nombres que tu as déjà résolus.';

  @override
  String get registerSubtitle =>
      'Crée un compte pour garder les nombres que tu résous.';

  @override
  String get loginTeam => 'Réalisé par';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get loadingSolved => 'Chargement de tes nombres…';

  @override
  String get solvedLoadError =>
      'Impossible de charger tes nombres résolus. Les prochaines réussites seront quand même enregistrées.';

  @override
  String get navPlay => 'Jouer';

  @override
  String get navHelp => 'Aide';

  @override
  String get navSettings => 'Réglages';

  @override
  String get helpTitle => 'Comment jouer';

  @override
  String get helpRuleGoal =>
      'Forme une égalité vraie avec les 4 chiffres du nombre, dans l\'ordre où ils apparaissent.';

  @override
  String get helpRuleDrag =>
      'Fais glisser des opérateurs avant, entre ou après les chiffres. Pour retirer une pièce, fais-la glisser dehors ou touche-la deux fois.';

  @override
  String get helpRuleEquals =>
      'Le signe = est une seule pièce : place-le là où l\'égalité se sépare.';

  @override
  String get helpRuleNoJoin =>
      'Les chiffres ne se collent pas : 2 3 ne fait pas 23. Il faut toujours un opérateur entre deux chiffres.';

  @override
  String get helpRuleLevels =>
      'Plus le niveau est difficile, moins il y a d\'opérateurs. Seul Facile accepte les divisions qui ne tombent pas juste.';

  @override
  String get helpRuleSolved =>
      'Chaque nombre résolu est enregistré sur ton compte et ne revient plus à ce niveau. Si tu bloques, utilise Passer.';

  @override
  String get helpClose => 'Compris';

  @override
  String get helpRuleScore =>
      'Chaque nombre résolu rapporte des points selon le niveau : Facile 1, Intermédiaire 2, Avancé 3 et Difficile 5. Ton score est enregistré sur ton compte.';

  @override
  String get helpRuleShop =>
      'Dépense tes points dans la Boutique pour des costumes de clowns et des effets de victoire. Le classement compte tous les points gagnés, même ceux dépensés.';

  @override
  String get navScores => 'Scores';

  @override
  String get navShop => 'Boutique';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points points gagnés',
      one: '$points point gagné',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Solde : $points points',
      one: 'Solde : $points point',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Scores';

  @override
  String get scoresRanking => 'Classement général';

  @override
  String get scoresMine => 'Mes nombres';

  @override
  String rankingNickname(String name) {
    return 'Ton pseudo : $name';
  }

  @override
  String get rankingEditNickname => 'Changer';

  @override
  String get rankingNote =>
      'Le classement compte tous les points gagnés par chaque joueur ; dépenser à la boutique ne fait reculer personne.';

  @override
  String get rankingLoadError => 'Impossible de charger le classement.';

  @override
  String get rankingEmpty => 'Personne n\'a encore marqué. Sois le premier !';

  @override
  String get rankingYou => 'toi';

  @override
  String rankingPosition(int position) {
    return '${position}e';
  }

  @override
  String get nicknameDialogTitle => 'Ton pseudo dans le classement';

  @override
  String get nicknameHint => 'De 1 à 20 caractères';

  @override
  String get shopTitle => 'Boutique';

  @override
  String get shopSkins => 'Costumes des clowns';

  @override
  String get shopEffects => 'Effet de victoire';

  @override
  String get shopEffectsHint =>
      'Ce qui apparaît à l\'écran quand tu réussis. Touche Essayer pour le voir.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Acheter · $price',
      zero: 'Gratuit',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Il manque $points',
      one: 'Il manque $points',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Utiliser';

  @override
  String get shopEquipped => 'Utilisé';

  @override
  String get shopTry => 'Essayer';

  @override
  String get shopBought => 'Acheté ! Il est déjà utilisé.';

  @override
  String get shopNotEnough => 'Pas assez de points.';

  @override
  String get shopBuyError => 'Impossible de terminer l\'achat. Réessaie.';

  @override
  String get skinClassic => 'Classique';

  @override
  String get skinWizard => 'Magicien';

  @override
  String get skinRobot => 'Robot';

  @override
  String get skinPirate => 'Pirate';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronaute';

  @override
  String get skinSkeleton => 'Squelette';

  @override
  String get effectClowns => 'Clowns';

  @override
  String get effectConfetti => 'Confettis';

  @override
  String get effectStars => 'Étoiles';

  @override
  String get effectCoins => 'Pluie de pièces';

  @override
  String get effectFireworks => 'Feu d\'artifice';

  @override
  String get musicVolume => 'Volume de la musique';

  @override
  String get soundVolume => 'Volume des effets';

  @override
  String get scoreTitle => 'Points';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nombres résolus',
      one: '$count nombre résolu',
      zero: 'Aucun nombre résolu pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points points',
      one: '+$points point',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Tu n\'as encore résolu aucun nombre. Tes réussites apparaissent ici.';

  @override
  String get historyLoadError => 'Impossible de charger l\'historique.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsAccount => 'Compte';

  @override
  String get settingsMode => 'Apparence';

  @override
  String get modeSystem => 'Système';

  @override
  String get modeLight => 'Clair';

  @override
  String get modeDark => 'Sombre';

  @override
  String get settingsAccent => 'Couleur d\'accent';

  @override
  String get accentTheme => 'Du thème';

  @override
  String get accentCoral => 'Corail';

  @override
  String get accentSky => 'Ciel';

  @override
  String get accentMint => 'Menthe';

  @override
  String get accentViolet => 'Violet';

  @override
  String get accentRose => 'Rose';

  @override
  String get settingsFont => 'Police du texte';

  @override
  String get settingsTextSize => 'Taille du texte';

  @override
  String get sizeSmall => 'Petite';

  @override
  String get sizeMedium => 'Moyenne';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Très grande';

  @override
  String get settingsPreview => 'Voici à quoi ressemble le texte du jeu.';

  @override
  String get settingsSound => 'Son';

  @override
  String get soundTurnOn => 'Activer le son';

  @override
  String get soundTurnOff => 'Couper le son';

  @override
  String get musicTurnOn => 'Activer la musique';

  @override
  String get musicTurnOff => 'Couper la musique';

  @override
  String get music => 'Musique';

  @override
  String get musicHint =>
      'Bande originale, jouée par le jeu lui-même. Désactivée au départ.';

  @override
  String get themeToLight => 'Passer en mode clair';

  @override
  String get themeToDark => 'Passer en mode sombre';

  @override
  String get soundEffects => 'Effets sonores';

  @override
  String get soundEffectsHint =>
      'Sons de réussite, d\'erreur, des pièces et pour passer. Désactivés au départ.';

  @override
  String settingsSignedInAs(String email) {
    return 'Connecté en tant que $email';
  }

  @override
  String get themeFelt => 'Feutre';

  @override
  String get themeCosmic => 'Cosmique';

  @override
  String get themeMinimal => 'Minimaliste';

  @override
  String get levelEasy => 'Facile';

  @override
  String get levelIntermediate => 'Intermédiaire';

  @override
  String get levelAdvanced => 'Avancé';

  @override
  String get levelHard => 'Difficile';

  @override
  String get gameInstructions =>
      'Fais glisser les pièces pour former une égalité vraie avec les 4 chiffres.';

  @override
  String get gameRemoveHint =>
      'Pour retirer une pièce, fais-la glisser hors de l\'expression ou touche-la deux fois.';

  @override
  String get gameEqualsHolder => 'Fais glisser le = dans l\'expression';

  @override
  String get gamePreviewEmpty =>
      'La formule apparaît ici pendant que tu la construis.';

  @override
  String get gameCheck => 'Vérifier';

  @override
  String get gameClear => 'Effacer';

  @override
  String get gameSkip => 'Passer';

  @override
  String get gameNext => 'Nombre suivant';

  @override
  String get solvedDialogTitle => 'Bravo !';

  @override
  String verdictCorrect(String value) {
    return 'Correct ! Les deux côtés valent $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Pas encore : le côté gauche vaut $left et le côté droit vaut $right.';
  }

  @override
  String get solvedTitle => 'Résolu !';

  @override
  String get errMissingEquals => 'Place le signe = dans l\'expression.';

  @override
  String get errMultipleEquals => 'Utilise un seul signe =.';

  @override
  String get errEmptyLeft => 'Il manque quelque chose à gauche du =.';

  @override
  String get errEmptyRight => 'Il manque quelque chose à droite du =.';

  @override
  String get errDigitsMismatch =>
      'Les quatre chiffres doivent rester dans leur ordre d\'origine.';

  @override
  String get errOperatorNotAllowed =>
      'Cet opérateur n\'est pas disponible à ce niveau.';

  @override
  String get errMissingOperator =>
      'Il manque un opérateur ici. Les chiffres ne se collent pas : 2 3 ne fait pas 23.';

  @override
  String get errMissingOperand =>
      'Il manque un nombre ou une expression à côté de cet opérateur.';

  @override
  String get errUnclosedGroup => 'Ce groupe a été ouvert mais jamais fermé.';

  @override
  String get errUnexpectedCloser =>
      'Cette fermeture ne correspond à aucune ouverture.';

  @override
  String get errMisplacedFactorial =>
      'Le ! doit venir juste après un nombre ou un groupe.';

  @override
  String get errDivisionByZero => 'On ne peut pas diviser par zéro.';

  @override
  String get errNonIntegerDivision =>
      'À ce niveau, les divisions doivent donner un nombre entier.';

  @override
  String get errNegativeSqrt =>
      'Les nombres négatifs n\'ont pas de racine carrée.';

  @override
  String get errInvalidFactorial =>
      'La factorielle n\'existe que pour les entiers positifs ou nuls.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Factorielle trop grande (le maximum est $max!).';
  }

  @override
  String get errUndefinedResult => 'Ce calcul ne donne pas un nombre valide.';

  @override
  String get errProfessorRejected =>
      'Le correcteur du professeur refuse ce calcul : entiers jusqu\'à 32536, puissances avec des nombres jusqu\'à 9, un seul ! à la fois et racines exactes.';

  @override
  String get opPlus => 'Addition';

  @override
  String get opMinus => 'Soustraction ou signe négatif';

  @override
  String get opTimes => 'Multiplication';

  @override
  String get opDivide => 'Division';

  @override
  String get opPower => 'Puissance';

  @override
  String get opSqrt => 'Racine carrée';

  @override
  String get opCbrt => 'Racine cubique';

  @override
  String get opFactorial => 'Factorielle';

  @override
  String get opParenOpen => 'Ouvrir la parenthèse';

  @override
  String get opParenClose => 'Fermer la parenthèse';

  @override
  String get opAbsOpen => 'Ouvrir la valeur absolue';

  @override
  String get opAbsClose => 'Fermer la valeur absolue';

  @override
  String get opFloorOpen => 'Ouvrir la partie entière (arrondi vers le bas)';

  @override
  String get opFloorClose => 'Fermer la partie entière';

  @override
  String get opCeilOpen => 'Ouvrir le plafond (arrondi vers le haut)';

  @override
  String get opCeilClose => 'Fermer le plafond';

  @override
  String get opEquals => 'Égal';

  @override
  String get loginGuest => 'Jouer sans se connecter';

  @override
  String get loginGuestHint =>
      'Sans compte, ta progression reste uniquement sur cet appareil.';

  @override
  String get accountTitle => 'Compte';

  @override
  String get accountButton => 'Compte';

  @override
  String get guestTitle => 'Tu joues en tant qu\'invité';

  @override
  String get guestPrompt =>
      'Connecte-toi ou crée un compte pour garder tes nombres dans le cloud, entrer dans le classement et acheter dans la boutique.';

  @override
  String get guestSignIn => 'Se connecter ou créer un compte';

  @override
  String get shopNeedsAccount =>
      'Connecte-toi avec un compte pour acheter dans la boutique.';

  @override
  String get close => 'Fermer';

  @override
  String get loginOr => 'ou';

  @override
  String get signOutError => 'Impossible de se déconnecter. Réessaie.';

  @override
  String get loginNoAccount => 'Pas encore de compte ?';

  @override
  String get loginCreateAccount => 'Créer un compte';

  @override
  String get loginHasAccount => 'Tu as déjà un compte ?';

  @override
  String get loginSignInInstead => 'Se connecter';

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
  String get tutorialTitle => 'Première partie';

  @override
  String tutorialStep(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get tutorialDrag =>
      'Fais glisser un opérateur de la palette dans l\'espace entre deux chiffres. Ici : + entre 1 et 5, et × entre 2 et 3.';

  @override
  String get tutorialEquals =>
      'Fais glisser le = là où l\'égalité se sépare en deux côtés : 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Touche Vérifier. Si les deux côtés ont la même valeur, c\'est gagné ! Pour retirer une pièce, fais-la glisser dehors ou touche-la deux fois.';

  @override
  String get tutorialSkip => 'Passer';

  @override
  String get tutorialNext => 'Suivant';

  @override
  String get tutorialPlay => 'Jouer !';

  @override
  String get tutorialBack => 'Retour';

  @override
  String get helpShowTutorial => 'Voir le tutoriel';
}
