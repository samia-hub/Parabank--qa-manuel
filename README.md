# Test manuel d'une banque en ligne : ParaBank

Projet personnel de QA manuel, du plan de test au bilan, sur le site de démonstration [ParaBank](https://parabank.parasoft.com).

**Résultat : 67 cas de test, 64 exécutés, 17 bugs signalés.** Le plus grave : un virement à 3 décimales rend les comptes du client inaccessibles.

## Contenu

| Étape | Livrable |
|---|---|
| 1. Préparer | [Plan de test](docs/01-plan-de-test.md) |
| 2. Décrire le besoin | [10 user stories](user-stories.csv) |
| 3. Concevoir | [67 cas de test](docs/03-cas-de-test.md) |
| 4. Exécuter | [Résultats](xray/resultats-execution.csv) |
| 5. Tester l'API | [20 tests](api/tests-api.md) |
| 6. Contrôler les données | [12 requêtes SQL](sql/requetes.sql), |
| 7. Signaler | [17 fiches de bugs](docs/04-fiches-de-bugs.md),|
| 8. Conclure | [Bilan de test](docs/05-bilan-de-test.md) |

## Outils

Jira, Xray, Postman, SQL , Chrome DevTools.

