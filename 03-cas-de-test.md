# Cas de test

67 cas de test : 47 sur le site et 20 sur l'API. Les résultats sont dans [resultats-execution.csv](../xray/resultats-execution.csv).

## US-01 : Inscription

### TC-01 : Inscription avec des données valides

**Priorité :** Haute  
**Précondition :** Identifiant jamais utilisé.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir la page « Register » |  | Le formulaire s'affiche |
| 2 | Remplir tous les champs et cliquer sur « Register » | Prénom Test, nom Portfolio, 1 rue Demo, Paris, IDF, 75001, SSN 000-00-0000, mot de passe Demo123! | Message de création, client connecté |

**Résultat :** PASS

### TC-02 : Inscription avec tous les champs vides

**Priorité :** Haute  
**Précondition :** Aucune.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Register » et cliquer sur « Register » sans rien saisir |  | Un message d'erreur par champ obligatoire |

**Résultat :** PASS

### TC-03 : Inscription avec deux mots de passe différents

**Priorité :** Moyenne  
**Précondition :** Aucune.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Remplir le formulaire avec deux mots de passe différents, puis valider | Demo123! et Autre1! | Inscription refusée avec un message |

**Résultat :** PASS

### TC-04 : Inscription avec un identifiant déjà pris

**Priorité :** Haute  
**Précondition :** Un client existe avec cet identifiant.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Remplir le formulaire avec le même identifiant, puis valider | Identifiant existant | Inscription refusée avec un message |

**Résultat :** PASS

### TC-05 : Inscription avec un mot de passe d'un caractère

**Priorité :** Moyenne  
**Précondition :** Aucune.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Remplir le formulaire avec un mot de passe très court, puis valider | Mot de passe : a | Mot de passe refusé avec un message |

**Résultat :** FAIL (BUG-15)

### TC-06 : Inscription avec des lettres dans le code postal, le téléphone et le SSN

**Priorité :** Basse  
**Précondition :** Aucune.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Remplir ces trois champs avec des lettres, puis valider | Code postal abcde, téléphone telephone, SSN abc | Format refusé avec un message |

**Résultat :** FAIL (BUG-16)

## US-02 : Connexion, déconnexion et identifiants oubliés

### TC-07 : Connexion avec des identifiants valides

**Priorité :** Haute  
**Précondition :** Client existant, déconnecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Saisir l'identifiant et le mot de passe, cliquer sur « Log In » | Identifiant créé, Demo123! | La page « Accounts Overview » s'ouvre |

**Résultat :** PASS

### TC-08 : Connexion avec un mauvais mot de passe

**Priorité :** Haute  
**Précondition :** Client existant, déconnecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Saisir l'identifiant et un mauvais mot de passe, puis valider | Faux999! | Accès refusé avec un message |

**Résultat :** PASS

### TC-09 : Connexion avec les champs vides

**Priorité :** Moyenne  
**Précondition :** Client déconnecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Cliquer sur « Log In » sans rien saisir |  | Un message demande les identifiants |

**Résultat :** PASS

### TC-10 : Mot de passe avec une casse différente

**Priorité :** Moyenne  
**Précondition :** Client existant avec le mot de passe Demo123!.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Se connecter avec une minuscule à la place de la majuscule | demo123! | Accès refusé avec un message |

**Résultat :** PASS

### TC-11 : Accès à une page privée après déconnexion

**Priorité :** Haute  
**Précondition :** Client connecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Cliquer sur « Log Out » |  | Retour à l'accueil |
| 2 | Ouvrir directement l'adresse /parabank/overview.htm |  | Redirection vers la connexion, avec un message clair |

**Résultat :** FAIL (BUG-13)

### TC-12 : Récupération des identifiants oubliés

**Priorité :** Haute  
**Précondition :** Client existant avec un SSN unique, déconnecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Cliquer sur « Forgot login info? » |  | Le formulaire s'affiche |
| 2 | Saisir les informations exactes du client, puis valider | Mêmes données qu'à l'inscription | Procédure de réinitialisation, sans afficher le mot de passe |

**Résultat :** FAIL (BUG-03)

### TC-47 : Connexion au clavier uniquement

**Priorité :** Basse  
**Précondition :** Client déconnecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Aller aux champs avec Tab, puis valider avec Entrée |  | Le focus est visible et la connexion fonctionne |

**Résultat :** À EXÉCUTER

## US-03 : Consultation des comptes

### TC-13 : Soldes et total des comptes

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Accounts Overview » |  | Les deux comptes et leur total s'affichent |
| 2 | Additionner les soldes | 415,50 + 100 | Le total affiché est 515,50 $ |

**Résultat :** PASS

### TC-14 : Détail des opérations d'un compte

**Priorité :** Haute  
**Précondition :** Compte A avec l'ouverture de B (100 $) et un virement de 50 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Cliquer sur le numéro du compte A |  | Le type, le solde et les opérations s'affichent |

**Résultat :** PASS

### TC-15 : Filtre des opérations par type

**Priorité :** Basse  
**Précondition :** Compte A avec uniquement des débits.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir le compte A, choisir « Credit », cliquer sur « Go » | Type : Credit | Aucun débit n'est affiché |

**Résultat :** PASS

### TC-46 : Affichage des comptes sur un écran de téléphone

**Priorité :** Basse  
**Précondition :** Client connecté, DevTools en mode mobile.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Accounts Overview » en 390 x 844 |  | Tout est lisible sans défilement horizontal |

**Résultat :** À EXÉCUTER

## US-04 : Ouverture d'un compte

### TC-16 : Ouverture d'un compte épargne

**Priorité :** Haute  
**Précondition :** Client connecté avec 515,50 $ sur le compte A.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Open New Account », choisir SAVINGS et le compte A, puis valider | Type : SAVINGS | Un nouveau numéro de compte s'affiche |
| 2 | Ouvrir « Accounts Overview » |  | Compte A : 415,50 $. Nouveau compte : 100 $ |

**Résultat :** PASS

### TC-17 : Ouverture d'un compte avec un solde insuffisant

**Priorité :** Haute  
**Précondition :** Compte A avec moins de 100 $ (-84,50 $ pendant l'exécution).

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir un compte CHECKING depuis le compte A | Type : CHECKING | Ouverture refusée avec un message, solde inchangé |

**Résultat :** FAIL (BUG-08)

## US-05 : Virement entre comptes

### TC-18 : Virement valide de 50 $

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 50 | Message de confirmation. A : 365,50 $, B : 150 $ |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** PASS

### TC-19 : Virement avec un montant négatif

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : -50 | Virement refusé avec un message, soldes inchangés |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-04)

### TC-20 : Virement de 0 $

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 0 | Virement refusé avec un message |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-11)

### TC-21 : Virement sans montant

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : (vide) | Un message demande le montant |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-10)

### TC-22 : Virement avec des lettres dans le montant

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : abc | Un message signale un montant invalide |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-10)

### TC-23 : Virement supérieur au solde

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $. (A à 404,95 $ pendant l'exécution)

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 999999 | Virement refusé pour solde insuffisant |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-05)

### TC-24 : Virement vers le même compte

**Priorité :** Basse  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds », choisir A comme source et comme cible, puis valider | Montant : 5 | Virement refusé avec un message |

**Résultat :** FAIL (BUG-12)

### TC-25 : Virement avec 3 décimales (à faire en dernier, avec un client jetable)

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 10.555 | Montant refusé avec un message |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-01)

### TC-26 : Virement avec 2 décimales

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 10.55 | Virement accepté. A : 404,95 $, B : 110,55 $ |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** PASS

### TC-27 : Virement avec une virgule dans le montant

**Priorité :** Basse  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 10,50 | Montant accepté, ou message qui explique le format |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** FAIL (BUG-10)

### TC-45 : Virement valide sur Firefox ou Edge

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Transfer Funds » |  | Le formulaire de virement s'affiche |
| 2 | Saisir le montant, choisir A vers B, cliquer sur « Transfer » | Montant : 50 | Même résultat que sur Chrome |
| 3 | Ouvrir « Accounts Overview » |  | Les soldes correspondent au résultat attendu |

**Résultat :** À EXÉCUTER

## US-06 : Paiement d'une facture

### TC-28 : Paiement valide de 20 $

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Bill Pay » et remplir le bénéficiaire | EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345 | Les champs acceptent la saisie |
| 2 | Saisir le montant, choisir le compte A, cliquer sur « Send Payment » | Montant : 20 | Paiement confirmé. A : 395,50 $ |
| 3 | Ouvrir « Accounts Overview » |  | Le solde correspond au résultat attendu |

**Résultat :** PASS

### TC-29 : Numéros de compte du bénéficiaire différents

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Remplir « Bill Pay » avec deux numéros différents, puis valider | 12345 et 99999 | Paiement refusé avec un message |

**Résultat :** PASS

### TC-30 : Paiement avec un montant négatif

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Bill Pay » et remplir le bénéficiaire | EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345 | Les champs acceptent la saisie |
| 2 | Saisir le montant, choisir le compte A, cliquer sur « Send Payment » | Montant : -20 | Paiement refusé avec un message, solde inchangé |
| 3 | Ouvrir « Accounts Overview » |  | Le solde correspond au résultat attendu |

**Résultat :** FAIL (BUG-06)

### TC-31 : Paiement de 0 $

**Priorité :** Basse  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Bill Pay » et remplir le bénéficiaire | EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345 | Les champs acceptent la saisie |
| 2 | Saisir le montant, choisir le compte A, cliquer sur « Send Payment » | Montant : 0 | Paiement refusé avec un message |
| 3 | Ouvrir « Accounts Overview » |  | Le solde correspond au résultat attendu |

**Résultat :** FAIL (BUG-11)

### TC-32 : Paiement supérieur au solde

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Bill Pay » et remplir le bénéficiaire | EDF Demo, 2 rue Test, Lyon, RA, 69001, 0200000000, compte 12345 | Les champs acceptent la saisie |
| 2 | Saisir le montant, choisir le compte A, cliquer sur « Send Payment » | Montant : 99999 | Paiement refusé pour solde insuffisant |
| 3 | Ouvrir « Accounts Overview » |  | Le solde correspond au résultat attendu |

**Résultat :** FAIL (BUG-07)

### TC-33 : Paiement avec tous les champs vides

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Bill Pay » et cliquer sur « Send Payment » |  | Un message par champ obligatoire |

**Résultat :** PASS

## US-07 : Recherche d'opérations

### TC-34 : Recherche par montant

**Priorité :** Moyenne  
**Précondition :** Compte A avec un virement de 50 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Find Transactions » et choisir le compte A |  | Le formulaire de recherche s'affiche |
| 2 | Remplir « Find by Amount » et cliquer sur « Find Transactions » | 50 | Seule l'opération de 50 $ s'affiche |

**Résultat :** PASS

### TC-35 : Recherche par date

**Priorité :** Moyenne  
**Précondition :** Compte A avec 2 opérations du jour.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Find Transactions » et choisir le compte A |  | Le formulaire de recherche s'affiche |
| 2 | Remplir « Find by Date » et cliquer sur « Find Transactions » | Date du jour, MM-DD-YYYY | Les 2 opérations du jour s'affichent |

**Résultat :** PASS

### TC-36 : Recherche par période

**Priorité :** Moyenne  
**Précondition :** Compte A avec 2 opérations en décembre 2026.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Find Transactions » et choisir le compte A |  | Le formulaire de recherche s'affiche |
| 2 | Remplir « Find by Date Range » et cliquer sur « Find Transactions » | 12-01-2026 à 12-31-2026 | Les 2 opérations s'affichent |

**Résultat :** PASS

### TC-37 : Recherche avec une date invalide

**Priorité :** Basse  
**Précondition :** Client connecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Find Transactions » et choisir le compte A |  | Le formulaire de recherche s'affiche |
| 2 | Remplir « Find by Date » et cliquer sur « Find Transactions » | 99-99-2026 | Un message signale la date invalide |

**Résultat :** FAIL (BUG-17)

### TC-38 : Recherche avec une période inversée

**Priorité :** Basse  
**Précondition :** Client connecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Find Transactions » et choisir le compte A |  | Le formulaire de recherche s'affiche |
| 2 | Remplir « Find by Date Range » et cliquer sur « Find Transactions » | 12-31-2026 à 01-01-2026 | Un message signale la période incorrecte |

**Résultat :** FAIL (BUG-17)

## US-08 : Demande de prêt

### TC-39 : Demande de prêt acceptée

**Priorité :** Haute  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Request Loan », remplir, choisir le compte A, puis valider | Montant 100, apport 10 | Statut « Approved » et nouveau compte de prêt |
| 2 | Ouvrir « Accounts Overview » |  | A : 405,50 $. Compte de prêt : 100 $ |

**Résultat :** PASS

### TC-40 : Demande de prêt trop élevée

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Demander un prêt très élevé avec un petit apport | Montant 1000000, apport 10 | Statut « Denied » avec une explication |

**Résultat :** PASS

### TC-41 : Demande de prêt avec les champs vides

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Cliquer sur « Apply Now » sans montant ni apport |  | Un message demande les montants |

**Résultat :** FAIL (BUG-10)

### TC-42 : Demande de prêt avec un montant négatif

**Priorité :** Moyenne  
**Précondition :** Client connecté. Compte A (courant) : 415,50 $. Compte B (épargne) : 100 $.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Demander un prêt négatif | Montant -100, apport 10 | Demande refusée, soldes inchangés |

**Résultat :** PASS

## US-09 : Mise à jour du profil

### TC-43 : Modification de la ville

**Priorité :** Moyenne  
**Précondition :** Client connecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Ouvrir « Update Contact Info », changer la ville, puis valider | Lille | Message de confirmation |
| 2 | Rouvrir la page |  | La ville affichée est Lille |

**Résultat :** PASS

### TC-44 : Modification avec un prénom vide

**Priorité :** Basse  
**Précondition :** Client connecté.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Vider le prénom, puis valider |  | Modification refusée avec un message |

**Résultat :** PASS

## US-10 : Services API

### API-01 : API : Connexion valide

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/login/{{username}}/{{password}} |  | 200 et les données du client |

**Résultat :** PASS

### API-02 : API : Connexion avec un mauvais mot de passe

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/login/{{username}}/mauvais |  | Code 4xx et message d'erreur |

**Résultat :** PASS

### API-03 : API : Lire un client

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/customers/{{customerId}} |  | 200 et les données du client |

**Résultat :** PASS

### API-04 : API : Lire un client sans authentification

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/customers/{{customerId}} |  | 401 ou 403 sans authentification |

**Résultat :** FAIL (BUG-02)

### API-05 : API : Lire un client inexistant

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/customers/99999999 |  | Code 4xx et message d'erreur |

**Résultat :** PASS

### API-06 : API : Lister les comptes d'un client

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/customers/{{customerId}}/accounts |  | 200 et les deux comptes |

**Résultat :** PASS

### API-07 : API : Lire un compte

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/accounts/{{accountA}} |  | 200, solde identique au site |

**Résultat :** PASS

### API-08 : API : Lire un compte inexistant

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/accounts/99999999 |  | Code 4xx et message d'erreur |

**Résultat :** PASS

### API-09 : API : Virement valide de 25 $

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=25 |  | 200, compte A débité de 25 $ |

**Résultat :** PASS

### API-10 : API : Virement avec un montant négatif

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=-25 |  | Code 4xx, soldes inchangés |

**Résultat :** FAIL (BUG-04)

### API-11 : API : Virement supérieur au solde

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=99999 |  | Code 4xx, soldes inchangés |

**Résultat :** FAIL (BUG-05)

### API-12 : API : Virement sans le paramètre amount

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}} |  | 400 et message sur le paramètre manquant |

**Résultat :** FAIL (BUG-14)

### API-13 : API : Virement vers un compte inexistant

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId=99999999&amount=1 |  | Code 4xx et message d'erreur |

**Résultat :** PASS

### API-14 : API : Virement avec la méthode GET

**Priorité :** Basse  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/transfer?fromAccountId={{accountA}}&toAccountId={{accountB}}&amount=1 |  | 405 |

**Résultat :** PASS

### API-15 : API : Dépôt de 100 $

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/deposit?accountId={{accountB}}&amount=100 |  | 200 et confirmation |

**Résultat :** PASS

### API-16 : API : Dépôt négatif

**Priorité :** Haute  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/deposit?accountId={{accountB}}&amount=-100 |  | Code 4xx, solde inchangé |

**Résultat :** FAIL (BUG-09)

### API-17 : API : Ouvrir un compte épargne

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/createAccount?customerId={{customerId}}&newAccountType=1&fromAccountId={{accountB}} |  | 200 et un nouveau compte SAVINGS |

**Résultat :** PASS

### API-18 : API : Rechercher les opérations par montant

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer GET {{baseUrl}}/accounts/{{accountA}}/transactions/amount/25 |  | 200 et l'opération de 25 $ |

**Résultat :** PASS

### API-19 : API : Demander un prêt

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/requestLoan?customerId={{customerId}}&amount=100&downPayment=10&fromAccountId={{accountB}} |  | 200 et une décision |

**Résultat :** PASS

### API-20 : API : Payer une facture

**Priorité :** Moyenne  
**Précondition :** Variables Postman remplies. Comptes A et B existants.

| Étape | Action | Données | Résultat attendu |
|---|---|---|---|
| 1 | Envoyer POST {{baseUrl}}/billpay?accountId={{accountB}}&amount=5 | `{"name":"EDF Demo","address":{"street":"2 rue Test","city":"Lyon","state":"RA","zipCode":"69001"},"phoneNumber":"0200000000","accountNumber":12345}` | 200 et le détail du paiement |

**Résultat :** PASS
