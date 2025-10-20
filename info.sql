CREATE DATABASE loi_finance;

use loi_finance;

CREATE TABLE ministere(
    nom_ministere VARCHAR(50),
    Id_ministere INT AUTO_INCREMENT PRIMARY KEY,
    budget_2024 DECIMAL,
    budget_2025 DECIMAL,
    budget_2026 DECIMAL
);

CREATE  TABLE loi_de_finance(
    id_loi INT AUTO_INCREMENT PRIMARY KEY,
    anne YEAR,
    solde_global DECIMAL,
    deficite DECIMAL,
    finance_exterieur DECIMAL,
    finance_interieur DECIMAL
);

CREATE TABLE recette(
    id_recette INT AUTO_INCREMENT PRIMARY KEY,
    anne YEAR,
    type_recette VARCHAR(100),
    sous_type VARCHAR(50),
    montant_recette INT,
    id_loi INT,
    FOREIGN KEY (id_loi) REFERENCES loi_de_finance(id_loi)
);

CREATE TABLE depense(
    id_depense INT AUTO_INCREMENT PRIMARY KEY,
    anne YEAR,
    id_ministere INT,
    type_depense VARCHAR(50),
    montant_depense INT,
    source_financement VARCHAR(100),
    id_loi INT,
    FOREIGN KEY (id_ministere) REFERENCES ministere(Id_ministere),
    FOREIGN KEY(id_loi) REFERENCES loi_de_finance(id_loi)
);

CREATE TABLE investicement_public (
    id_investissement INT AUTO_INCREMENT PRIMARY KEY,
    anne YEAR,
    secteur VARCHAR(100),
    financement VARCHAR(100),
    montant DECIMAL,
    id_loi INT,
    FOREIGN KEY(id_loi) REFERENCES loi_de_finance (id_loi)
);
INSERT INTO ministere (nom_ministere, budget_2024, budget_2025, budget_2026) VALUES
('Ministère de la Santé Publique', 716.6, 921.0, 1000.0),
('Ministère de l Éducation Nationale', 1532.8, 1562.0, 1600.0),
('Ministère des Travaux Publics', 1217.3, 2327.5, 2400.0),
('Ministère de l Agriculture et de l Élevage', 469.8, 795.5, 820.0),
('Ministère de l Énergie et des Hydrocarbures', 407.9, 1332.0, 1400.0);
INSERT INTO loi_de_finance (anne, solde_global, deficite, finance_exterieur, finance_interieur) VALUES
(2024, -4.3, 3642.2, 3147.6, 494.6),
(2025, -4.1, 3642.2, 3147.6, 494.6),
(2026, -4.1, 3500.0, 3100.0, 400.0);
INSERT INTO recette (anne, type_recette, sous_type, montant_recette, id_loi) VALUES
(2025, 'fiscale', 'Impôt sur les revenus', 1411, 2),
(2025, 'fiscale', 'TVA et TTM', 1742, 2),
(2025, 'douanière', 'Droit de douane', 1010, 2),
(2025, 'douanière', 'TVA à limportation', 2148, 2),
(2025, 'non_fiscale', 'Dividendes', 120, 2),
(2025, 'non_fiscale', 'Redevance minière', 331, 2),
(2025, 'dons', 'Dons en capital', 2445, 2),
(2025, 'dons', 'Dons courants', 31, 2);
INSERT INTO depense (anne, id_ministere, type_depense, montant_depense, source_financement, id_loi) VALUES
(2025, 1, 'fonctionnement', 2304, 'interne', 2),
(2025, 2, 'solde', 3846, 'interne', 2),
(2025, 3, 'investissement', 8537, 'externe', 2),
(2025, 4, 'investissement', 795, 'mixte', 2),
(2025, 5, 'investissement', 1332, 'externe', 2);
INSERT INTO investicement_public (anne, secteur, financement, montant, id_loi) VALUES
(2025, 'Énergie et transition écologique', 'externe', 5897.4, 2),
(2025, 'Agriculture durable et sécurité alimentaire', 'interne', 2368.4, 2),
(2025, 'Infrastructures et aménagement du territoire', 'mixte', 2000.0, 2),
(2025, 'Santé et éducation', 'externe', 1200.0, 2),
(2025, 'Digitalisation et gouvernance', 'interne', 500.0, 2);

