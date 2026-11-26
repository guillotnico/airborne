# Architecture — airborne

Clean Architecture *pragmatique* adaptée à Flutter. Trois couches par feature, orientées vers le domaine. Les dépendances pointent toujours vers l'intérieur : `presentation → domain ← data`.

## Principes

1. **Le `domain` ne dépend d'aucune couche externe** (ni Flutter, ni Dio, ni Drift). C'est le noyau métier, 100 % Dart pur.
2. **`data` implémente les contrats du `domain`** (repositories abstraits) et connaît les sources (API, cache, BDD).
3. **`presentation` consomme des use cases ou providers Riverpod**, jamais directement les sources.
4. **Riverpod est la seule sorte d'injection de dépendances** — pas de `GetIt`, pas de singleton maison.
5. **Un bug dans une feature ne doit pas en casser une autre** : pas de dépendance croisée entre features. Toute logique partagée remonte dans `core/`.

## Arborescence `lib/`

```
lib/
├── main.dart                    # entrée, bootstrapping ProviderScope
├── app/
│   ├── app.dart                 # widget racine MaterialApp.router
│   └── router/
│       ├── app_router.dart      # configuration go_router
│       └── routes.dart          # enum / constantes des routes
├── core/
│   ├── error/                   # Failure, AppException
│   ├── network/                 # client dio, intercepteurs
│   ├── providers/               # providers globaux (dio, env, logger)
│   ├── theme/                   # ThemeData light/dark, tokens
│   └── utils/                   # extensions, helpers transverses
└── features/
    └── home/
        ├── data/
        │   ├── datasources/     # HomeRemoteDataSource (dio), local si besoin
        │   ├── models/          # DTO ↔ API (freezed + json_serializable)
        │   └── repositories/    # HomeRepositoryImpl : implémente le contrat
        ├── domain/
        │   ├── entities/        # Entités métier (freezed)
        │   ├── repositories/    # Contrats abstraits
        │   └── usecases/        # Un fichier = un cas d'usage (optionnel)
        └── presentation/
            ├── providers/       # Riverpod (NotifierProvider, AsyncNotifier)
            ├── screens/         # Pages (Scaffold complets)
            └── widgets/         # Widgets réutilisables de la feature
```

## Flux d'un appel typique

```
[UI Screen]
    ↓ consume
[Riverpod Provider / Notifier]
    ↓ appelle
[UseCase ou Repository (domain)]
    ↓ via contrat
[RepositoryImpl (data)]
    ↓ orchestre
[RemoteDataSource (dio) / LocalDataSource (drift)]
    ↓ retourne
[Model DTO] → mapper → [Entity domain]
    ↑ remonte
[AsyncValue<T> consommé par l'UI]
```

## Gestion des erreurs

- Domain : `Failure` (sealed class) — pas d'exception qui fuit dans l'UI.
- Data : attrape `DioException`, `FormatException`, erreurs BDD → renvoie un `Failure` adapté (`NetworkFailure`, `ServerFailure`, `CacheFailure`, …).
- Presentation : consomme un `AsyncValue<T>` et switche sur `data / loading / error`.

## Factorisation UI (règle forte)

Tout bloc visuel identifiable (carte de contenu, loader, en-tête, message d'erreur, formulaire, bouton personnalisé, etc.) vit **dans son propre fichier widget**, avec un nom qui dit **ce qu'il est et ce qu'il fait**. On ne duplique jamais un bout d'UI d'un écran à l'autre : s'il existe déjà un widget qui fait la chose, on le réutilise ; sinon on le crée au bon endroit.

- **Widget propre à une feature** → `lib/features/<feature>/presentation/widgets/<nom_widget>.dart`
- **Widget transverse à plusieurs features** → `lib/core/ui/widgets/<nom_widget>.dart`
- **Un fichier = un widget public**, nommage `snake_case` pour le fichier, `PascalCase` pour la classe. Exemples : `centered_loader.dart` / `CenteredLoader`, `error_message_view.dart` / `ErrorMessageView`, `home_welcome_view.dart` / `HomeWelcomeView`.
- Avant de créer un widget, **chercher si l'équivalent existe déjà** sous `core/ui/widgets/` ou dans la feature courante. Dédoublonner immédiatement si on constate une duplication.
- Un widget passe ses dépendances **en paramètres** (data, callbacks), il ne va **jamais** chercher lui-même dans Riverpod sauf s'il est explicitement typé en `ConsumerWidget` pour une raison claire. Préférer `Consumer` ponctuel quand on a besoin d'un provider à l'intérieur d'un petit widget.

## Conventions

- **Nommage de fichiers** : `snake_case.dart`. Un fichier = une classe publique (sauf freezed/part).
- **Suffixes** :
  - `*_screen.dart` pour les pages,
  - `*_notifier.dart` pour les notifiers Riverpod,
  - `*_repository.dart` (contrat) et `*_repository_impl.dart` (impl data),
  - `*_remote_data_source.dart`, `*_local_data_source.dart`,
  - `*_model.dart` (DTO data), `*_entity.dart` seulement si ambiguïté.
- **Riverpod** : préférer `@riverpod` + code generation à l'écriture manuelle.
- **Textes français** : tutoiement poli (« tu ») — jamais de « vous » côté UI.

## Ajout d'une nouvelle feature

1. Créer `lib/features/<nom>/` avec les 3 sous-dossiers `data/domain/presentation`.
2. Partir du `domain` : définir les entités, les contrats de repository, éventuellement les use cases.
3. Implémenter côté `data` (model, mapper, data source, repository impl) + provider Riverpod qui expose le repo.
4. Construire la couche `presentation` : notifier, screen, widgets.
5. Déclarer la route dans `lib/app/router/app_router.dart`.
6. Tester (au minimum le repository et le notifier).
7. Documenter dans `CHANGELOG.md` et bumper la version (cf. `VERSIONING.md`).

## Tests

- `test/features/<feature>/` miroite la structure de `lib/features/<feature>/`.
- Priorités : repositories (data), notifiers (presentation), use cases (domain).
- Mocks via `mocktail` à ajouter dès qu'un test en a besoin (ne pas l'ajouter d'avance).
