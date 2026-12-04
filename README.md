
<div align="center">

# 🔴 Connect Arena 🟡

### Estratégia, competição e diversão em quatro peças.

Um jogo multiplayer inspirado no clássico Connect 4, desenvolvido com Flutter e Firebase, com partidas online em tempo real, inteligência computacional, ranking competitivo e suporte para Android e Web.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white)

![Version](https://img.shields.io/badge/Versão-1.1-blue)
![Status](https://img.shields.io/badge/Status-Funcional-success)
![Platform](https://img.shields.io/badge/Plataformas-Android%20%7C%20Web-purple)

### 🎮 [JOGAR AGORA](https://joaorath.github.io/connect-arena/)

[Baixar versão Android](https://github.com/joaorath/connect-arena/actions) · [Repositório](https://github.com/joaorath/connect-arena)

</div>

---

## 📖 Sobre o projeto

O **Connect Arena** é um jogo de estratégia desenvolvido como projeto final da disciplina de Programação para Dispositivos Móveis do curso de Ciência da Computação do Centro Universitário do Pará (CESUPA).

Inspirado no clássico Connect 4, o projeto apresenta uma implementação própria de suas principais mecânicas, utilizando Flutter e Dart para desenvolver uma aplicação multiplataforma.

O jogo permite que dois jogadores reais disputem partidas online, independentemente de sua localização, utilizando dispositivos Android ou navegadores web.

Além do multiplayer, o Connect Arena oferece um modo de treinamento contra CPU com três níveis de dificuldade, sistema de revanche, perfis personalizados, classificação competitiva e monitoramento de falhas.

O projeto integra conceitos de:

- Desenvolvimento mobile e multiplataforma;
- Comunicação entre dispositivos;
- Sincronização de dados em tempo real;
- Banco de dados remoto;
- Autenticação de usuários;
- Algoritmos de busca e tomada de decisão;
- Monitoramento e observabilidade;
- Testes automatizados;
- Integração e entrega contínua (CI/CD).

---

## 🎯 Objetivos

- Desenvolver um jogo mobile multiplayer funcional.
- Permitir a comunicação entre jogadores em dispositivos independentes.
- Garantir a consistência do estado das partidas.
- Implementar regras, condições de vitória e empate.
- Desenvolver uma CPU com diferentes estratégias de jogo.
- Armazenar perfis e resultados em um banco de dados remoto.
- Monitorar exceções utilizando Firebase Crashlytics.
- Disponibilizar o jogo gratuitamente para Android e Web.

---

## 🚀 Funcionalidades

### 🌐 Multiplayer online

- Criação de salas privadas por código.
- Entrada em salas existentes.
- Partidas entre dois jogadores humanos.
- Sincronização do tabuleiro em tempo real.
- Controle e alternância de turnos.
- Validação de jogadas.
- Escolha do jogador inicial.
- Sorteio de quem começa.
- Detecção automática de vitória e empate.
- Sistema de revanche.
- Reinício da partida sem abandonar a sala.
- Alternância do jogador inicial nas revanches.
- Atualização automática do ranking.

### 🤖 Modo contra CPU

- Partidas individuais contra o computador.
- Três níveis de dificuldade.
- Escolha de quem realiza a primeira jogada.
- Possibilidade de sortear o jogador inicial.
- Algoritmos próprios de tomada de decisão.
- Reinício de partidas.
- Treinamento sem interferir no ranking competitivo.

### 🏆 Ranking competitivo

- Classificação geral dos jogadores.
- Classificação por região.
- Ordenação por número de vitórias.
- Atualização após partidas multiplayer.
- Armazenamento remoto dos resultados.
- Persistência das informações entre sessões.

### 👤 Perfil do jogador

- Identificação individual.
- Apelido personalizado.
- Foto de perfil.
- Cadastro de cidade e estado.
- Integração com o ranking.
- Autenticação anônima pelo Firebase.

### 🛠️ Monitoramento

- Integração com Firebase Crashlytics no Android.
- Registro de exceções não fatais.
- Mecanismo de geração de ocorrência controlada.
- Visualização de relatórios no console Firebase.
- Informações para diagnóstico e manutenção.

### 📱 Multiplataforma

- Aplicativo Android.
- Aplicação web responsiva.
- Comunicação entre Android e Web.
- Publicação gratuita pelo GitHub Pages.
- Compilação automatizada pelo GitHub Actions.

---

## 🎮 Regras do jogo

O Connect Arena utiliza um tabuleiro composto por **7 colunas e 6 linhas**, totalizando 42 posições.

Cada jogador possui uma cor:

- 🔴 Jogador vermelho;
- 🟡 Jogador amarelo.

### Como jogar

1. Inicie uma partida online ou contra CPU.
2. Defina quem realizará a primeira jogada.
3. Escolha uma das sete colunas disponíveis.
4. A peça ocupará a posição livre mais baixa da coluna.
5. Aguarde a jogada do adversário.
6. Continue até que exista um vencedor ou empate.

### Condições de vitória

Vence o jogador que conectar quatro peças consecutivas da mesma cor em qualquer uma das seguintes direções:

**Horizontal**

    🔴 🔴 🔴 🔴

**Vertical**

    🟡
    🟡
    🟡
    🟡

**Diagonal**

    🔴 ⚪ ⚪ ⚪
    ⚪ 🔴 ⚪ ⚪
    ⚪ ⚪ 🔴 ⚪
    ⚪ ⚪ ⚪ 🔴

As duas orientações diagonais são consideradas válidas.

### Condição de empate

Caso todas as 42 posições sejam preenchidas sem que nenhum jogador conecte quatro peças consecutivas, a partida termina empatada.

### Restrições

- Não é permitido jogar fora do próprio turno.
- Não é permitido inserir peças em colunas preenchidas.
- Não é permitido continuar jogando após o encerramento da partida.

---

## 🧠 Inteligência computacional

O Connect Arena possui três níveis de dificuldade, permitindo que jogadores desenvolvam suas habilidades progressivamente.

| Nível | Estratégia | Dificuldade |
|---|---|---|
| 🟢 Iniciante | Seleção aleatória de jogadas válidas | Fácil |
| 🟡 Intermediário | Regras de ataque, defesa e posicionamento | Média |
| 🔴 Profissional | Minimax com poda alfa-beta | Difícil |

### 🟢 Iniciante

A CPU seleciona aleatoriamente uma das colunas disponíveis.

Este nível é destinado a jogadores que estão aprendendo as regras e desenvolvendo suas primeiras estratégias.

Características:

- Escolha aleatória;
- Respeito às jogadas válidas;
- Baixo nível de antecipação estratégica.

### 🟡 Intermediário

A CPU utiliza uma estratégia baseada em regras e prioridades.

O algoritmo considera:

1. Possibilidade de realizar uma jogada vencedora.
2. Necessidade de bloquear uma vitória imediata do adversário.
3. Preferência por posições estratégicas.
4. Controle das colunas centrais.

Este nível oferece um equilíbrio entre dificuldade e desempenho.

### 🔴 Profissional

O nível profissional utiliza o algoritmo **Minimax com poda alfa-beta**.

O Minimax é um algoritmo de busca utilizado em jogos competitivos de dois participantes.

Seu funcionamento consiste em simular diferentes possibilidades de jogadas futuras, considerando tanto as decisões da CPU quanto as possíveis respostas do adversário.

```mermaid
flowchart TD
    A["Estado atual do tabuleiro"] --> B["Simular jogadas da CPU"]
    B --> C["Simular respostas do adversário"]
    C --> D["Avaliar estados futuros"]
    D --> E["Comparar pontuações"]
    E --> F["Selecionar a melhor jogada"]
    F --> G["Executar a jogada"]
```

A função de avaliação considera fatores como:

- Possibilidades de vitória;
- Ameaças do adversário;
- Sequências de peças;
- Controle do centro do tabuleiro;
- Estados futuros favoráveis.

A poda alfa-beta reduz a quantidade de estados que precisam ser analisados, descartando caminhos que não influenciam a decisão final.

A busca possui profundidade limitada para equilibrar dificuldade e desempenho em dispositivos móveis.

O algoritmo não depende de serviços externos de inteligência artificial e não garante uma estratégia invencível.

---

## 🔄 Sistema de revanche

O Connect Arena permite que os jogadores realizem várias partidas utilizando a mesma sala multiplayer.

Ao finalizar uma partida:

1. Um jogador solicita uma revanche.
2. O adversário pode aceitar a solicitação.
3. Após o aceite dos dois participantes, o tabuleiro é reiniciado.
4. O primeiro jogador é alternado.
5. Uma nova partida começa com o mesmo código de sala.

```mermaid
flowchart TD
    A["Partida encerrada"] --> B["Jogador 1 solicita revanche"]
    B --> C{"Jogador 2 aceita?"}
    C -->|Não| D["Aguardar adversário"]
    D --> C
    C -->|Sim| E["Reiniciar tabuleiro"]
    E --> F["Alternar jogador inicial"]
    F --> G["Nova partida na mesma sala"]
```

Esse recurso evita a necessidade de criar uma nova sala após cada partida.

---

## 🏗️ Arquitetura do sistema

O projeto utiliza uma arquitetura baseada em clientes multiplataforma conectados aos serviços do Firebase.

A lógica do jogo é implementada em Dart, enquanto o Firebase é responsável pela autenticação, persistência, sincronização e monitoramento.

```mermaid
flowchart TD
    A["Aplicativo Android"] --> C["Aplicação Flutter"]
    B["Navegador Web"] --> C

    C --> D["Motor do jogo em Dart"]
    C --> E["Firebase Authentication"]
    C --> F["Cloud Firestore"]

    D --> G["Regras e validação"]
    D --> H["Algoritmos da CPU"]

    F --> I["Salas multiplayer"]
    F --> J["Estado das partidas"]
    F --> K["Perfis e ranking"]

    A --> L["Firebase Crashlytics"]
    L --> M["Relatórios de falhas"]
```

### Camada de apresentação

Responsável pela interação com o usuário:

- Menu principal;
- Tabuleiro;
- Seleção de dificuldade;
- Criação e ingresso em salas;
- Perfil;
- Ranking;
- Mensagens de estado da partida.

### Camada de lógica

Responsável pelas regras do Connect Arena:

- Representação do tabuleiro;
- Posicionamento de peças;
- Validação de movimentos;
- Controle do resultado;
- Detecção de vitória;
- Detecção de empate;
- Algoritmos da CPU.

### Camada de dados

Responsável pela comunicação com o Firebase:

- Autenticação dos jogadores;
- Persistência de perfis;
- Compartilhamento do estado multiplayer;
- Atualização de partidas;
- Registro de vitórias;
- Consulta de rankings.

### Camada de monitoramento

Responsável pelo registro de exceções e informações de diagnóstico através do Firebase Crashlytics no Android.

---

## 🔥 Integração com Firebase

### Firebase Authentication

Utilizado para identificar individualmente os jogadores por meio de autenticação anônima.

Cada usuário recebe um identificador único, permitindo associar seu perfil e suas interações aos documentos correspondentes no banco de dados.

Não é necessário cadastrar e-mail ou senha para iniciar uma partida.

A autenticação anônima pode perder sua associação local caso os dados do aplicativo sejam apagados.

### Cloud Firestore

Banco de dados remoto responsável por armazenar:

- Salas multiplayer;
- Participantes;
- Estado do tabuleiro;
- Turno atual;
- Resultados das partidas;
- Solicitações de revanche;
- Perfis;
- Informações de classificação.

As atualizações do estado compartilhado permitem que os jogadores acompanhem as jogadas realizadas nos diferentes dispositivos.

### Firebase Crashlytics

Serviço utilizado para monitorar falhas e auxiliar na manutenção do aplicativo Android.

Permite consultar informações como:

- Exceções registradas;
- Falhas fatais;
- Erros não fatais;
- Versão do aplicativo;
- Data das ocorrências;
- Dispositivos afetados;
- Stack trace, quando disponível.

O projeto possui um mecanismo de teste para registrar uma exceção controlada e demonstrar a comunicação com o painel do Crashlytics.

| Tipo | Descrição |
|---|---|
| Crash | Falha fatal que pode encerrar a aplicação. |
| Erro não fatal | Exceção registrada sem necessariamente interromper a execução. |
| Evento de uso | Interação normal realizada pelo usuário. |

Eventos de uso não equivalem a relatórios de falhas.

O Crashlytics é utilizado na versão Android. A versão web não possui essa integração.

---

## 🔐 Segurança e privacidade

O projeto utiliza regras de segurança do Cloud Firestore para controlar operações realizadas no banco de dados.

Entre os cuidados adotados estão:

- Identificação dos usuários por autenticação;
- Controle de acesso aos documentos;
- Validação de operações relacionadas às partidas;
- Associação de perfis aos jogadores;
- Uso de localização regional em vez de coordenadas precisas;
- Utilização voluntária de informações de perfil;
- Ausência de exigência de cadastro de e-mail ou senha.

As configurações públicas do Firebase não substituem mecanismos de autenticação e autorização.

O sistema foi desenvolvido para fins acadêmicos e possui limitações de segurança e proteção contra manipulação de resultados que devem ser consideradas antes de uma utilização comercial em larga escala.

---

## 🏆 Sistema de classificação

O ranking competitivo considera as vitórias obtidas em partidas multiplayer.

As partidas contra CPU possuem caráter de treinamento e não contabilizam vitórias no ranking online.

Essa decisão evita que jogadores acumulem vitórias competitivas enfrentando exclusivamente o computador.

### Classificação geral

Apresenta os jogadores classificados pelo número de vitórias.

### Classificação regional

Permite consultar jogadores de determinada cidade ou estado, utilizando as informações fornecidas em seus perfis.

### Persistência

Os resultados são armazenados no Cloud Firestore, permitindo que as informações sejam recuperadas em sessões posteriores, desde que a identificação do jogador seja preservada.

---

## 🛠️ Tecnologias utilizadas

| Tecnologia | Finalidade |
|---|---|
| Flutter | Framework de desenvolvimento multiplataforma |
| Dart | Linguagem de programação |
| Firebase Core | Inicialização dos serviços Firebase |
| Firebase Authentication | Autenticação dos jogadores |
| Cloud Firestore | Banco de dados e sincronização |
| Firebase Crashlytics | Monitoramento de falhas no Android |
| Image Picker | Seleção de imagens para o perfil |
| Git | Controle de versionamento |
| GitHub | Hospedagem do código-fonte |
| GitHub Actions | Testes, compilação e automação |
| GitHub Pages | Hospedagem da aplicação web |
| VSCode | Ambiente de desenvolvimento |

O projeto utiliza ferramentas gratuitas e serviços dentro de suas respectivas cotas gratuitas.

---

## 📂 Estrutura do projeto

```text
connect-arena/
│
├── .github/
│   └── workflows/
│       └── build-apk.yml
│
├── app/
│   ├── lib/
│   │   ├── main.dart
│   │   └── game.dart
│   │
│   └── test/
│       └── game_test.dart
│
├── firestore.rules
├── google-services.json
└── README.md
```

### Principais arquivos

| Arquivo | Responsabilidade |
|---|---|
| main.dart | Interface, navegação, multiplayer, CPU, perfil e integração Firebase |
| game.dart | Motor de regras, validações e algoritmos da CPU |
| game_test.dart | Testes automatizados do motor do jogo |
| firestore.rules | Regras de segurança do banco de dados |
| google-services.json | Configuração do Firebase para Android |
| build-apk.yml | Automação de testes, compilação e publicação |

A estrutura completa do projeto Flutter é gerada durante a execução do workflow no GitHub Actions.

---

## 🌍 Acesso à aplicação

### Versão Web

O Connect Arena pode ser acessado diretamente pelo navegador:

🔗 **https://joaorath.github.io/connect-arena/**

Não é necessário instalar nenhuma ferramenta para jogar pelo navegador.

### Versão Android

Para instalar o aplicativo:

1. Acesse a aba Actions do repositório.
2. Selecione a execução bem-sucedida mais recente.
3. Localize a seção Artifacts.
4. Baixe o arquivo connect-arena-apk.
5. Extraia o arquivo ZIP.
6. Abra o arquivo app-debug.apk no dispositivo Android.
7. Autorize temporariamente a instalação pela fonte utilizada.
8. Instale e abra o Connect Arena.

O download dos artifacts pode exigir autenticação no GitHub.

Os APKs disponibilizados pelo workflow são destinados a testes e demonstrações acadêmicas.

---

## 👥 Como jogar multiplayer

O multiplayer pode ser utilizado entre:

- Dois celulares Android;
- Um celular Android e um navegador;
- Dois navegadores com sessões independentes.

### Jogador 1

1. Abra o Connect Arena.
2. Cadastre ou personalize seu perfil.
3. Selecione a opção de criar sala.
4. Escolha quem começa.
5. Compartilhe o código gerado.
6. Aguarde a entrada do adversário.

### Jogador 2

1. Abra o Connect Arena.
2. Selecione a opção de entrar em uma sala.
3. Informe o código recebido.
4. Aguarde o início da partida.

Os jogadores não precisam estar conectados à mesma rede Wi-Fi, mas precisam de acesso à internet para utilizar o multiplayer.

---

## ⚙️ Configuração para desenvolvimento

### Pré-requisitos

Para compilar utilizando a automação existente:

- Conta no GitHub;
- Projeto no Firebase;
- Aplicativo Android registrado no Firebase;
- Aplicativo Web registrado no Firebase;
- Firebase Authentication configurado;
- Cloud Firestore habilitado;
- Configuração do Crashlytics;
- GitHub Actions habilitado.

### Clonar o repositório

```bash
git clone https://github.com/joaorath/connect-arena.git
cd connect-arena
```

### Configurar Firebase

1. Crie um projeto no Firebase Console.
2. Registre um aplicativo Android.
3. Utilize o identificador:

```text
br.com.connectarena.connect_arena
```

4. Baixe o arquivo google-services.json.
5. Coloque-o na raiz do repositório.
6. Habilite a autenticação anônima.
7. Crie o banco de dados Cloud Firestore.
8. Publique as regras presentes em firestore.rules.
9. Configure o Firebase Crashlytics.
10. Registre um aplicativo Web no mesmo projeto.

### Variáveis do GitHub Actions

Configure as seguintes variáveis em:

Settings > Secrets and variables > Actions > Variables

| Variável | Descrição |
|---|---|
| WEB_API_KEY | Chave de API do Firebase Web |
| WEB_APP_ID | Identificador da aplicação Web |
| WEB_SENDER_ID | Identificador de mensagens |
| WEB_PROJECT_ID | Identificador do projeto Firebase |
| WEB_AUTH_DOMAIN | Domínio de autenticação |
| ENABLE_WEB | Habilita a compilação e publicação Web |

Defina ENABLE_WEB como true para habilitar a publicação web.

Configure também o GitHub Pages para utilizar GitHub Actions como fonte de publicação e adicione o domínio publicado aos domínios autorizados do Firebase Authentication.

---

## 🔄 Integração e entrega contínua — CI/CD

O Connect Arena utiliza GitHub Actions para automatizar a preparação, validação, compilação e publicação da aplicação.

```mermaid
flowchart TD
    A["Commit e push"] --> B["GitHub Actions"]
    B --> C["Configurar Java e Flutter"]
    C --> D["Gerar projeto Flutter"]
    D --> E["Instalar dependências"]
    E --> F["Executar testes"]
    F --> G["Analisar código"]
    G --> H["Compilar APK"]
    H --> I["Disponibilizar artifact"]
    G --> J["Compilar versão Web"]
    J --> K["Publicar GitHub Pages"]
```

O workflow permite realizar a compilação utilizando máquinas virtuais disponibilizadas pelo GitHub.

Dessa forma, não é necessário instalar Flutter, Android Studio ou emuladores no computador para utilizar o processo automatizado de geração do APK.

---

## 🧪 Testes automatizados

O motor do jogo possui testes automatizados para verificar suas principais regras e algoritmos.

Entre os cenários considerados estão:

- Criação do tabuleiro;
- Posicionamento de peças;
- Validação de jogadas;
- Detecção de vitória;
- Comportamento da CPU;
- Seleção de movimentos válidos;
- Bloqueio de ameaças;
- Preservação do estado durante simulações.

Os testes são executados automaticamente pelo GitHub Actions antes da compilação.

### Testes funcionais

A aplicação também foi submetida a testes utilizando dispositivos reais e navegadores:

- Instalação do APK em dispositivo Android;
- Inicialização da aplicação;
- Acesso à versão Web;
- Partidas contra CPU;
- Comunicação multiplayer entre dispositivos;
- Registro de resultados no ranking;
- Recebimento de ocorrência no Crashlytics;
- Seleção de dificuldade;
- Escolha do jogador inicial;
- Sistema de revanche.

---

## 📋 Requisitos acadêmicos

O projeto foi desenvolvido com base na proposta da atividade final da disciplina de Programação Mobile.

### Atividade principal

- [x] Aplicativo desenvolvido com Flutter.
- [x] Partidas entre dois jogadores humanos.
- [x] Fluxo de criação e ingresso em partidas.
- [x] Regras de jogo compreensíveis.
- [x] Condição de vitória e encerramento.
- [x] Comunicação entre instâncias independentes.
- [x] Sincronização do estado multiplayer.
- [x] Integração com Firebase Crashlytics.
- [x] Recebimento de ocorrência de teste.
- [x] Resumo das regras e arquitetura.

### Funcionalidades complementares implementadas

- [x] Modo contra CPU.
- [x] Algoritmos de tomada de decisão.
- [x] Banco de dados remoto.
- [x] Ranking competitivo.
- [x] Atualização automática de vitórias.
- [x] Perfil de jogador.
- [x] Associação de foto ao perfil.
- [x] Localização regional.
- [x] Filtros de classificação.

### Diferenciais

- [x] Três níveis de dificuldade.
- [x] Algoritmo Minimax com poda alfa-beta.
- [x] Sistema de revanche.
- [x] Escolha do jogador inicial.
- [x] Alternância de jogadores nas revanches.
- [x] Aplicação Web pública.
- [x] Multiplayer entre Android e Web.
- [x] Compilação automatizada.
- [x] Testes automatizados.

---

## 📈 Possíveis evoluções

Embora o projeto já contemple seu escopo acadêmico, futuras versões podem incluir:

- [ ] Sistema de amigos.
- [ ] Histórico detalhado de partidas.
- [ ] Estatísticas individuais.
- [ ] Ranking baseado em sistema Elo.
- [ ] Busca automática de adversários.
- [ ] Torneios online.
- [ ] Salas públicas.
- [ ] Sistema de conquistas.
- [ ] Personalização de temas e peças.
- [ ] Animações de vitória.
- [ ] Sons e efeitos durante as partidas.
- [ ] Autenticação permanente e recuperação de conta.
- [ ] Reconexão aprimorada durante partidas.
- [ ] Validação de resultados em backend confiável.
- [ ] Proteção ampliada contra trapaças.
- [ ] Distribuição oficial em lojas de aplicativos.

Esses itens representam possibilidades de evolução e não funcionalidades disponíveis na versão atual.

---

## 📚 Referências

- [Documentação oficial do Flutter](https://docs.flutter.dev/)
- [Documentação oficial do Dart](https://dart.dev/guides)
- [Documentação do Firebase](https://firebase.google.com/docs)
- [Firebase Authentication](https://firebase.google.com/docs/auth)
- [Cloud Firestore](https://firebase.google.com/docs/firestore)
- [Firebase Crashlytics](https://firebase.google.com/docs/crashlytics)
- [GitHub Actions](https://docs.github.com/actions)
- [GitHub Pages](https://docs.github.com/pages)
- [Minimax](https://en.wikipedia.org/wiki/Minimax)
- [Poda alfa-beta](https://en.wikipedia.org/wiki/Alpha%E2%80%93beta_pruning)

---

## 🎓 Informações acadêmicas

| Informação | Descrição |
|---|---|
| Instituição | Centro Universitário do Pará — CESUPA |
| Curso | Ciência da Computação |
| Disciplina | Programação para Dispositivos Móveis |
| Projeto | Connect Arena |
| Período | 2026.2 |
| Natureza | Projeto final acadêmico |

---

## 👨‍💻 Desenvolvedores

<table>
  <tr>
    <td align="center" width="33%">
      <a href="https://github.com/joaorath">
        <img src="https://github.com/joaorath.png" width="100" style="border-radius:50%;" alt="João Rath"/>
        <br/>
        <strong>João Rath</strong>
      </a>
      <br/>
      Integrante
    </td>
    <td align="center" width="33%">
      <strong>Pedro Paulo</strong>
      <br/>
      Integrante
    </td>
    <td align="center" width="33%">
      <a href="https://github.com/yuriaguiardev">
        <img src="https://github.com/yuriaguiardev.png" width="100" style="border-radius:50%;" alt="Yuri Aguiar"/>
        <br/>
        <strong>Yuri Aguiar</strong>
      </a>
      <br/>
      Integrante
    </td>
  </tr>
</table>

---

## 📄 Considerações finais

O Connect Arena é um projeto acadêmico inspirado na mecânica clássica do Connect 4, com implementação desenvolvida especificamente para a atividade.

O projeto demonstra a integração entre programação mobile, algoritmos, comunicação multiplayer, armazenamento remoto, observabilidade e automação de software.

Não possui associação oficial com os responsáveis pela marca comercial Connect 4.

---

<div align="center">

# 🔴 CONNECT ARENA 🟡

**Quatro peças. Infinitas estratégias.**

Desenvolvido por João Rath, Pedro Paulo e Yuri Aguiar.

Ciência da Computação — CESUPA | 2026

### [🎮 Experimente o Connect Arena](https://joaorath.github.io/connect-arena/)

⭐ Se você gostou do projeto, deixe uma estrela no repositório!

</div>
