# mobile_arquitetura_01

Aplicativo Flutter de loja de produtos que consome a API pública
[DummyJSON](https://dummyjson.com). Possui login autenticado, sessão de
usuário, catálogo de produtos, tela de detalhes e controle de favoritos.

## Como executar

```bash
flutter pub get
flutter run
```

### Credenciais de teste (DummyJSON)

| Usuário | Senha        |
|---------|--------------|
| emilys  | emilyspass   |

> Já vêm pré-preenchidas na tela de login para facilitar a avaliação.

## API utilizada — DummyJSON

| Recurso          | Método e endpoint              |
|------------------|--------------------------------|
| Login            | `POST /auth/login`             |
| Lista de produtos| `GET /products`                |
| Detalhe          | `GET /products/{id}`           |

O modelo `Product` foi ajustado ao formato do DummyJSON: a imagem principal
vem em `thumbnail`, há a galeria `images`, e `rating` é um número direto.

## Arquitetura (organização em camadas)

O projeto segue uma arquitetura limpa em camadas, com responsabilidades
separadas entre **modelo, serviço, sessão e tela**:

```
lib/
├── core/
│   ├── constants/      # endpoints da API (api_constants.dart)
│   ├── di/             # injeção de dependências (service_locator.dart)
│   ├── error/          # exceptions e failures
│   └── session/        # SessionManager (sessão do usuário)
├── data/
│   ├── datasources/    # SERVIÇO: chamadas HTTP (auth/produtos)
│   ├── models/         # MODELO: ProductModel, UserModel (fromJson)
│   └── repositories/   # implementação dos repositórios
├── domain/
│   ├── entities/       # entidades puras: Product, User
│   └── repositories/   # contratos (interfaces)
└── presentation/
    ├── pages/          # TELA: login, lista, detalhe, favoritos
    ├── providers/      # estado (Provider/ChangeNotifier)
    └── widgets/        # ProductCard
```

- **Modelo:** `domain/entities` e `data/models`.
- **Serviço:** `data/datasources` (consumo da API via `http`).
- **Sessão:** `core/session/session_manager.dart` guarda o usuário logado.
- **Tela:** `presentation/pages` e `presentation/widgets`.

## Gerenciamento de estado — Provider (justificativa)

Foi utilizado **Provider** (`ChangeNotifier` + `ChangeNotifierProvider`).
Motivos:

1. **Atualização automática da interface:** ao marcar/remover um favorito ou
   mudar o status de login, `notifyListeners()` reconstrói apenas os widgets
   que observam aquele provider (`Consumer`/`context.watch`).
2. **Separação de responsabilidades:** o estado fica fora das telas, nos
   providers (`AuthProvider`, `ProductProvider`, `FavoritesProvider`,
   `ProductDetailProvider`), mantendo a UI declarativa.
3. **Simplicidade adequada ao escopo:** é a solução oficialmente recomendada
   pelo time do Flutter para apps deste porte, com menos boilerplate que BLoC
   e sem a complexidade extra do Riverpod, e mais escalável/testável que
   `setState` espalhado pelas telas.

## Funcionalidades

- Tela de login com validação de usuário e senha.
- Autenticação real via `POST /auth/login` com tratamento de erro.
- Sessão de usuário e **bloqueio de acesso sem login** (`AuthGate`).
- Tela principal exibindo o **nome do usuário autenticado** e **logout**.
- Catálogo (`GET /products`) em grade com título, preço e imagem.
- Tela de detalhes (nome, preço, descrição, imagem, marca, avaliação) via
  produto selecionado + `GET /products/{id}`.
- Navegação com `Navigator.push` e `Navigator.pop`.
- Favoritos: marcar, remover e tela dedicada, com atualização automática.
- Tratamento de carregamento e de erro em todas as requisições.
