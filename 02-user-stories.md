# User stories

ParaBank ne fournit pas de cahier des charges. Ces règles sont des hypothèses de travail, basées sur ce qu'une banque en ligne devrait faire.

## US-01 : Inscription

**Priorité :** Haute

En tant que visiteur, je veux créer un compte client afin d'accéder à la banque en ligne.

**Critères d'acceptation**

- Avec des données valides, le client est créé et connecté.
- Chaque champ obligatoire vide affiche son message d'erreur.
- Les deux mots de passe doivent être identiques.
- L'identifiant est unique.
- Le mot de passe a une longueur minimale et le code postal et le SSN ont un format contrôlé.

## US-02 : Connexion, déconnexion et identifiants oubliés

**Priorité :** Haute

En tant que client, je veux me connecter et me déconnecter afin de protéger mes comptes.

**Critères d'acceptation**

- Des identifiants valides ouvrent la page des comptes.
- Des identifiants faux ou vides affichent un message clair, sans dire lequel est faux.
- Après déconnexion, une page privée renvoie vers la connexion.
- La récupération des identifiants n'affiche jamais le mot de passe.

## US-03 : Consultation des comptes

**Priorité :** Haute

En tant que client, je veux voir mes comptes et leurs opérations afin de suivre mon argent.

**Critères d'acceptation**

- Chaque compte affiche son solde et le total est exact.
- Le détail d'un compte liste ses opérations.
- Un filtre par type d'opération est disponible.

## US-04 : Ouverture d'un compte

**Priorité :** Moyenne

En tant que client, je veux ouvrir un compte courant ou épargne afin d'organiser mon argent.

**Critères d'acceptation**

- Le nouveau compte reçoit 100 $ pris sur le compte choisi.
- L'ouverture est refusée si le compte choisi a moins de 100 $.

## US-05 : Virement entre comptes

**Priorité :** Haute

En tant que client, je veux faire un virement entre mes comptes afin de déplacer mon argent.

**Critères d'acceptation**

- Le compte source est débité et le compte cible crédité du même montant.
- Le montant est supérieur à 0, avec 2 décimales au maximum.
- Le montant ne dépasse pas le solde disponible.
- Les comptes source et cible sont différents.
- Toute saisie refusée affiche un message clair et ne change aucun solde.

## US-06 : Paiement d'une facture

**Priorité :** Haute

En tant que client, je veux payer une facture afin de régler un fournisseur.

**Critères d'acceptation**

- Le compte est débité du montant payé.
- Tous les champs du bénéficiaire sont obligatoires, sauf mention contraire.
- Les deux numéros de compte du bénéficiaire sont identiques.
- Le montant est supérieur à 0 et ne dépasse pas le solde disponible.

## US-07 : Recherche d'opérations

**Priorité :** Moyenne

En tant que client, je veux rechercher une opération afin de vérifier un paiement.

**Critères d'acceptation**

- La recherche fonctionne par montant, date et période.
- Une date invalide ou une période inversée affiche un message.

## US-08 : Demande de prêt

**Priorité :** Moyenne

En tant que client, je veux demander un prêt afin de financer un projet.

**Critères d'acceptation**

- Une demande acceptée crée un compte de prêt et débite l'apport.
- Une demande trop élevée est refusée avec une explication.
- Les champs vides affichent un message clair.

## US-09 : Mise à jour du profil

**Priorité :** Basse

En tant que client, je veux modifier mes coordonnées afin de les garder à jour.

**Critères d'acceptation**

- La modification est enregistrée et visible ensuite.
- Un champ obligatoire vide est refusé.

## US-10 : Services API

**Priorité :** Haute

En tant qu'application partenaire, je veux utiliser l'API de la banque afin de lire les comptes et créer des opérations.

**Critères d'acceptation**

- Les réponses sont en JSON avec un code HTTP cohérent.
- Les règles sur les montants sont les mêmes que sur le site.
- Les données d'un client exigent une authentification.
