# Fiches de bugs

17 bugs observés le 21/12/2026. Environnement : https://parabank.parasoft.com, Chrome 159, 21/12/2026.

ParaBank est un site de démonstration : certains défauts sont probablement volontaires. Les règles attendues viennent des [user stories](02-user-stories.md), écrites pour cet exercice.

## BUG-01 : Virement : un montant à 3 décimales rend les comptes inaccessibles

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Bloquante | Highest | US-05 | TC-25 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-25)**

1. Ouvrir « Transfer Funds »
2. Saisir le montant, choisir A vers B, cliquer sur « Transfer » (Montant : 10.555)
3. Ouvrir « Accounts Overview »

**Attendu :** Montant refusé avec un message

**Obtenu**

- TC-25 : Virement accepté, puis « Accounts Overview » et l'API renvoient une erreur 500 pour les deux comptes. Reproduit avec 2 clients pour 10.555 et 1 client pour 0.001.

**Impact :** Le client ne peut plus consulter ses comptes.

![TC-25](../captures/OVER-apres-3dec-i.png)

## BUG-02 : API : les données d'un client sont lisibles sans authentification

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | Highest | US-10 | API-04 |

**Précondition :** Variables Postman remplies. Comptes A et B existants.

**Étapes (API-04)**

1. Envoyer GET {{baseUrl}}/customers/{{customerId}}

**Attendu :** 401 ou 403 sans authentification

**Obtenu**

- API-04 : 200, nom, adresse, téléphone et SSN renvoyés sans jeton ni cookie.

**Impact :** Toute personne qui connaît ou devine un numéro de client peut lire son nom, son adresse et son SSN.

## BUG-03 : Identifiants oubliés : le mot de passe s'affiche en clair

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | Highest | US-02 | TC-12 |

**Précondition :** Client existant avec un SSN unique, déconnecté.

**Étapes (TC-12)**

1. Cliquer sur « Forgot login info? »
2. Saisir les informations exactes du client, puis valider (Mêmes données qu'à l'inscription)

**Attendu :** Procédure de réinitialisation, sans afficher le mot de passe

**Obtenu**

- TC-12 : La page affiche l'identifiant et le mot de passe en clair, et connecte le client.

**Impact :** Le mot de passe peut être lu à l'écran, et il est donc récupérable par le système.

![TC-12](../captures/LOOKUP-ok.png)

## BUG-04 : Virement : un montant négatif est accepté et inverse le virement

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | High | US-05 | TC-19, API-10 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-19)**

1. Ouvrir « Transfer Funds »
2. Saisir le montant, choisir A vers B, cliquer sur « Transfer » (Montant : -50)
3. Ouvrir « Accounts Overview »

**Attendu :** Virement refusé avec un message, soldes inchangés

**Obtenu**

- TC-19 : « Transfer Complete! ». A gagne 50 $ et B perd 50 $.
- API-10 : 200, « Successfully transferred $-25 ».

**Impact :** L'argent part du compte cible vers le compte source.

![TC-19](../captures/TRF-neg.png)

## BUG-05 : Virement : un montant supérieur au solde est accepté

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | High | US-05 | TC-23, API-11 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $. (A à 404,95 $ pendant l'exécution)

**Étapes (TC-23)**

1. Ouvrir « Transfer Funds »
2. Saisir le montant, choisir A vers B, cliquer sur « Transfer » (Montant : 999999)
3. Ouvrir « Accounts Overview »

**Attendu :** Virement refusé pour solde insuffisant

**Obtenu**

- TC-23 : Virement accepté. Le compte A passe à -999 594,05 $.
- API-11 : 200. Compte A à -99 583,50 $.

**Impact :** Un client peut virer de l'argent qu'il n'a pas. À confirmer : un découvert est-il autorisé ?

![TC-23](../captures/TRF-decouvert.png)

## BUG-06 : Paiement : un montant négatif crédite le compte du client

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | High | US-06 | TC-30 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-30)**

1. Ouvrir « Bill Pay » et remplir le bénéficiaire (EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345)
2. Saisir le montant, choisir le compte A, cliquer sur « Send Payment » (Montant : -20)
3. Ouvrir « Accounts Overview »

**Attendu :** Paiement refusé avec un message, solde inchangé

**Obtenu**

- TC-30 : Paiement confirmé et compte A crédité de 20 $ (de 395,50 $ à 415,50 $).

**Impact :** Un client peut augmenter son solde sans limite.

![TC-30](../captures/PAY-neg.png)

## BUG-07 : Paiement : un montant supérieur au solde est accepté

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | High | US-06 | TC-32 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-32)**

1. Ouvrir « Bill Pay » et remplir le bénéficiaire (EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345)
2. Saisir le montant, choisir le compte A, cliquer sur « Send Payment » (Montant : 99999)
3. Ouvrir « Accounts Overview »

**Attendu :** Paiement refusé pour solde insuffisant

**Obtenu**

- TC-32 : Paiement accepté. Le compte A passe à -99 583,50 $.

**Impact :** Le compte devient très négatif. À confirmer : un découvert est-il autorisé ?

![TC-32](../captures/PAY-decouvert.png)

## BUG-08 : Ouverture de compte acceptée avec un solde insuffisant

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Majeure | Medium | US-04 | TC-17 |

**Précondition :** Compte A avec moins de 100 $ (-84,50 $ pendant l'exécution).

**Étapes (TC-17)**

1. Ouvrir un compte CHECKING depuis le compte A (Type : CHECKING)

**Attendu :** Ouverture refusée avec un message, solde inchangé

**Obtenu**

- TC-17 : Compte ouvert. Le solde du compte A passe de -84,50 $ à -184,50 $.

**Impact :** Le compte source devient encore plus négatif.

![TC-17](../captures/OPEN-decouvert.png)

## BUG-09 : API : un dépôt négatif est accepté

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Critique | High | US-10 | API-16 |

**Précondition :** Variables Postman remplies. Comptes A et B existants.

**Étapes (API-16)**

1. Envoyer POST {{baseUrl}}/deposit?accountId={{accountB}}&amount=-100

**Attendu :** Code 4xx, solde inchangé

**Obtenu**

- API-16 : 200, « Successfully deposited $-100 ».

**Impact :** Un dépôt peut retirer de l'argent.

## BUG-10 : Montant vide ou invalide : erreur interne au lieu d'un message clair

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Majeure | Medium | US-05 | TC-21, TC-22, TC-27, TC-41 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-21)**

1. Ouvrir « Transfer Funds »
2. Saisir le montant, choisir A vers B, cliquer sur « Transfer » (Montant : (vide))
3. Ouvrir « Accounts Overview »

**Attendu :** Un message demande le montant

**Obtenu**

- TC-21 : Page « An internal error has occurred and has been logged. » Soldes inchangés.
- TC-22 : Page « An internal error has occurred and has been logged. » Soldes inchangés.
- TC-27 : Page « An internal error has occurred and has been logged. » Soldes inchangés.
- TC-41 : Page « An internal error has occurred and has been logged. »

**Impact :** Le client ne sait pas quoi corriger. Concerne le virement et le prêt.

![TC-21](../captures/TRF-vide.png)

![TC-22](../captures/TRF-alpha.png)

![TC-27](../captures/TRF-virgule.png)

![TC-41](../captures/LOAN-vide.png)

## BUG-11 : Virement et paiement de 0 $ acceptés

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Mineure | Low | US-05 | TC-20, TC-31 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-20)**

1. Ouvrir « Transfer Funds »
2. Saisir le montant, choisir A vers B, cliquer sur « Transfer » (Montant : 0)
3. Ouvrir « Accounts Overview »

**Attendu :** Virement refusé avec un message

**Obtenu**

- TC-20 : « Transfer Complete! $0.00 has been transferred ».
- TC-31 : « Bill Payment Complete » pour 0,00 $.

**Impact :** Des opérations sans valeur sont confirmées.

![TC-20](../captures/TRF-zero.png)

![TC-31](../captures/PAY-zero.png)

## BUG-12 : Virement accepté vers le même compte

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Mineure | Low | US-05 | TC-24 |

**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

**Étapes (TC-24)**

1. Ouvrir « Transfer Funds », choisir A comme source et comme cible, puis valider (Montant : 5)

**Attendu :** Virement refusé avec un message

**Obtenu**

- TC-24 : « Transfer Complete! » alors que les deux comptes sont identiques. Solde inchangé.

**Impact :** Une opération inutile est confirmée.

![TC-24](../captures/TRF-meme.png)

## BUG-13 : Page privée sans connexion : erreur 500 au lieu de la page de connexion

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Majeure | Medium | US-02 | TC-11 |

**Précondition :** Client connecté.

**Étapes (TC-11)**

1. Cliquer sur « Log Out »
2. Ouvrir directement l'adresse /parabank/overview.htm

**Attendu :** Redirection vers la connexion, avec un message clair

**Obtenu**

- TC-11 : L'accès est bien bloqué, mais la page renvoie une erreur 500 : « An internal error has occurred and has been logged. »

**Impact :** Le client croit à une panne après une session terminée.

![TC-11](../captures/LOGOUT-back.png)

## BUG-14 : API : virement sans montant renvoie une erreur 500 en HTML

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Majeure | Medium | US-10 | API-12 |

**Précondition :** Variables Postman remplies. Comptes A et B existants.

**Étapes (API-12)**

1. Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}

**Attendu :** 400 et message sur le paramètre manquant

**Obtenu**

- API-12 : 500 et une page HTML d'erreur.

**Impact :** L'application partenaire ne peut pas comprendre l'erreur.

## BUG-15 : Inscription : un mot de passe d'un caractère est accepté

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Majeure | Medium | US-01 | TC-05 |

**Précondition :** Aucune.

**Étapes (TC-05)**

1. Remplir le formulaire avec un mot de passe très court, puis valider (Mot de passe : a)

**Attendu :** Mot de passe refusé avec un message

**Obtenu**

- TC-05 : Le client est créé et connecté.

**Impact :** Les comptes sont faciles à pirater.

![TC-05](../captures/REG-1car.png)

## BUG-16 : Inscription : des lettres sont acceptées dans le code postal, le téléphone et le SSN

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Mineure | Low | US-01 | TC-06 |

**Précondition :** Aucune.

**Étapes (TC-06)**

1. Remplir ces trois champs avec des lettres, puis valider (Code postal abcde, téléphone telephone, SSN abc)

**Attendu :** Format refusé avec un message

**Obtenu**

- TC-06 : Le client est créé et connecté.

**Impact :** Des données inutilisables sont enregistrées.

![TC-06](../captures/REG-alpha.png)

## BUG-17 : Recherche : aucun message pour une date invalide ou une période inversée

| Gravité | Priorité Jira | Story | Tests |
|---|---|---|---|
| Mineure | Low | US-07 | TC-37, TC-38 |

**Précondition :** Client connecté.

**Étapes (TC-37)**

1. Ouvrir « Find Transactions » et choisir le compte A
2. Remplir « Find by Date » et cliquer sur « Find Transactions » (99-99-2026)

**Attendu :** Un message signale la date invalide

**Obtenu**

- TC-37 : Tableau vide, sans message.
- TC-38 : Tableau vide, sans message.

**Impact :** Le client croit qu'il n'a aucune opération.

![TC-37](../captures/FIND-datefaux.png)

![TC-38](../captures/FIND-inverse.png)
