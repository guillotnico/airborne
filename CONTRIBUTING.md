# Guide de contribution — airborne

## Workflow

1. Partir de la branche `main` à jour.
2. Créer une branche `feat/<sujet>`, `fix/<sujet>`, `chore/<sujet>` ou `refactor/<sujet>`.
3. Coder, bumper la version (cf. [VERSIONING.md](./VERSIONING.md)), mettre à jour `CHANGELOG.md`.
4. Lancer la qualité locale (voir ci-dessous) avant de pousser.
5. Ouvrir une Pull Request descriptive.

## Commits

Format Conventional Commits, en impératif court :

```
feat(home): ajoute l'écran liste des vols
fix(router): corrige le fallback 404
chore(release): bump 0.2.0-beta+6
refactor(core/network): isole l'intercepteur de log
docs(architecture): clarifie le flux data → domain
test(home): ajoute les tests du HomeNotifier
```

Règle importante : **chaque modification qui change le comportement ou la structure déclenche un bump + un commit**. On ne laisse pas s'accumuler des changements sans snapshot versionné.

## Code generation

Après toute modification d'un fichier annoté `@riverpod`, `@freezed`, `@JsonSerializable` :

```bash
dart run build_runner build --delete-conflicting-outputs
```

Ou en watch mode pendant le dev :

```bash
dart run build_runner watch --delete-conflicting-outputs
```

Les fichiers générés (`*.freezed.dart`, `*.g.dart`) sont **commités** — simplifie la revue et le build CI.

## Qualité locale avant commit

```bash
flutter analyze
dart format --set-exit-if-changed .
dart run custom_lint
flutter test
```

Un commit n'est pas « prêt » tant que ces quatre commandes ne passent pas.

## Factorisation UI

Règle forte (voir `ARCHITECTURE.md`) : chaque bloc d'UI identifiable va dans son propre fichier widget avec un nom explicite. Avant de dupliquer du code d'écran en écran, on cherche le widget existant, on le réutilise. S'il n'existe pas, on le crée au bon endroit (`features/<f>/presentation/widgets/` ou `core/ui/widgets/`).

## Conventions de code

- Lints : `flutter_lints` + `riverpod_lint`. Ne jamais ignorer un lint sans justification en commentaire.
- Imports : relatifs **à l'intérieur d'une feature**, absolus (`package:airborne/...`) depuis l'extérieur.
- Pas de `print` en prod — passer par le logger (futur `core/utils/logger.dart`).
- Pas de `BuildContext` passé aux notifiers Riverpod.
- Textes UI français : tutoiement poli (« tu »), sans em-dash (`—`) dans les chaînes affichées.

## Ajouter une dépendance

Toujours récupérer la **dernière version publiée** sur `pub.dev` au moment de l'ajout, via la page `https://pub.dev/packages/<nom>/install`, section `dependencies:`. Ne pas deviner une version ni reprendre de mémoire une version ancienne.

```yaml
dependencies:
  <nom>: ^X.Y.Z   # version issue de pub.dev au moment de l'ajout
```

Ne pas bumper agressivement un package déjà présent sans raison explicite.

## Tests

```bash
flutter test                                # tous les tests
flutter test test/features/home             # une feature
flutter test --coverage                     # avec couverture
```

Priorité des tests : repositories (data), notifiers (presentation), use cases (domain).
