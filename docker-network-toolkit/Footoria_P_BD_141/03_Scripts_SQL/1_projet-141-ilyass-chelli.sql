CREATE DATABASE IF NOT EXISTS footoria;

USE footoria;
CREATE TABLE IF NOT EXISTS players (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    nationality VARCHAR(50),
    position VARCHAR(30),
    arrival_year INT,
    departure_year INT
);

CREATE TABLE IF NOT EXISTS seasons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    season VARCHAR(9) NOT NULL,
    FOREIGN KEY (player_id) REFERENCES players(id),
    UNIQUE KEY uq_player_season (player_id, season)
);

INSERT IGNORE INTO players
(name, nationality, position, arrival_year, departure_year)
VALUES
('Lionel Messi', 'Argentine', 'Attaquant', 2004, 2021),
('Xavi Hernandez', 'Espagnole', 'Milieu', 1998, 2015),
('Andres Iniesta', 'Espagnole', 'Milieu', 2002, 2018),
('Carles Puyol', 'Espagnole', 'Défenseur', 1999, 2014),
('Gerard Pique', 'Espagnole', 'Défenseur', 2008, 2022),
('Sergio Busquets', 'Espagnole', 'Milieu', 2008, 2023),
('Samuel Eto o', 'Camerounaise', 'Attaquant', 2004, 2009),
('Ronaldinho', 'Brésilienne', 'Attaquant', 2003, 2008),
('Thierry Henry', 'Française', 'Attaquant', 2007, 2010),
('Dani Alves', 'Brésilienne', 'Défenseur', 2008, 2016),
('David Villa', 'Espagnole', 'Attaquant', 2010, 2013),
('Pedro Rodriguez', 'Espagnole', 'Attaquant', 2008, 2015),
('Cesc Fabregas', 'Espagnole', 'Milieu', 2011, 2014),
('Alexis Sanchez', 'Chilienne', 'Attaquant', 2011, 2014),
('Neymar Jr', 'Brésilienne', 'Attaquant', 2013, 2017),
('Luis Suarez', 'Uruguayenne', 'Attaquant', 2014, 2020),
('Ivan Rakitic', 'Croate', 'Milieu', 2014, 2020),
('Marc Andre ter Stegen', 'Allemande', 'Gardien', 2014, 2026),
('Jordi Alba', 'Espagnole', 'Défenseur', 2012, 2023),
('Sergi Roberto', 'Espagnole', 'Milieu', 2013, 2024),
('Philippe Coutinho', 'Brésilienne', 'Milieu', 2018, 2022),
('Ousmane Dembele', 'Française', 'Attaquant', 2017, 2023),
('Antoine Griezmann', 'Française', 'Attaquant', 2019, 2022),
('Frenkie de Jong', 'Néerlandaise', 'Milieu', 2019, 2026),
('Pedri', 'Espagnole', 'Milieu', 2020, 2026),
('Gavi', 'Espagnole', 'Milieu', 2021, 2026),
('Robert Lewandowski', 'Polonaise', 'Attaquant', 2022, 2026),
('Raphinha', 'Brésilienne', 'Attaquant', 2022, 2026),
('Lamine Yamal', 'Espagnole', 'Attaquant', 2023, 2026),
('Pau Cubarsi', 'Espagnole', 'Défenseur', 2024, 2026),
('Fermin Lopez', 'Espagnole', 'Milieu', 2023, 2026),
('Dani Olmo', 'Espagnole', 'Milieu', 2024, 2026);

-- Quelques saisons
INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2008-2009' FROM players
WHERE name IN ('Lionel Messi', 'Xavi Hernandez', 'Andres Iniesta');

INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2010-2011' FROM players
WHERE name IN ('Lionel Messi', 'Xavi Hernandez', 'Andres Iniesta', 'David Villa');

INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2014-2015' FROM players
WHERE name IN ('Lionel Messi', 'Luis Suarez', 'Neymar Jr', 'Ivan Rakitic');

INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2018-2019' FROM players
WHERE name IN ('Lionel Messi', 'Gerard Pique', 'Sergio Busquets', 'Marc Andre ter Stegen');

INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2022-2023' FROM players
WHERE name IN ('Robert Lewandowski', 'Pedri', 'Gavi', 'Raphinha');

INSERT IGNORE INTO seasons (player_id, season)
SELECT id, '2024-2025' FROM players
WHERE name IN ('Lamine Yamal', 'Pedri', 'Gavi', 'Raphinha', 'Pau Cubarsi');