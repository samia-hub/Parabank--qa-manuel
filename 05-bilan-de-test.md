# Bilan de test

**Conclusion : la version testée n'est pas prête pour une mise en production.** Des défauts critiques touchent les virements, les paiements et la protection des données.

Exécution du 21/12/2026 sur https://parabank.parasoft.com, avec Chrome 159.

## Résultats

| | Total | Réussis | Échoués | À exécuter |
|---|---|---|---|---|
| Site | 47 | 25 | 19 | 3 |
| API | 20 | 15 | 5 | 0 |
| **Total** | **67** | **40** | **24** | **3** |

Taux de réussite : 62 % des 64 tests exécutés.

## Bugs

| Gravité | Nombre |
|---|---|
| Bloquante | 1 |
| Critique | 7 |
| Majeure | 5 |
| Mineure | 4 |
| **Total** | **17** |

## Couverture par user story

| Story | Tests | Réussis | Échoués | À exécuter | Bugs |
|---|---|---|---|---|---|
| US-01 Inscription | 6 | 4 | 2 | 0 | BUG-15, BUG-16 |
| US-02 Connexion, déconnexion et identifiants oubliés | 7 | 4 | 2 | 1 | BUG-03, BUG-13 |
| US-03 Consultation des comptes | 4 | 3 | 0 | 1 | Aucun |
| US-04 Ouverture d'un compte | 2 | 1 | 1 | 0 | BUG-08 |
| US-05 Virement entre comptes | 11 | 2 | 8 | 1 | BUG-01, BUG-04, BUG-05, BUG-10, BUG-11, BUG-12 |
| US-06 Paiement d'une facture | 6 | 3 | 3 | 0 | BUG-06, BUG-07, BUG-11 |
| US-07 Recherche d'opérations | 5 | 3 | 2 | 0 | BUG-17 |
| US-08 Demande de prêt | 4 | 3 | 1 | 0 | BUG-10 |
| US-09 Mise à jour du profil | 2 | 2 | 0 | 0 | Aucun |
| US-10 Services API | 20 | 15 | 5 | 0 | BUG-02, BUG-04, BUG-05, BUG-09, BUG-14 |

## À corriger en premier

1. **BUG-01** : un virement à 3 décimales rend les comptes inaccessibles.
2. **BUG-02** : l'API donne les données d'un client sans authentification.
3. **BUG-03** : le mot de passe s'affiche en clair.
4. **BUG-04, BUG-06 et BUG-09** : les montants négatifs sont acceptés.
5. **BUG-05 et BUG-07** : aucun contrôle du solde disponible.

## Recommandations

- Contrôler les montants côté serveur, avec une règle commune au site et à l'API.
- Confirmer avec le responsable du produit si un découvert est autorisé.
- Rejouer les tests échoués après correction, puis les autres tests de virement et de paiement.

## Limites

- Les règles attendues sont des hypothèses, car ParaBank n'a pas de cahier des charges officiel.
- Un seul navigateur a été utilisé. Les tests TC-45 à TC-47 restent à exécuter.
- Les contrôles SQL portent sur une base d'entraînement, pas sur les données de ParaBank.
