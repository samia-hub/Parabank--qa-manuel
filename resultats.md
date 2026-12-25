# Contrôles SQL

Base SQLite d'entraînement, avec des données fictives et des anomalies placées exprès. Ce n'est pas la base de ParaBank.

## R01 : Comptes et soldes de chaque client

**Attendu :** 5 lignes

```sql
SELECT c.identifiant, a.id AS compte, a.type, a.solde
FROM clients c JOIN comptes a ON a.client_id = c.id
ORDER BY c.id, a.id;
```

| identifiant | compte | type | solde |
|---|---|---|---|
| client_a | 101 | COURANT | 365.5 |
| client_a | 102 | EPARGNE | 150.0 |
| client_b | 103 | COURANT | -99533.5 |
| client_b | 104 | EPARGNE | 100060.555 |
| client_d | 105 | COURANT | 500.0 |

## R02 : Total par client, à comparer au total de « Accounts Overview »

**Attendu :** client_a = 515.5

```sql
SELECT c.identifiant, ROUND(SUM(a.solde), 2) AS total
FROM clients c JOIN comptes a ON a.client_id = c.id
GROUP BY c.id, c.identifiant
ORDER BY c.id;
```

| identifiant | total |
|---|---|
| client_a | 515.5 |
| client_b | 527.05 |
| client_d | 500.0 |

## R03 : Solde différent de : solde initial + crédits - débits

**Attendu :** 1 anomalie : compte 105

```sql
SELECT a.id AS compte, a.solde,
       ROUND(a.solde_initial + COALESCE(SUM(CASE WHEN o.type = 'CREDIT' THEN o.montant ELSE -o.montant END), 0), 2) AS solde_calcule
FROM comptes a LEFT JOIN operations o ON o.compte_id = a.id
GROUP BY a.id, a.solde, a.solde_initial
HAVING ABS(a.solde - solde_calcule) > 0.01;
```

| compte | solde | solde_calcule |
|---|---|---|
| 105 | 500.0 | 515.5 |

## R04 : Opérations avec un montant négatif ou nul (BUG-04, BUG-11)

**Attendu :** 3 anomalies

```sql
SELECT id, compte_id, type, montant, libelle
FROM operations
WHERE montant <= 0;
```

| id | compte_id | type | montant | libelle |
|---|---|---|---|---|
| 5 | 103 | DEBIT | -50.0 | Virement négatif |
| 6 | 104 | CREDIT | -50.0 | Virement négatif |
| 13 | 103 | DEBIT | 0.0 | Paiement de 0 $ |

## R05 : Montants avec plus de 2 décimales (BUG-01)

**Attendu :** 2 anomalies

```sql
SELECT id, compte_id, montant
FROM operations
WHERE ABS(montant - ROUND(montant, 2)) > 0.00001;
```

| id | compte_id | montant |
|---|---|---|
| 11 | 104 | 10.555 |
| 14 | 103 | 0.001 |

## R06 : Comptes avec un solde négatif (BUG-05, BUG-07)

**Attendu :** 1 anomalie : compte 103

```sql
SELECT id, client_id, solde
FROM comptes
WHERE solde < 0;
```

| id | client_id | solde |
|---|---|---|
| 103 | 2 | -99533.5 |

## R07 : Virements avec un débit mais sans crédit

**Attendu :** 1 anomalie : virement 5

```sql
SELECT virement_id
FROM operations
WHERE virement_id IS NOT NULL
GROUP BY virement_id
HAVING SUM(type = 'DEBIT') <> SUM(type = 'CREDIT');
```

| virement_id |
|---|
| 5 |

## R08 : Virements vers le même compte (BUG-12)

**Attendu :** 1 anomalie : virement 4

```sql
SELECT d.virement_id, d.compte_id
FROM operations d
JOIN operations c ON c.virement_id = d.virement_id AND c.type = 'CREDIT'
WHERE d.type = 'DEBIT' AND d.compte_id = c.compte_id;
```

| virement_id | compte_id |
|---|---|
| 4 | 103 |

## R09 : Comptes sans client

**Attendu :** 1 anomalie : compte 106

```sql
SELECT a.id AS compte, a.client_id
FROM comptes a LEFT JOIN clients c ON c.id = a.client_id
WHERE c.id IS NULL;
```

| compte | client_id |
|---|---|
| 106 | 9 |

## R10 : Identifiants en double

**Attendu :** 1 anomalie : client_b

```sql
SELECT identifiant, COUNT(*) AS nombre
FROM clients
GROUP BY identifiant
HAVING COUNT(*) > 1;
```

| identifiant | nombre |
|---|---|
| client_b | 2 |

## R11 : Clients avec un champ obligatoire vide

**Attendu :** 1 anomalie : client 3

```sql
SELECT id, prenom, nom, code_postal
FROM clients
WHERE prenom IS NULL OR nom IS NULL OR TRIM(nom) = '' OR code_postal IS NULL;
```

| id | prenom | nom | code_postal |
|---|---|---|---|
| 3 | Demo | (vide) | 59000 |

## R12 : Codes postaux qui ne sont pas 5 chiffres (BUG-16)

**Attendu :** 1 anomalie : abcde

```sql
SELECT id, identifiant, code_postal
FROM clients
WHERE code_postal NOT GLOB '[0-9][0-9][0-9][0-9][0-9]';
```

| id | identifiant | code_postal |
|---|---|---|
| 4 | client_d | abcde |
