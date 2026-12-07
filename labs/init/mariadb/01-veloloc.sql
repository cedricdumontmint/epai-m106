-- Base de référence « veloloc » (m106) — version MariaDB.
-- Chargée automatiquement au premier démarrage du conteneur.
-- Données FICTIVES : noms, numéros AVS et permis inventés pour le cours.

USE veloloc;

-- ---------------------------------------------------------------
-- Schéma (huit tables) — conforme à fil-rouge.md
-- ---------------------------------------------------------------

CREATE TABLE station (
    id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom               VARCHAR(50)  NOT NULL UNIQUE,
    adresse           VARCHAR(120) NOT NULL,
    station_parent_id INT UNSIGNED NULL,
    CONSTRAINT fk_station_parent FOREIGN KEY (station_parent_id) REFERENCES station (id)
);

CREATE TABLE employe (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom           VARCHAR(50)   NOT NULL,
    prenom        VARCHAR(50)   NOT NULL,
    role_metier   VARCHAR(30)   NOT NULL,
    salaire       DECIMAL(10,2) NOT NULL,
    numero_avs    VARCHAR(16)   NOT NULL UNIQUE
);

CREATE TABLE client (
    id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom            VARCHAR(50)  NOT NULL,
    prenom         VARCHAR(50)  NOT NULL,
    date_naissance DATE         NOT NULL,
    telephone      VARCHAR(20)  NULL,
    email          VARCHAR(120) NOT NULL UNIQUE,
    numero_permis  VARCHAR(20)  NOT NULL UNIQUE
);

CREATE TABLE modele_velo (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    marque        VARCHAR(40)   NOT NULL,
    designation   VARCHAR(60)   NOT NULL,
    autonomie_km  INT UNSIGNED  NOT NULL,
    tarif_heure   DECIMAL(10,2) NOT NULL,
    UNIQUE (marque, designation)
);

CREATE TABLE velo (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    modele_id     INT UNSIGNED NOT NULL,
    station_id    INT UNSIGNED NOT NULL,
    numero_serie  VARCHAR(20)  NOT NULL UNIQUE,
    kilometrage   INT UNSIGNED NOT NULL DEFAULT 0,
    statut        VARCHAR(20)  NOT NULL,
    CONSTRAINT fk_velo_modele  FOREIGN KEY (modele_id)  REFERENCES modele_velo (id),
    CONSTRAINT fk_velo_station FOREIGN KEY (station_id) REFERENCES station (id)
);

CREATE TABLE location (
    id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    client_id         INT UNSIGNED NOT NULL,
    velo_id           INT UNSIGNED NOT NULL,
    station_depart_id INT UNSIGNED NOT NULL,
    station_retour_id INT UNSIGNED NULL,
    debut             DATETIME     NOT NULL,
    fin               DATETIME     NULL,
    statut            VARCHAR(20)  NOT NULL,
    CONSTRAINT fk_loc_client  FOREIGN KEY (client_id)         REFERENCES client (id),
    CONSTRAINT fk_loc_velo    FOREIGN KEY (velo_id)           REFERENCES velo (id),
    CONSTRAINT fk_loc_depart  FOREIGN KEY (station_depart_id) REFERENCES station (id),
    CONSTRAINT fk_loc_retour  FOREIGN KEY (station_retour_id) REFERENCES station (id)
);

CREATE TABLE paiement (
    id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    location_id       INT UNSIGNED NOT NULL,
    montant           DECIMAL(10,2) NOT NULL,
    mode              VARCHAR(20)  NOT NULL,
    reference_externe VARCHAR(40)  NULL,
    date              DATETIME     NOT NULL,
    CONSTRAINT fk_paiement_location FOREIGN KEY (location_id) REFERENCES location (id)
);

CREATE TABLE entretien (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    velo_id     INT UNSIGNED NOT NULL,
    employe_id  INT UNSIGNED NOT NULL,
    date        DATE         NOT NULL,
    type        VARCHAR(30)  NOT NULL,
    cout        DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_entretien_velo    FOREIGN KEY (velo_id)    REFERENCES velo (id),
    CONSTRAINT fk_entretien_employe FOREIGN KEY (employe_id) REFERENCES employe (id)
);

-- ---------------------------------------------------------------
-- Données de démonstration
-- ---------------------------------------------------------------

INSERT INTO station (nom, adresse, station_parent_id) VALUES
    ('Gare',   'Avenue de la Gare 1',  NULL),
    ('Centre', 'Rue du Marché 5',      1),
    ('Lac',    'Quai des Bains 12',    2);

INSERT INTO employe (nom, prenom, role_metier, salaire, numero_avs) VALUES
    ('Dupont', 'Marc',  'accueil',      3900.00, '756.1000.0000.01'),
    ('Berger', 'Ana',   'gestion',      5200.00, '756.1000.0000.02'),
    ('Keller', 'Luc',   'comptabilite', 4800.00, '756.1000.0000.03'),
    ('Roh',    'Sami',  'technique',    4500.00, '756.1000.0000.04');

INSERT INTO client (nom, prenom, date_naissance, telephone, email, numero_permis) VALUES
    ('Martin',   'Claire',  '1998-02-14', '079 100 00 01', 'claire.martin@example.com',  'PM-100001'),
    ('Rochat',   'Léa',     '2003-06-30', '079 100 00 02', 'lea.rochat@example.com',     'PM-100002'),
    ('Müller',   'Noah',    '1995-11-02', NULL,            'noah.muller@example.com',    'PM-100003'),
    ('Bianchi',  'Sofia',   '2001-07-25', '079 100 00 04', 'sofia.bianchi@example.com',  'PM-100004'),
    ('Favre',    'Mathis',  '1990-01-19', '079 100 00 05', 'mathis.favre@example.com',   'PM-100005'),
    ('Steiner',  'Emma',    '1999-05-08', NULL,            'emma.steiner@example.com',   'PM-100006'),
    ('Da Silva', 'Diego',   '1987-09-30', '079 100 00 07', 'diego.dasilva@example.com',  'PM-100007'),
    ('Perret',   'Chloé',   '2004-12-11', '079 100 00 08', 'chloe.perret@example.com',   'PM-100008'),
    ('Gaillard', 'Thomas',  '1992-03-03', '079 100 00 09', 'thomas.gaillard@example.com', 'PM-100009'),
    ('Oppliger', 'Julie',   '1979-08-21', '079 100 00 10', 'julie.oppliger@example.com',  'PM-100010'),
    ('Nussbaum', 'Lukas',   '2000-04-17', NULL,            'lukas.nussbaum@example.com', 'PM-100011'),
    ('Ruiz',     'Carla',   '1996-10-09', '079 100 00 12', 'carla.ruiz@example.com',     'PM-100012'),
    ('Kaufmann', 'Simon',   '1984-06-27', '079 100 00 13', 'simon.kaufmann@example.com', 'PM-100013'),
    ('Besson',   'Aurélie', '2002-01-05', '079 100 00 14', 'aurelie.besson@example.com', 'PM-100014'),
    ('Tschanz',  'Pierre',  '1975-12-20', '079 100 00 15', 'pierre.tschanz@example.com', 'PM-100015'),
    ('Ammann',   'Nina',    '1997-07-07', '079 100 00 16', 'nina.ammann@example.com',    'PM-100016'),
    ('Jaquet',   'Antoine', '1993-05-15', NULL,            'antoine.jaquet@example.com', 'PM-100017'),
    ('Cuendet',  'Marie',   '2005-09-12', '079 100 00 18', 'marie.cuendet@example.com',  'PM-100018'),
    ('Rey',      'Yanis',   '2001-02-28', '079 100 00 19', 'yanis.rey@example.com',      'PM-100019'),
    ('Schmid',   'Helena',  '1988-11-18', '079 100 00 20', 'helena.schmid@example.com',  'PM-100020'),
    ('Pittet',   'Gabriel', '1994-04-04', NULL,            'gabriel.pittet@example.com', 'PM-100021'),
    ('Vuilleumier','Alice', '1981-10-31', '079 100 00 22', 'alice.vuilleumier@example.com', 'PM-100022'),
    ('Dubois',   'Florian', '1999-08-08', '079 100 00 23', 'florian.dubois@example.com',  'PM-100023'),
    ('Fontana',  'Elena',   '2003-03-23', '079 100 00 24', 'elena.fontana@example.com',  'PM-100024');

INSERT INTO modele_velo (marque, designation, autonomie_km, tarif_heure) VALUES
    ('Velomax', 'City E1',  60, 12.00),
    ('Velomax', 'Trail E2', 80, 15.00),
    ('Pedalo',  'Cargo E3', 45, 18.00);

INSERT INTO velo (modele_id, station_id, numero_serie, kilometrage, statut) VALUES
    (1, 1, 'VL-001',  1240, 'disponible'),
    (1, 1, 'VL-002',   860, 'loue'),
    (1, 2, 'VL-003',  2310, 'disponible'),
    (1, 3, 'VL-004',   415, 'disponible'),
    (2, 1, 'VL-005',  3560, 'entretien'),
    (2, 2, 'VL-006',  1975, 'loue'),
    (2, 2, 'VL-007',   220, 'disponible'),
    (2, 3, 'VL-008',  2880, 'disponible'),
    (3, 1, 'VL-009',   740, 'loue'),
    (3, 3, 'VL-010',  1530, 'loue'),
    (3, 2, 'VL-011',    95, 'disponible'),
    (1, 3, 'VL-012',  1105, 'disponible');

-- 38 locations : 32 terminées, 4 en cours, 2 annulées (voir fil-rouge.md)
INSERT INTO location (client_id, velo_id, station_depart_id, station_retour_id, debut, fin, statut) VALUES
    ( 1,  1, 1, 2, '2026-09-02 09:00:00', '2026-09-02 11:00:00', 'terminee'),
    ( 2,  3, 2, 2, '2026-09-03 10:00:00', '2026-09-03 12:30:00', 'terminee'),
    ( 3,  4, 3, 3, '2026-09-04 14:00:00', '2026-09-04 15:00:00', 'terminee'),
    ( 4,  6, 2, 1, '2026-09-05 09:30:00', '2026-09-05 13:00:00', 'terminee'),
    ( 5,  8, 3, 3, '2026-09-07 11:00:00', '2026-09-07 12:00:00', 'terminee'),
    ( 6,  7, 2, 2, '2026-09-08 16:00:00', '2026-09-08 18:00:00', 'terminee'),
    ( 7,  9, 1, 1, '2026-09-09 08:00:00', '2026-09-09 09:30:00', 'terminee'),
    ( 8, 10, 3, 2, '2026-09-10 13:00:00', '2026-09-10 16:00:00', 'terminee'),
    ( 9, 11, 2, 2, '2026-09-11 10:00:00', '2026-09-11 11:00:00', 'terminee'),
    (10,  1, 1, 1, '2026-09-12 09:00:00', '2026-09-12 10:30:00', 'terminee'),
    (11,  3, 2, 3, '2026-09-14 15:00:00', '2026-09-14 17:00:00', 'terminee'),
    (12, 12, 3, 3, '2026-09-15 09:00:00', '2026-09-15 10:00:00', 'terminee'),
    (13,  4, 3, 1, '2026-09-16 12:00:00', '2026-09-16 14:30:00', 'terminee'),
    (14,  6, 1, 2, '2026-09-17 10:00:00', '2026-09-17 12:00:00', 'terminee'),
    (15,  8, 3, 3, '2026-09-18 09:30:00', '2026-09-18 10:30:00', 'terminee'),
    (16,  2, 1, 1, '2026-09-19 14:00:00', '2026-09-19 17:00:00', 'terminee'),
    (17,  7, 2, 2, '2026-09-21 11:00:00', '2026-09-21 12:30:00', 'terminee'),
    (18,  9, 1, 1, '2026-09-22 08:30:00', '2026-09-22 10:00:00', 'terminee'),
    (19, 10, 3, 3, '2026-09-23 13:00:00', '2026-09-23 15:00:00', 'terminee'),
    (20, 11, 2, 2, '2026-09-24 10:00:00', '2026-09-24 12:00:00', 'terminee'),
    (21,  1, 1, 2, '2026-09-25 09:00:00', '2026-09-25 11:00:00', 'terminee'),
    (22,  3, 2, 2, '2026-09-26 15:00:00', '2026-09-26 16:30:00', 'terminee'),
    (23,  4, 3, 3, '2026-09-28 10:00:00', '2026-09-28 11:30:00', 'terminee'),
    (24,  6, 1, 1, '2026-09-29 12:00:00', '2026-09-29 14:00:00', 'terminee'),
    ( 1,  8, 3, 3, '2026-10-01 09:00:00', '2026-10-01 10:00:00', 'terminee'),
    ( 2, 12, 1, 1, '2026-10-02 11:00:00', '2026-10-02 12:00:00', 'terminee'),
    ( 3,  9, 1, 2, '2026-10-03 14:00:00', '2026-10-03 16:00:00', 'terminee'),
    ( 4,  7, 2, 2, '2026-10-05 10:00:00', '2026-10-05 11:30:00', 'terminee'),
    ( 5, 11, 2, 2, '2026-10-06 09:30:00', '2026-10-06 12:00:00', 'terminee'),
    ( 6,  1, 1, 3, '2026-10-07 13:00:00', '2026-10-07 15:00:00', 'terminee'),
    ( 7,  3, 2, 2, '2026-10-08 10:00:00', '2026-10-08 11:00:00', 'terminee'),
    ( 8,  4, 3, 3, '2026-10-09 16:00:00', '2026-10-09 18:00:00', 'terminee'),
    (13,  2, 1, NULL, '2026-11-20 09:00:00', NULL, 'en_cours'),
    (14,  6, 2, NULL, '2026-11-21 10:00:00', NULL, 'en_cours'),
    (15, 10, 3, NULL, '2026-11-22 12:00:00', NULL, 'en_cours'),
    (16,  9, 1, NULL, '2026-11-23 09:30:00', NULL, 'en_cours'),
    (17,  1, 1, NULL, '2026-10-15 09:00:00', NULL, 'annulee'),
    (18,  8, 3, NULL, '2026-10-16 09:00:00', NULL, 'annulee');

-- Un paiement par location terminée (montant et mode répartis pour l'exercice)
INSERT INTO paiement (location_id, montant, mode, reference_externe, date)
SELECT id,
       10.00 + (id % 5) * 2.50,
       CASE WHEN id % 2 = 0 THEN 'carte' ELSE 'especes' END,
       CONCAT('REF-', LPAD(id, 5, '0')),
       fin
FROM location
WHERE statut = 'terminee';

INSERT INTO entretien (velo_id, employe_id, date, type, cout) VALUES
    (5, 4, '2026-09-10', 'freins',       85.00),
    (5, 4, '2026-10-02', 'révision',    180.00),
    (1, 4, '2026-09-20', 'pneus',        60.00),
    (3, 4, '2026-10-12', 'chaîne',       35.00),
    (6, 4, '2026-10-20', 'batterie',    340.00),
    (8, 4, '2026-11-02', 'révision',    160.00),
    (10, 4, '2026-11-05', 'freins',      90.00),
    (11, 4, '2026-11-10', 'contrôle',    25.00);
