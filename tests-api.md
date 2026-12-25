# Tests d'API

Adresse de base : `https://parabank.parasoft.com/parabank/services/bank`

| Test | Requête | Attendu | Résultat | Observé | Bug |
|---|---|---|---|---|---|
| API-01 Connexion valide | `GET /login/{{username}}/{{password}}` | 200 et les données du client | PASS | 200, données du client. Remarque : le mot de passe circule dans l'adresse. |  |
| API-02 Connexion avec un mauvais mot de passe | `GET /login/{{username}}/mauvais` | Code 4xx et message d'erreur | PASS | 400, « Invalid username and/or password ». Remarque : 401 serait plus précis. |  |
| API-03 Lire un client | `GET /customers/{{customerId}}` | 200 et les données du client | PASS | 200, données exactes. |  |
| API-04 Lire un client sans authentification | `GET /customers/{{customerId}}` | 401 ou 403 sans authentification | FAIL | 200, nom, adresse, téléphone et SSN renvoyés sans jeton ni cookie. | BUG-02 |
| API-05 Lire un client inexistant | `GET /customers/99999999` | Code 4xx et message d'erreur | PASS | 400, « Could not find customer #99999999 ». Remarque : 404 serait plus précis. |  |
| API-06 Lister les comptes d'un client | `GET /customers/{{customerId}}/accounts` | 200 et les deux comptes | PASS | 200, compte A 415,50 $ et compte B 100 $. |  |
| API-07 Lire un compte | `GET /accounts/{{accountA}}` | 200, solde identique au site | PASS | 200, solde 415,50 $. |  |
| API-08 Lire un compte inexistant | `GET /accounts/99999999` | Code 4xx et message d'erreur | PASS | 400, « Could not find account #99999999 ». |  |
| API-09 Virement valide de 25 $ | `POST /transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=25` | 200, compte A débité de 25 $ | PASS | 200. Compte A : de 415,50 $ à 390,50 $. |  |
| API-10 Virement avec un montant négatif | `POST /transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=-25` | Code 4xx, soldes inchangés | FAIL | 200, « Successfully transferred $-25 ». | BUG-04 |
| API-11 Virement supérieur au solde | `POST /transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=99999` | Code 4xx, soldes inchangés | FAIL | 200. Compte A à -99 583,50 $. | BUG-05 |
| API-12 Virement sans le paramètre amount | `POST /transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}` | 400 et message sur le paramètre manquant | FAIL | 500 et une page HTML d'erreur. | BUG-14 |
| API-13 Virement vers un compte inexistant | `POST /transfer?fromAccountId={{accountA}}&toAccountId=99999999&amount=1` | Code 4xx et message d'erreur | PASS | 400, « Could not find account number ... ». |  |
| API-14 Virement avec la méthode GET | `GET /transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=1` | 405 | PASS | 405. |  |
| API-15 Dépôt de 100 $ | `POST /deposit?accountId={{accountB}}&amount=100` | 200 et confirmation | PASS | 200, « Successfully deposited $100 ». |  |
| API-16 Dépôt négatif | `POST /deposit?accountId={{accountB}}&amount=-100` | Code 4xx, solde inchangé | FAIL | 200, « Successfully deposited $-100 ». | BUG-09 |
| API-17 Ouvrir un compte épargne | `POST /createAccount?customerId={{customerId}}&newAccountType=1&fromAccountId={{accountB}}` | 200 et un nouveau compte SAVINGS | PASS | 200, nouveau compte SAVINGS. |  |
| API-18 Rechercher les opérations par montant | `GET /accounts/{{accountA}}/transactions/amount/25` | 200 et l'opération de 25 $ | PASS | 200, une opération de 25 $. |  |
| API-19 Demander un prêt | `POST /requestLoan?customerId={{customerId}}&amount=100&downPayment=10&fromAccountId={{accountB}}` | 200 et une décision | PASS | 200, approved = true. |  |
| API-20 Payer une facture | `POST /billpay?accountId={{accountB}}&amount=5` | 200 et le détail du paiement | PASS | 200, bénéficiaire et montant exacts. |  |
