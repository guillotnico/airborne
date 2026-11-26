# Gestion de version — airborne

Cette politique s'inspire de l'article de Nicolas Hachet, [Comment gérer la version d'un logiciel ?](https://www.nicolashachet.com/), adapté à ce projet Flutter + Shorebird.

## Format retenu

```
MAJEUR . MINEUR . RÉVISION [ - ÉTAT ] + BUILD_NUMBER
```

Exemple complet : `0.3.1-beta+42`

Où :

| Composant      | Rôle                                                                                     |
| -------------- | ---------------------------------------------------------------------------------------- |
| `MAJEUR`       | Lot de fonctionnalités structurant (nouvelle grosse feature, refonte, rupture d'API).    |
| `MINEUR`       | Lot de fonctionnalités mineur (ajout de feature non rupture).                            |
| `RÉVISION`     | Correctifs, améliorations, petits ajustements sans changement fonctionnel.               |
| `ÉTAT`         | Étape du cycle de vie (optionnel pour une version stable).                               |
| `BUILD_NUMBER` | Entier croissant, utilisé pour les stores (`versionCode` Android, `CFBundleVersion` iOS). |

Le `pubspec.yaml` utilise la forme `X.Y.Z+N`. L'état est encodé dans `X.Y.Z-etat+N` (ex. `0.3.0-beta+12`).

## États du cycle de vie

| État                | Exemple              | Quand                                                                       |
| ------------------- | -------------------- | --------------------------------------------------------------------------- |
| `dev`               | `0.3.1-dev+10`       | Développement en cours, usage interne, non livré.                           |
| `alpha`             | `0.3.1-alpha+11`     | POC / fonctionnalités partielles, bugs attendus.                            |
| `beta`              | `0.3.1-beta+12`      | Fonctionnalités quasi complètes, testeurs restreints, bugs possibles.       |
| `rc1`, `rc2`…       | `0.3.1-rc1+13`       | Version terminée en test de non-régression.                                 |
| *(aucun / stable)*  | `0.3.1+14`           | Version stable, publiable en production.                                    |

## Règles de bump

À chaque **modification significative** du code, on bump + on commit :

- **Correctif / lint / petit refactor sans changement de comportement visible** → bump `RÉVISION`.
- **Nouvelle fonctionnalité non structurante** → bump `MINEUR`, remettre `RÉVISION` à 0.
- **Rupture d'API, refonte majeure, nouveau cycle produit** → bump `MAJEUR`, remettre `MINEUR` et `RÉVISION` à 0.
- **Changement d'état de cycle** (ex. `dev` → `beta`) → on conserve la version et on change le suffixe.
- **À chaque build livré** (CI, store, Shorebird patch) → incrémenter `BUILD_NUMBER`.

## Exemples d'évolution

```
0.1.0-dev+1        première coquille du projet
0.1.0-dev+2        scaffold Clean Archi + deps
0.1.1-dev+3        correction d'un bug de router
0.2.0-dev+4        ajout de la feature "profil"
0.2.0-alpha+5      première passe de POC du profil
0.2.0-beta+6       profil fonctionnel, en test interne
0.2.0-rc1+7        gel de scope, correction des bugs bloquants
0.2.0+8            release stable
0.2.1+9            hotfix
1.0.0-beta+10      refonte complète du home, beta publique
1.0.0+11           release stable grand public
```

## Workflow git lié au bump

Un bump = un commit dédié, ciblé sur `pubspec.yaml` + `CHANGELOG.md`, avec le pattern :

```
chore(release): bump 0.2.0-beta+6
```

Un change fonctionnel peut être groupé avec son bump dans le même commit si cela reste lisible, sinon deux commits séparés. Le `CHANGELOG.md` est mis à jour **dans le même commit que le bump**.

## Shorebird et code push

Les patches Shorebird n'augmentent pas le `BUILD_NUMBER` du store mais produisent leur propre identifiant côté Shorebird. On peut toutefois bumper la `RÉVISION` dans `pubspec.yaml` pour rester cohérent entre le code et l'historique de patches.
