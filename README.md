<p align="center">
  <img src="https://www.unirv.edu.br/icones2023/logo_24.png" alt="Logo UniRV"/>
</p>

<h1 align="center">
  Clone Spotify
</h1>

<p align="center">

  ![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
  ![Dart](https://img.shields.io/badge/Dart-%5E3.11.4-0175C2?logo=dart&logoColor=white)
  ![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-lightgrey)
  ![Material Design](https://img.shields.io/badge/Material%20Design-3-757575?logo=materialdesign&logoColor=white)
  ![Status](https://img.shields.io/badge/Status-Em%20Desenvolvimento-yellow)
  ![License](https://img.shields.io/badge/License-MIT-green)
  ![Last Commit](https://img.shields.io/github/last-commit/joaogbrufino/clone-spotify)
  ![Repo Size](https://img.shields.io/github/repo-size/joaogbrufino/clone-spotify)
  ![Code Style](https://img.shields.io/badge/Code%20Style-flutter__lints-1A73E8)
</p>

> Reimplementação didática da interface do aplicativo Spotify utilizando o framework Flutter, com fins exclusivamente educacionais.

---

## Sumário

1. [Resumo](#resumo)
2. [Objetivos](#objetivos)
3. [Justificativa](#justificativa)
4. [Tecnologias Empregadas](#tecnologias-empregadas)
5. [Arquitetura do Projeto](#arquitetura-do-projeto)
6. [Estrutura de Diretórios](#estrutura-de-diretórios)
7. [Pré-requisitos](#pré-requisitos)
8. [Instalação e Execução](#instalação-e-execução)
9. [Funcionalidades Implementadas](#funcionalidades-implementadas)
10. [Considerações sobre o Modelo de Dados](#considerações-sobre-o-modelo-de-dados)
11. [Limitações](#limitações)
12. [Referências](#referências)
13. [Licença](#licença)

---

## Resumo

Este repositório contém um projeto acadêmico de reimplementação parcial da interface do aplicativo *Spotify*, desenvolvido em **Flutter** e **Dart**. A aplicação reproduz, de maneira fiel, elementos visuais e padrões de interação do produto original, com ênfase em práticas de organização de código, separação de responsabilidades e fidelidade ao design system observado. O objetivo não é a reprodução funcional do serviço de *streaming*, mas sim o estudo da camada de apresentação e do gerenciamento de estado em aplicações móveis multiplataforma.

## Objetivos

- **Objetivo geral:** investigar a aplicabilidade do framework Flutter na reconstrução de interfaces complexas e amplamente utilizadas no mercado.
- **Objetivos específicos:**
  - Reproduzir as principais telas do aplicativo Spotify (Início, Buscar, Sua Biblioteca, Player e Álbum).
  - Explorar o padrão `mobX` como mecanismo de gerenciamento de estado reativo.
  - Aplicar princípios de modularização por *feature* e *widget composition*.
  - Validar o uso de *mock data* para prototipação de interfaces sem dependência de *back-end*.

## Justificativa

A reprodução de interfaces de aplicativos consolidados constitui prática recorrente em ambientes acadêmicos e de iniciação ao desenvolvimento móvel, dado que permite o estudo de padrões de interação, tipografia, hierarquia visual e arquitetura de software em um contexto realista. Adicionalmente, o uso do Flutter possibilita a observação do paradigma declarativo de construção de interfaces e do conceito de *single codebase* multiplataforma.

## Tecnologias Empregadas

| Categoria | Tecnologia | Versão |
|-----------|------------|--------|
| Framework | Flutter | 3.x |
| Linguagem | Dart | ^3.11.4 |
| UI Toolkit | Material Design | 3 |
| Iconografia | Cupertino Icons | ^1.0.8 |
| Análise estática | flutter_lints | ^6.0.0 |
| Testes | flutter_test | SDK |

## Arquitetura do Projeto

O projeto adota uma organização baseada em *feature-first*, na qual cada tela possui seu diretório próprio contendo a *screen* principal e os *widgets* auxiliares correspondentes. O gerenciamento de estado de reprodução é centralizado em um *singleton* (`PlayerService`) que estende `ChangeNotifier`, permitindo notificação reativa aos componentes observadores.

```
+---------------------------+
|     MainNavigationScreen  |
+-------------+-------------+
              |
   +----------+----------+----------+
   |          |          |          |
 Home      Search     Library    Player
   |          |          |
 Widgets   Widgets    Widgets
              |
        +-----+-----+
        |           |
   PlayerService  MockData
   (ChangeNotifier)
```

## Estrutura de Diretórios

```
clone-spotify/
├── lib/
│   ├── core/
│   │   ├── constants/      # Dados estáticos (mock_data.dart)
│   │   └── theme/          # AppColors e AppTheme (tema escuro)
│   ├── models/             # Song, Album, Playlist, LibraryItem, SearchResult, SearchCategory
│   ├── services/           # PlayerService (estado de reprodução)
│   ├── screens/
│   │   ├── home/           # HomeScreen + widgets
│   │   ├── search/         # SearchScreen + widgets
│   │   ├── library/        # LibraryScreen + widgets
│   │   ├── player/         # PlayerScreen (tela cheia)
│   │   ├── playlist/       # LikedSongsScreen + tiles
│   │   ├── album/          # AlbumScreen
│   │   └── main_navigation_screen.dart
│   ├── widgets/            # MiniPlayer, PromoBanner, EqualizerBars
│   └── main.dart           # Ponto de entrada (CloneSpotifyApp)
├── assets/
│   ├── images/
│   └── icons/
├── android/                # Configurações nativas Android
├── ios/                    # Configurações nativas iOS
├── test/                   # Testes de widget
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Pré-requisitos

- Flutter SDK na versão estável compatível com Dart `^3.11.4`.
- Android Studio ou Xcode configurados para emulação.
- Dispositivo físico ou virtual com Android API 21+ ou iOS 12+.

Verificação do ambiente:

```bash
flutter doctor
```

## Instalação e Execução

Clonagem do repositório:

```bash
git clone https://github.com/seu-usuario/clone-spotify.git
cd clone-spotify
```

Instalação das dependências:

```bash
flutter pub get
```

Execução em modo de desenvolvimento:

```bash
flutter run
```

Geração de artefatos de produção:

```bash
flutter build apk --release        # Android
flutter build ios --release        # iOS
flutter build web --release        # Web
```

Execução dos testes:

```bash
flutter test
```

## Funcionalidades Implementadas

- **Navegação principal** entre as abas *Início*, *Buscar*, *Sua Biblioteca* e *Criar*, com preservação de estado via `IndexedStack`.
- **Tela inicial** com cabeçalho personalizado, *chips* de categorias, *grid* de acesso rápido e seções horizontais de conteúdo.
- **Tela de busca** com campo de pesquisa, *cards* categorizados e resultados em formato de lista.
- **Biblioteca** com cabeçalho, filtros por *chips* e listagem de itens (playlists, álbuns, artistas).
- **Tela do álbum** com detalhamento de faixas.
- **Player completo** em tela cheia com controle de reprodução, navegação entre faixas e barra de progresso.
- **Mini player** persistente exibido acima da barra de navegação inferior.
- **Equalizador visual animado** indicando faixa em reprodução.
- **Tema escuro** consistente com a identidade visual de referência (`#121212`, `#1DB954`).

## Considerações sobre o Modelo de Dados

A aplicação utiliza dados estáticos definidos em `lib/core/constants/mock_data.dart`, organizados por meio dos seguintes modelos de domínio:

- `Song` — representação de uma faixa musical;
- `Album` — coleção de faixas com metadados;
- `Playlist` — agrupamento curado de faixas;
- `LibraryItem` — abstração para itens diversos da biblioteca;
- `SearchResult` e `SearchCategory` — entidades de apoio à tela de busca.

Não há integração com serviços externos, *back-end* ou *API* do Spotify. A reprodução de áudio é simulada por um temporizador interno (`Timer.periodic`) com duração fictícia de 60 segundos por faixa, controlado pelo `PlayerService`.

## Limitações

- Ausência de reprodução real de áudio.
- Ausência de autenticação de usuários.
- Ausência de persistência local ou remota.
- Conteúdo estático, não editável em tempo de execução.
- Cobertura de testes restrita ao *boilerplate* gerado pelo Flutter.

## Trabalhos Futuros

- Integração com a *Web API* oficial do Spotify para consumo de dados reais.
- Implementação de reprodução de áudio mediante o pacote `just_audio` ou equivalente.
- Adoção de soluções de gerenciamento de estado mais robustas (`Riverpod`, `Bloc`).
- Inclusão de testes unitários, de integração e *golden tests*.
- Internacionalização (i18n) e suporte a múltiplos idiomas.
- Implementação de cache local com `hive` ou `sqflite`.

## Referências

- Flutter Documentation. Disponível em: <https://docs.flutter.dev>.
- Dart Language Tour. Disponível em: <https://dart.dev/language>.
- Material Design 3 Guidelines. Disponível em: <https://m3.material.io>.
- Spotify Design. Disponível em: <https://spotify.design>.

## Licença

Este projeto é distribuído sob a licença MIT e destina-se exclusivamente a fins educacionais. Todas as marcas, nomes comerciais e elementos visuais associados ao Spotify pertencem a *Spotify AB* e são utilizados apenas como referência acadêmica, sem qualquer vínculo institucional ou comercial.
