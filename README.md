# airborne

Application Flutter avec Shorebird code push, bâtie en **Clean Architecture**, état géré par **Riverpod**, navigation **go_router**.

## Stack

| Besoin              | Choix                                                      |
| ------------------- | ---------------------------------------------------------- |
| Gestion d'état      | `flutter_riverpod` + code generation (`riverpod_generator`) |
| Navigation          | `go_router`                                                |
| HTTP                | `dio`                                                      |
| Data classes        | `freezed` + `json_serializable`                            |
| BDD locale (option) | `drift` (à ajouter si besoin)                              |
| Code push           | Shorebird                                                  |

## Prérequis

- Flutter SDK (canal `stable`) compatible `sdk: ^3.13.7`
- Dart ≥ 3.1
- `dart` et `flutter` dans le `PATH`

## Démarrage rapide

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Watch mode pour la code generation (Riverpod / Freezed / json)

```bash
dart run build_runner watch --delete-conflicting-outputs
```

## Qualité

```bash
flutter analyze
dart format .
dart run custom_lint
flutter test
```

## Documentation du projet

- [ARCHITECTURE.md](./ARCHITECTURE.md) — découpage Clean Architecture et conventions de dossier
- [VERSIONING.md](./VERSIONING.md) — règles de versionning (inspirées de Nicolas Hachet)
- [CONTRIBUTING.md](./CONTRIBUTING.md) — workflow de contribution, commits et code generation
- [CHANGELOG.md](./CHANGELOG.md) — historique des versions

## Licence

Propriétaire — © Nicolas GUILLOT.