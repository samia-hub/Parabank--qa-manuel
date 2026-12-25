# Plan de test : ParaBank

## Objectif

Vérifier que les fonctions principales de la banque en ligne ParaBank respectent les règles décrites dans les [user stories](02-user-stories.md), et signaler les défauts trouvés.

## Périmètre

| Inclus | Exclu |
|---|---|
| Inscription, connexion, comptes, virements, factures, recherche, prêts, profil | Page d'administration : ses actions touchent tous les utilisateurs du site |
| Services API liés à ces fonctions | Tests de charge et tests d'intrusion |
| Contrôles SQL sur une base d'entraînement locale | Vraie base de données de ParaBank : elle n'est pas accessible |

## Types de test

- **Fonctionnel** : chaque règle a un cas valide et un cas d'erreur.
- **Valeurs limites et classes d'équivalence** : montants négatifs, nuls, vides, trop grands, 2 et 3 décimales.
- **API** : codes HTTP, contenu des réponses et mêmes règles que sur le site.
- **Données** : 12 requêtes SQL de contrôle.
- **Compatibilité et accessibilité** : 3 cas prévus, à exécuter.

Tous les tests sont manuels. Le projet ne contient aucun script d'automatisation.

## Outils

| Outil | Usage |
|---|---|
| Jira | User stories et bugs |
| Xray | Cas de test, exécution et couverture |
| Postman | Tests d'API |
| SQLite et DBeaver | Contrôles SQL |
| Chrome DevTools | Codes HTTP et affichage mobile |

## Environnement et données

- Site : https://parabank.parasoft.com
- Données fictives uniquement : aucune vraie identité et aucun mot de passe réel.
- Chaque nouveau client reçoit un compte courant. Pendant l'exécution, son solde de départ était de 515,50 $.

## Critères

- **Entrée** : site accessible, user stories écrites, client de test créé.
- **Sortie** : tous les cas de priorité haute exécutés, chaque échec relié à une fiche de bug, bilan rédigé.

## Risques

| Risque | Réponse |
|---|---|
| Le site est public et sa base peut être réinitialisée à tout moment. Des comptes ont disparu pendant une première exécution. | Créer un client neuf au début de chaque série |
| Le test TC-25 rend le client de test inutilisable | Le faire en dernier, avec un client jetable |
| Il n'existe pas de cahier des charges officiel | Noter les règles comme hypothèses et les faire confirmer |
