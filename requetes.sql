-- R01 | Comptes et soldes de chaque client | 5 lignes
SELECT c.identifiant, a.id AS compte, a.type, a.solde
FROM clients c JOIN comptes a ON a.client_id = c.id
ORDER BY c.id, a.id;

-- R02 | Total par client, à comparer au total de « Accounts Overview » | client_a = 515.5
SELECT c.identifiant, ROUND(SUM(a.solde), 2) AS total
FROM clients c JOIN comptes a ON a.client_id = c.id
GROUP BY c.id, c.identifiant
ORDER BY c.id;

-- R03 | Solde différent de : solde initial + crédits - débits | 1 anomalie : compte 105
SELECT a.id AS compte, a.solde,
       ROUND(a.solde_initial + COALESCE(SUM(CASE WHEN o.type = 'CREDIT' THEN o.montant ELSE -o.montant END), 0), 2) AS solde_calcule
FROM comptes a LEFT JOIN operations o ON o.compte_id = a.id
GROUP BY a.id, a.solde, a.solde_initial
HAVING ABS(a.solde - solde_calcule) > 0.01;

-- R04 | Opérations avec un montant négatif ou nul (BUG-04, BUG-11) | 3 anomalies
SELECT id, compte_id, type, montant, libelle
FROM operations
WHERE montant <= 0;

-- R05 | Montants avec plus de 2 décimales (BUG-01) | 2 anomalies
SELECT id, compte_id, montant
FROM operations
WHERE ABS(montant - ROUND(montant, 2)) > 0.00001;

-- R06 | Comptes avec un solde négatif (BUG-05, BUG-07) | 1 anomalie : compte 103
SELECT id, client_id, solde
FROM comptes
WHERE solde < 0;

-- R07 | Virements avec un débit mais sans crédit | 1 anomalie : virement 5
SELECT virement_id
FROM operations
WHERE virement_id IS NOT NULL
GROUP BY virement_id
HAVING SUM(type = 'DEBIT') <> SUM(type = 'CREDIT');

-- R08 | Virements vers le même compte (BUG-12) | 1 anomalie : virement 4
SELECT d.virement_id, d.compte_id
FROM operations d
JOIN operations c ON c.virement_id = d.virement_id AND c.type = 'CREDIT'
WHERE d.type = 'DEBIT' AND d.compte_id = c.compte_id;

-- R09 | Comptes sans client | 1 anomalie : compte 106
SELECT a.id AS compte, a.client_id
FROM comptes a LEFT JOIN clients c ON c.id = a.client_id
WHERE c.id IS NULL;

-- R10 | Identifiants en double | 1 anomalie : client_b
SELECT identifiant, COUNT(*) AS nombre
FROM clients
GROUP BY identifiant
HAVING COUNT(*) > 1;

-- R11 | Clients avec un champ obligatoire vide | 1 anomalie : client 3
SELECT id, prenom, nom, code_postal
FROM clients
WHERE prenom IS NULL OR nom IS NULL OR TRIM(nom) = '' OR code_postal IS NULL;

-- R12 | Codes postaux qui ne sont pas 5 chiffres (BUG-16) | 1 anomalie : abcde
SELECT id, identifiant, code_postal
FROM clients
WHERE code_postal NOT GLOB '[0-9][0-9][0-9][0-9][0-9]';
