# Changelog

Toutes les évolutions notables du projet airborne sont consignées ici.
Le format s'inspire de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) et la stratégie de version suit [VERSIONING.md](./VERSIONING.md).

## [Non publié]

## [0.1.1-dev+3] — 2026-11-26

### Ajouté

- Règle de factorisation UI documentée dans `ARCHITECTURE.md` et `CONTRIBUTING.md` : un bloc d'UI identifiable vit dans son propre fichier widget avec un nom explicite.
- Widgets transverses `CenteredLoader` et `ErrorMessageView` sous `lib/core/ui/widgets/`.
- Widget `HomeWelcomeView` sous `lib/features/home/presentation/widgets/`.

### Modifié

- `HomeScreen` refactoré pour consommer les widgets factorisés plutôt que du code inline.
- `app_router.dart` utilise `ErrorMessageView` pour la page 404.
- `analysis_options.yaml` : `custom_lint` désactivé temporairement (incompatible avec `analyzer` à jour).

## [0.1.0-dev+2] — 2026-11-26

### Ajouté

- Scaffold Clean Architecture : `lib/app`, `lib/core`, `lib/features/home`.
- Navigation `go_router` avec route `/` sur `HomeScreen`.
- Gestion d'état `flutter_riverpod` + code generation (`riverpod_generator`).
- Classes de données immutables avec `freezed` et `json_serializable`.
- Client HTTP `dio` avec provider Riverpod et intercepteur de log.
- Modèle d'erreur `Failure` + `AppException` dans `core/error`.
- Thème Material 3 clair par défaut.
- Documentation projet : `README.md`, `ARCHITECTURE.md`, `VERSIONING.md`, `CONTRIBUTING.md`, `CHANGELOG.md`.

### Modifié

- `pubspec.yaml` : ajout des dépendances clean archi, bump de version à `0.1.0-dev+2`.

## [0.1.0-dev+1] — 2026-11-26

### Ajouté

- Création du projet Flutter de base via `flutter create`.
