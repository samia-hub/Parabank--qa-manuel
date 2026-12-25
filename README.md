# Test manuel d'une banque en ligne : ParaBank

Projet personnel de QA manuel, du plan de test au bilan, sur le site de démonstration [ParaBank](https://parabank.parasoft.com).

**Résultat : 67 cas de test, 64 exécutés, 17 bugs signalés.** Le plus grave : un virement à 3 décimales rend les comptes du client inaccessibles.

![Le mot de passe s'affiche en clair](captures/LOOKUP-ok.png)

*BUG-03 : la page « Forgot login info? » affiche le mot de passe en clair (client fictif).*

## Contenu

| Étape | Livrable |
|---|---|
| 1. Préparer | [Plan de test](docs/01-plan-de-test.md) |
| 2. Décrire le besoin | [10 user stories](docs/02-user-stories.md), [import Jira](jira/user-stories.csv) |
| 3. Concevoir | [67 cas de test](docs/03-cas-de-test.md), [import Xray](xray/cas-de-test-xray.csv) |
| 4. Exécuter | [Résultats](xray/resultats-execution.csv) |
| 5. Tester l'API | [20 tests](api/tests-api.md), [collection Postman](api/parabank.postman_collection.json) |
| 6. Contrôler les données | [12 requêtes SQL](sql/requetes.sql), [résultats](sql/resultats.md) |
| 7. Signaler | [17 fiches de bugs](docs/04-fiches-de-bugs.md), [import Jira](jira/bugs.csv) |
| 8. Conclure | [Bilan de test](docs/05-bilan-de-test.md) |

## Outils

Jira, Xray, Postman, SQL (SQLite et DBeaver), Chrome DevTools.

## Méthode

- Tous les tests se jouent à la main : le dépôt ne contient aucun script d'automatisation.
- Les cas de test, les fiches de bugs et la première exécution du 21/12/2026 ont été préparés avec l'aide d'une IA (Claude).
- Mes propres exécutions sont notées dans les colonnes « Mon résultat » de [resultats-execution.csv](xray/resultats-execution.csv).
- Les données sont fictives. La base SQL est une base d'entraînement, pas celle de ParaBank.
