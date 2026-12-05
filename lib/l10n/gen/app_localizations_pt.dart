// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Emplake';

  @override
  String get loginSubtitle =>
      'Entre para guardar os números que você já resolveu.';

  @override
  String get registerSubtitle =>
      'Crie uma conta para guardar os números que você resolver.';

  @override
  String get loginTeam => 'Desenvolvido por';

  @override
  String get signOut => 'Sair';

  @override
  String get loadingSolved => 'Carregando seus números…';

  @override
  String get solvedLoadError =>
      'Não deu para carregar seus números resolvidos. Os próximos acertos continuam sendo salvos.';

  @override
  String get navPlay => 'Jogar';

  @override
  String get navHelp => 'Ajuda';

  @override
  String get navSettings => 'Configurações';

  @override
  String get helpTitle => 'Como jogar';

  @override
  String get helpRuleGoal =>
      'Monte uma igualdade verdadeira usando os 4 dígitos do número, na ordem em que aparecem.';

  @override
  String get helpRuleDrag =>
      'Arraste operadores para antes, entre ou depois dos dígitos. Para tirar uma peça, arraste-a para fora ou toque nela duas vezes.';

  @override
  String get helpRuleEquals =>
      'O sinal de = é uma peça só: coloque-o onde a igualdade se divide.';

  @override
  String get helpRuleNoJoin =>
      'Os dígitos não se juntam: 2 3 não vira 23. Entre dois dígitos sempre precisa haver um operador.';

  @override
  String get helpRuleLevels =>
      'Quanto mais difícil o nível, menos operadores. Só o Fácil aceita divisões que não dão número inteiro.';

  @override
  String get helpRuleSolved =>
      'Cada número resolvido fica salvo na sua conta e não volta a aparecer naquele nível. Se travar, use Pular.';

  @override
  String get helpClose => 'Entendi';

  @override
  String get helpRuleScore =>
      'Cada número resolvido vale pontos conforme o nível: Fácil 1, Intermediário 2, Avançado 3 e Difícil 5. A pontuação fica salva na sua conta.';

  @override
  String get helpRuleShop =>
      'Gaste pontos na Loja em skins para os palhaços e efeitos de acerto. O ranking conta todos os pontos que você já ganhou, mesmo os que gastou.';

  @override
  String get navScores => 'Placar';

  @override
  String get navShop => 'Loja';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String earnedLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '$points pontos ganhos',
      one: '1 ponto ganho',
      zero: '0 pontos ganhos',
    );
    return '$_temp0';
  }

  @override
  String balanceLabel(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Saldo: $points pontos',
      one: 'Saldo: 1 ponto',
      zero: 'Saldo: 0 pontos',
    );
    return '$_temp0';
  }

  @override
  String get scoresTitle => 'Placar';

  @override
  String get scoresRanking => 'Ranking geral';

  @override
  String get scoresMine => 'Meus números';

  @override
  String rankingNickname(String name) {
    return 'Seu apelido: $name';
  }

  @override
  String get rankingEditNickname => 'Mudar';

  @override
  String get rankingNote =>
      'O ranking usa todos os pontos que cada jogador já ganhou; gastar na loja não tira ninguém do lugar.';

  @override
  String get rankingLoadError => 'Não deu para carregar o ranking.';

  @override
  String get rankingEmpty => 'Ninguém pontuou ainda. Seja o primeiro!';

  @override
  String get rankingYou => 'você';

  @override
  String rankingPosition(int position) {
    return '$positionº';
  }

  @override
  String get nicknameDialogTitle => 'Seu apelido no ranking';

  @override
  String get nicknameHint => 'De 1 a 20 caracteres';

  @override
  String get shopTitle => 'Loja';

  @override
  String get shopSkins => 'Skins dos palhaços';

  @override
  String get shopEffects => 'Efeito de acerto';

  @override
  String get shopEffectsHint =>
      'O que aparece na tela quando você acerta. Toque em Testar para ver.';

  @override
  String shopBuy(int price) {
    String _temp0 = intl.Intl.pluralLogic(
      price,
      locale: localeName,
      other: 'Comprar · $price',
      zero: 'Grátis',
    );
    return '$_temp0';
  }

  @override
  String shopMissing(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: 'Faltam $points',
      one: 'Falta 1',
      zero: 'Faltam 0',
    );
    return '$_temp0';
  }

  @override
  String get shopEquip => 'Usar';

  @override
  String get shopEquipped => 'Em uso';

  @override
  String get shopTry => 'Testar';

  @override
  String get shopBought => 'Comprado! Já está em uso.';

  @override
  String get shopNotEnough => 'Pontos insuficientes.';

  @override
  String get shopBuyError => 'Não deu para concluir a compra. Tente de novo.';

  @override
  String get skinClassic => 'Clássico';

  @override
  String get skinWizard => 'Mago';

  @override
  String get skinRobot => 'Robô';

  @override
  String get skinPirate => 'Pirata';

  @override
  String get skinNinja => 'Ninja';

  @override
  String get skinAstronaut => 'Astronauta';

  @override
  String get skinSkeleton => 'Caveira';

  @override
  String get effectClowns => 'Palhaços';

  @override
  String get effectConfetti => 'Confete';

  @override
  String get effectStars => 'Estrelas';

  @override
  String get effectCoins => 'Chuva de moedas';

  @override
  String get effectFireworks => 'Fogos de artifício';

  @override
  String get musicVolume => 'Volume da música';

  @override
  String get soundVolume => 'Volume dos efeitos';

  @override
  String get scoreTitle => 'Pontos';

  @override
  String historySolvedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count números resolvidos',
      one: '1 número resolvido',
      zero: 'Nenhum número resolvido ainda',
    );
    return '$_temp0';
  }

  @override
  String pointsGained(int points) {
    String _temp0 = intl.Intl.pluralLogic(
      points,
      locale: localeName,
      other: '+$points pontos',
      one: '+1 ponto',
      zero: '+0 pontos',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty =>
      'Você ainda não resolveu nenhum número. Os acertos aparecem aqui.';

  @override
  String get historyLoadError => 'Não deu para carregar o histórico.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsAccount => 'Conta';

  @override
  String get settingsMode => 'Aparência';

  @override
  String get modeSystem => 'Sistema';

  @override
  String get modeLight => 'Claro';

  @override
  String get modeDark => 'Escuro';

  @override
  String get settingsAccent => 'Cor de destaque';

  @override
  String get accentTheme => 'Do tema';

  @override
  String get accentCoral => 'Coral';

  @override
  String get accentSky => 'Céu';

  @override
  String get accentMint => 'Menta';

  @override
  String get accentViolet => 'Violeta';

  @override
  String get accentRose => 'Rosa';

  @override
  String get settingsFont => 'Fonte do texto';

  @override
  String get settingsTextSize => 'Tamanho do texto';

  @override
  String get sizeSmall => 'Pequeno';

  @override
  String get sizeMedium => 'Médio';

  @override
  String get sizeLarge => 'Grande';

  @override
  String get sizeExtraLarge => 'Muito grande';

  @override
  String get settingsPreview => 'Assim fica o texto do jogo.';

  @override
  String get settingsSound => 'Som';

  @override
  String get soundTurnOn => 'Ligar o som';

  @override
  String get soundTurnOff => 'Desligar o som';

  @override
  String get musicTurnOn => 'Ligar a música';

  @override
  String get musicTurnOff => 'Desligar a música';

  @override
  String get music => 'Música';

  @override
  String get musicHint =>
      'Trilha original, tocada pelo próprio jogo. Começa desligada.';

  @override
  String get themeToLight => 'Mudar para o modo claro';

  @override
  String get themeToDark => 'Mudar para o modo escuro';

  @override
  String get soundEffects => 'Efeitos sonoros';

  @override
  String get soundEffectsHint =>
      'Sons de acerto, erro, peças e pular. Começa desligado.';

  @override
  String settingsSignedInAs(String email) {
    return 'Conectado como $email';
  }

  @override
  String get themeFelt => 'Feltro';

  @override
  String get themeCosmic => 'Cósmico';

  @override
  String get themeMinimal => 'Minimalista';

  @override
  String get levelEasy => 'Fácil';

  @override
  String get levelIntermediate => 'Intermediário';

  @override
  String get levelAdvanced => 'Avançado';

  @override
  String get levelHard => 'Difícil';

  @override
  String get gameInstructions =>
      'Arraste as peças para formar uma igualdade verdadeira com os 4 dígitos.';

  @override
  String get gameRemoveHint =>
      'Para remover uma peça, arraste-a para fora da expressão ou toque nela duas vezes.';

  @override
  String get gameEqualsHolder => 'Arraste o = para a expressão';

  @override
  String get gamePreviewEmpty => 'A fórmula aparece aqui enquanto você monta.';

  @override
  String get gameCheck => 'Verificar';

  @override
  String get gameClear => 'Limpar';

  @override
  String get gameSkip => 'Pular';

  @override
  String get gameNext => 'Próximo número';

  @override
  String get solvedDialogTitle => 'Acertou!';

  @override
  String verdictCorrect(String value) {
    return 'Correto! Os dois lados valem $value.';
  }

  @override
  String verdictIncorrect(String left, String right) {
    return 'Ainda não: a esquerda vale $left e a direita vale $right.';
  }

  @override
  String get solvedTitle => 'Resolvido!';

  @override
  String get errMissingEquals => 'Coloque o sinal de = na expressão.';

  @override
  String get errMultipleEquals => 'Use apenas um sinal de =.';

  @override
  String get errEmptyLeft => 'Falta uma expressão à esquerda do =.';

  @override
  String get errEmptyRight => 'Falta uma expressão à direita do =.';

  @override
  String get errDigitsMismatch =>
      'Os quatro dígitos precisam continuar na ordem original.';

  @override
  String get errOperatorNotAllowed =>
      'Este operador não está disponível neste nível.';

  @override
  String get errMissingOperator =>
      'Falta um operador aqui. Os dígitos não se juntam: 2 3 não vira 23.';

  @override
  String get errMissingOperand =>
      'Falta um número ou expressão perto deste operador.';

  @override
  String get errUnclosedGroup => 'Este grupo foi aberto e não foi fechado.';

  @override
  String get errUnexpectedCloser =>
      'Este fechamento não combina com nenhuma abertura.';

  @override
  String get errMisplacedFactorial =>
      'O ! precisa vir logo depois de um número ou grupo.';

  @override
  String get errDivisionByZero => 'Não dá para dividir por zero.';

  @override
  String get errNonIntegerDivision =>
      'Neste nível, as divisões precisam dar um número inteiro.';

  @override
  String get errNegativeSqrt => 'Não existe raiz quadrada de número negativo.';

  @override
  String get errInvalidFactorial =>
      'O fatorial só existe para inteiros não negativos.';

  @override
  String errFactorialTooLarge(int max) {
    return 'Fatorial grande demais (o máximo é $max!).';
  }

  @override
  String get errUndefinedResult =>
      'Esta conta não resulta em um número válido.';

  @override
  String get errProfessorRejected =>
      'O juiz do professor não aceita esta conta: use inteiros até 32536, potências com números até 9, um ! de cada vez e raízes exatas.';

  @override
  String get opPlus => 'Soma';

  @override
  String get opMinus => 'Subtração ou sinal negativo';

  @override
  String get opTimes => 'Multiplicação';

  @override
  String get opDivide => 'Divisão';

  @override
  String get opPower => 'Potência';

  @override
  String get opSqrt => 'Raiz quadrada';

  @override
  String get opCbrt => 'Raiz cúbica';

  @override
  String get opFactorial => 'Fatorial';

  @override
  String get opParenOpen => 'Abre parêntese';

  @override
  String get opParenClose => 'Fecha parêntese';

  @override
  String get opAbsOpen => 'Abre módulo';

  @override
  String get opAbsClose => 'Fecha módulo';

  @override
  String get opFloorOpen => 'Abre piso (arredonda para baixo)';

  @override
  String get opFloorClose => 'Fecha piso';

  @override
  String get opCeilOpen => 'Abre teto (arredonda para cima)';

  @override
  String get opCeilClose => 'Fecha teto';

  @override
  String get opEquals => 'Igual';

  @override
  String get loginGuest => 'Jogar sem entrar';

  @override
  String get loginGuestHint =>
      'Sem conta, seu progresso fica só neste aparelho.';

  @override
  String get accountTitle => 'Conta';

  @override
  String get accountButton => 'Conta';

  @override
  String get guestTitle => 'Você está jogando como visitante';

  @override
  String get guestPrompt =>
      'Entre ou crie uma conta para salvar seus números na nuvem, entrar no ranking e comprar na loja.';

  @override
  String get guestSignIn => 'Entrar ou criar conta';

  @override
  String get shopNeedsAccount => 'Entre com uma conta para comprar na loja.';

  @override
  String get close => 'Fechar';

  @override
  String get loginOr => 'ou';

  @override
  String get signOutError => 'Não deu para sair da conta. Tente de novo.';

  @override
  String get loginNoAccount => 'Não tem uma conta?';

  @override
  String get loginCreateAccount => 'Criar conta';

  @override
  String get loginHasAccount => 'Já tem uma conta?';

  @override
  String get loginSignInInstead => 'Entrar';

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
  String get tutorialTitle => 'Primeira partida';

  @override
  String tutorialStep(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get tutorialDrag =>
      'Arraste um operador da paleta para o espaço entre dois dígitos. Aqui: + entre 1 e 5, e × entre 2 e 3.';

  @override
  String get tutorialEquals =>
      'Arraste o = para onde a igualdade se divide em dois lados: 1 + 5 = 2 × 3.';

  @override
  String get tutorialCheck =>
      'Toque em Verificar. Se os dois lados derem o mesmo valor, você acertou! Para tirar uma peça, arraste-a para fora ou toque nela duas vezes.';

  @override
  String get tutorialSkip => 'Pular';

  @override
  String get tutorialNext => 'Próximo';

  @override
  String get tutorialPlay => 'Jogar!';

  @override
  String get tutorialBack => 'Voltar';

  @override
  String get helpShowTutorial => 'Ver tutorial';
}
