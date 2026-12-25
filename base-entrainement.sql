-- Base d'entraînement SQLite. Données fictives : ce n'est PAS la vraie base de ParaBank.
-- Des anomalies sont placées exprès pour être trouvées par requetes.sql.
DROP TABLE IF EXISTS operations;
DROP TABLE IF EXISTS comptes;
DROP TABLE IF EXISTS clients;

CREATE TABLE clients (
  id INTEGER PRIMARY KEY, prenom TEXT, nom TEXT, identifiant TEXT, code_postal TEXT
);
CREATE TABLE comptes (
  id INTEGER PRIMARY KEY, client_id INTEGER, type TEXT, solde_initial REAL, solde REAL
);
CREATE TABLE operations (
  id INTEGER PRIMARY KEY, compte_id INTEGER, type TEXT, date_op TEXT,
  montant REAL, libelle TEXT, virement_id INTEGER
);

INSERT INTO clients VALUES
 (1, 'Test', 'Portfolio', 'client_a', '75001'),
 (2, 'Demo', 'Virement',  'client_b', '69001'),
 (3, 'Demo', '',          'client_b', '59000'),
 (4, 'Test', 'Format',    'client_d', 'abcde');

INSERT INTO comptes VALUES
 (101, 1, 'COURANT', 515.50,    365.50),
 (102, 1, 'EPARGNE',   0.00,    150.00),
 (103, 2, 'COURANT', 515.50, -99533.50),
 (104, 2, 'EPARGNE', 100.00, 100060.555),
 (105, 4, 'COURANT', 515.50,    500.00),
 (106, 9, 'COURANT', 100.00,    100.00);

INSERT INTO operations VALUES
 (1,  101, 'DEBIT',  '2026-12-21',   100.00, 'Ouverture du compte 102', 1),
 (2,  102, 'CREDIT', '2026-12-21',   100.00, 'Ouverture du compte 102', 1),
 (3,  101, 'DEBIT',  '2026-12-21',    50.00, 'Virement valide', 2),
 (4,  102, 'CREDIT', '2026-12-21',    50.00, 'Virement valide', 2),
 (5,  103, 'DEBIT',  '2026-12-21',   -50.00, 'Virement négatif', 3),
 (6,  104, 'CREDIT', '2026-12-21',   -50.00, 'Virement négatif', 3),
 (7,  103, 'DEBIT',  '2026-12-21',     5.00, 'Virement vers le même compte', 4),
 (8,  103, 'CREDIT', '2026-12-21',     5.00, 'Virement vers le même compte', 4),
 (9,  103, 'DEBIT',  '2026-12-21', 99999.00, 'Paiement supérieur au solde', NULL),
 (10, 103, 'DEBIT',  '2026-12-21',   100.00, 'Virement sans crédit', 5),
 (11, 104, 'CREDIT', '2026-12-21',    10.555, 'Dépôt à 3 décimales', NULL),
 (12, 104, 'CREDIT', '2026-12-21', 100000.00, 'Dépôt', NULL),
 (13, 103, 'DEBIT',  '2026-12-21',     0.00, 'Paiement de 0 $', NULL),
 (14, 103, 'CREDIT', '2026-12-21',     0.001, 'Dépôt à 3 décimales', NULL);
