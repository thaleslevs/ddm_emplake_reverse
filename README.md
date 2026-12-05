# Emplake

Jogo de igualdades com 4 dígitos, feito em Flutter Web para a disciplina de Desenvolvimento para Dispositivos Móveis.

**Grupo:** Caio Monteiro Arraes e Thales Leonardo Euler Vieira de Sousa

**Jogar online:** https://emplake-ddm-6ab5b.web.app

**Código:** https://github.com/thaleslevs/ddm_emplake_reverse (branch `main`)

## Como jogar

Arraste operadores para antes, entre ou depois dos 4 dígitos do número, sem mudar a ordem deles, até formar uma igualdade verdadeira. O `=` é uma peça só. Quanto mais difícil o nível, menos operadores estão disponíveis:

| Nível | Operadores | Pontos |
| --- | --- | --- |
| Fácil | `+ − × ÷ ( )`, `√ ∛ ! ^`, módulo, piso e teto; aceita divisão que não dá inteiro | 1 |
| Intermediário | `+ − × ÷ ( )`, `√ ∛ ! ^` e módulo | 2 |
| Avançado | `+ − × ÷ ( )`, `√ !` e módulo | 3 |
| Difícil | `+ − × ÷ ( )` e módulo | 5 |

Fora do Fácil, toda divisão precisa dar um número inteiro.

A fórmula aparece em LaTeX logo abaixo da expressão, com a divisão escrita como `n/m`. Os números resolvidos ficam salvos na conta e não voltam a ser sorteados; o sorteio só escolhe números que têm solução.

## O que o trabalho pede e onde está

- **Login** (`lib/features/auth/`): `firebase_ui_auth` com e-mail/senha e Google, nomes do grupo e botão de bandeira que abre a lista de idiomas.
- **Jogar sem login:** o botão "Jogar sem entrar" deixa jogar como visitante; os acertos e pontos ficam só no aparelho (`SharedPreferences`). Placar e Loja pedem para entrar.
- **Conta:** o ícone no canto superior direito mostra o e-mail e o botão Sair (ou, para o visitante, o convite para entrar).
- **Idiomas** (`lib/l10n/`, `lib/core/l10n/app_languages.dart`): 23 idiomas com o pacote de internacionalização do Flutter (`gen-l10n` + `intl`): árabe, bengali, mandarim, alemão, inglês, filipino, francês, hindi, indonésio, italiano, javanês, japonês, coreano, malaiala, panjabi ocidental (escrita shahmukhi), polonês, português, russo, espanhol, tâmil, turco, urdu e vietnamita. Árabe, urdu e panjabi ficam da direita para a esquerda, mas a expressão do jogo continua da esquerda para a direita. Onde o Flutter ou o `firebase_ui` não têm tradução (javanês, panjabi, bengali, filipino, malaiala, tâmil, urdu, vietnamita), os textos vêm dos nossos ARB. O código gerado já está em `lib/l10n/gen/`.
- **Navegação** (`lib/app/`): `go_router` e `curved_navigation_bar` em todas as páginas depois do login: Jogar, Placar, Loja, Ajuda (`showDialog`) e Configurações. O app reabre na última página visitada (`SharedPreferences`).
- **Configurações** (`lib/features/settings/`): modo claro/escuro/sistema, tamanho e tipo da fonte, cor semente (o padrão é "Do tema": na web o navegador não informa a cor de destaque do sistema, então o jogo começa pela cor do tema escolhido, e a pessoa pode trocar), temas prontos, música e efeitos sonoros (desligados por padrão) com volume separado. Os botões de música e som no canto superior direito ligam e desligam cada um, e mostram a barra de volume ao passar o mouse (no celular, com um toque longo).
- **Estado:** Riverpod (`lib/features/*/state/`, `lib/core/settings/`).
- **Firestore:** carregado com `FutureBuilder` e indicador de progresso customizado (`lib/app/account_gate.dart`, `lib/features/ranking/scores_page.dart`).
- **Primeira partida guiada** (`lib/features/game/ui/tutorial.dart`): na primeira vez no jogo abre um tutorial de 3 passos com uma mão animada arrastando as peças (operador, sinal de = e Verificar). Dá para rever pela Ajuda, em "Ver tutorial".
- **Pular número**, layout responsivo e animações (peças, reações dos palhaços, efeitos de acerto).

- **Juiz do professor** (`lib/features/game/domain/professor/`): como o enunciado permite, o `isExprTrue` de github.com/joseoliv/emplake-expressions dá a palavra final sempre que a conta está na linguagem dele (só inteiros, sem |x|, ⌊x⌋ e ⌈x⌉). O nosso parser segue a mesma gramática (−3! = (−3)!, −2² = (−2)², 2^3^2 = (2³)²), então os valores mostrados batem com o veredito. Se a conta fecha mas o professor recusa (número acima de 32536, potência com número maior que 9, dois ! seguidos, raiz que não dá exata), o jogo explica o motivo. As frações do Fácil e |x|, ⌊x⌋, ⌈x⌉ continuam com o nosso juiz. O sorteio só escolhe números com solução aceita pelo professor. Os testes em `test/professor/` conferem que os dois dão o mesmo veredito.

Extras: pontuação por nível, loja com skins para os palhaços e efeitos de acerto, e ranking geral pelos pontos ganhos (gastar na loja não muda a posição).

## Rodar localmente

Com o Flutter 3.50 (Dart 3.14) ou mais novo:

```bash
flutter pub get
flutter run -d chrome --web-port 8080
```

Use a porta **8080** (ou 8090). A chave do Firebase só aceita o site publicado e essas duas portas locais; em outra porta, o login e o Firestore não funcionam.

Os testes ficam em `test/`:

```bash
flutter test
```

## Rodar só com os arquivos `.dart`

O app não usa assets próprios: fontes, sons, música e desenhos são gerados pelo código. Para rodar só com a pasta `lib/`, crie um projeto Flutter, substitua a `lib/` e adicione as dependências:

```bash
flutter pub add flutter_riverpod go_router shared_preferences firebase_core firebase_auth firebase_ui_auth firebase_ui_oauth_google firebase_ui_localizations cloud_firestore intl curved_navigation_bar flutter_math_fork loading_animation_widget flex_color_scheme google_fonts flutter_animate country_flags web "flutter_localizations:{\"sdk\":\"flutter\"}"
```

Depois, rode com `flutter run -d chrome --web-port 8080`, pelo mesmo motivo de antes: a chave do Firebase só aceita `localhost:8080`, `localhost:8090` e o site publicado.
