-- Conference
CREATE TABLE IF NOT EXISTS conferences (
    conference_id VARCHAR(10),
    conference_name VARCHAR(255)
);

ALTER TABLE conferences
ADD CONSTRAINT pk_conference_id PRIMARY KEY (conference_id);

INSERT INTO conferences (conference_id, conference_name)
VALUES
('AFC', 'American Football Conference'),
('NFC', 'National Football Conference');

--Division
CREATE TABLE IF NOT EXISTS divisions (
    division_id VARCHAR(10),
    division_name VARCHAR(255),
    conference_id VARCHAR(10)
);

ALTER TABLE divisions
ADD CONSTRAINT pk_division_id PRIMARY KEY (division_id),
ADD CONSTRAINT fk_conference_id FOREIGN KEY (conference_id) REFERENCES conferences(conference_id);

INSERT INTO divisions (division_id, division_name, conference_id)
VALUES
('AFCE', 'AFC East', 'AFC'),
('AFCW', 'AFC West', 'AFC'),
('AFCN', 'AFC North', 'AFC'),
('AFCS', 'NFC South', 'AFC'),
('NFCE', 'NFC East', 'NFC'),
('NFCW', 'NFC West', 'NFC'),
('NFCN', 'NFC North', 'NFC'),
('NFCS', 'NFC South', 'NFC');

--Teams
CREATE TABLE IF NOT EXISTS teams (
    team_id VARCHAR(10),
    divison_id VARCHAR(10),
    conference_id VARCHAR(10),
    city VARCHAR(255),
    team_name VARCHAR (255),
    founding DATE
);

ALTER TABLE teams
ADD CONSTRAINT pk_team_id PRIMARY KEY (team_id),
ADD CONSTRAINT fk_conference_id FOREIGN KEY (conference_id) REFERENCES conferences(conference_id),
ADD CONSTRAINT fk_division_id FOREIGN KEY (division_id) REFERENCES divisions(division_id);


INSERT INTO teams (team_id, division_id, conference_id, city, team_name, founding)
VALUES
('NE', 'AFCE', 'AFC', 'New England', 'Patriots', '1959-11-22'),
('BUF', 'AFCE', 'AFC', 'Buffalo', 'Bills', '1959-10-28'),
('MIA', 'AFCE', 'AFC', 'Miami', 'Dolphins', '1965-08-16'),
('NYJ', 'AFCE', 'AFC', 'New York', 'Jets', '1959-08-14'),
('PIT', 'AFCN', 'AFC', 'Pittsburgh', 'Steelers', '1933-07-08'),
('BAL', 'AFCN', 'AFC', 'Baltimore', 'Ravens', '1996-02-09'),
('CIN', 'AFCN', 'AFC', 'Cincinnati', 'Bengals', '1967-05-24'),
('CLE', 'AFCN', 'AFC', 'Cleveland', 'Browns', '1944-06-04'),
('JAX', 'AFCS', 'AFC', 'Jackonville', 'Jaguars', '1965-06-30'),
('HOU', 'AFCS', 'AFC', 'Houston', 'Texans', '10-06-1999'),
('IND', 'AFCS', 'AFC', 'Indianapolis', 'Colts', '1953-01-23'),
('TEN', 'AFCS', 'AFC', 'Tennessee', 'Titans', '1959-08-03'),
('DEN', 'AFCW', 'AFC', 'Denver', 'Broncos', '1959-08-14'),
('LAC', 'AFCW', 'AFC', 'Los Angeles', 'Chargers', '1959-08-14'),
('KC', 'AFCW', 'AFC', 'Kansas City', 'Chiefs', '1959-08-14'),
('LV', 'AFCW', 'AFC', 'Las Vegas', 'Raiders', '1960-01-30'),
('PHI', 'NFCE', 'NFC', 'Philadelphia', 'Eagles', '1933-08-03'),
('DAL', 'NFCE', 'NFC', 'Dallas', 'Cowboys', '1960-01-28'),
('WASC', 'NFCE', 'NFC', 'Washington', 'Commanders', '1932-07-09'),
('NYG', 'NFCE', 'NFC', 'New York', 'Giants', '1925-08-01'),
('GB', 'NFCN', 'NFC', 'Green Bay', 'Packers', '1919-08-11'),
('CHI', 'NFCN', 'NFC', 'Chicago', 'Bears', '1919-09-20'),
('DET', 'NFCN', 'NFC', 'Detroit', 'Lions', '1919-09-20'),
('MIN', 'NFCN', 'NFC', 'Minnesota', 'Vikings', '1960-01-28'),
('TB', 'NFCS', 'NFC', 'Tampa Bay', 'Buccaneers', '1974-04-24'),
('CAR', 'NFCS', 'NFC', 'Carolina', 'Panthers', '1993-10-26'),
('ATL', 'NFCS', 'NFC', 'Atlanta', 'Falcons', '1965-06-30'),
('NO', 'NFCS', 'NFC', 'New Orleans', 'Saints', '1966-11-01'),
('LAR', 'NFCW', 'NFC', 'Los Angeles', 'Rams', '1937-02-12'),
('SEA', 'NFCW', 'NFC', 'Seattle', 'Seahawks', '1974-06-04'),
('SF', 'NFCW', 'NFC', 'San Francisco', '49ers', '1946-06-04'),
('ARI', 'NFCW', 'NFC', 'Arizona', 'Cardinals', '1898-09-17'),
('WASF', 'NFCE', 'NFC', 'Washington', 'Football Team', '1932-07-09'),
('WASR', 'NFCE', 'NFC', 'Washington', 'Redskins', '1932-07-09'),
('SDC', 'AFCW', 'AFC', 'San Diego', 'Chargers', '1959-08-14'),
('OAK', 'AFCW', 'AFC', 'Oakland', 'Raiders', '1960-01-30'),
('STL', 'NFCW', 'NFC', 'Saint Louis', 'Rams', '1937-02-12');



--Award
CREATE TABLE IF NOT EXISTS awards (
    award_id VARCHAR(10),
    award_name VARCHAR (255)
);

ALTER TABLE awards
ADD CONSTRAINT pk_award_id PRIMARY KEY (award_id);


INSERT INTO awards (award_id, award_name)
VALUES
('MVP', 'Most Valuable Player'),
('OPOY', 'Offensive Player of the Year'),
('OROY', 'Offensive Rookie of the Year');

--Player awards
CREATE TABLE IF NOT EXISTS player_awards (
    entry_id SERIAL,
    award_id VARCHAR(10),
    player_id INTEGER,
    team_id VARCHAR (10),
    season_yr SMALLINT
);

ALTER TABLE player_awards
ADD CONSTRAINT pk_entry_id PRIMARY KEY (entry_id), 
ADD CONSTRAINT fk_award_id FOREIGN KEY (award_id) REFERENCES awards(award_id),
ADD CONSTRAINT fk_player_id FOREIGN KEY (player_id) REFERENCES players(player_id)
ADD CONSTRAINT fk_player_id FOREIGN KEY (team_id) REFERENCES teams(team_id);;

INSERT INTO player_awards(entry_id, award_id, player_id, team_id, season_yr)
VALUES
(DEFAULT, 'MVP', 'Lamar', 'BAL', 2023),
(DEFAULT, 'MVP', 'Mahomes', 'KC', 2022),
(DEFAULT, 'MVP', 'Rodgers', 'GB', 2021),
(DEFAULT, 'MVP', 'Rodgers', 'GB', 2020),
(DEFAULT, 'MVP', 'Lamar', 'BAL', 2019),
(DEFAULT, 'MVP', 'Mahomes', 'KC', 2018),
(DEFAULT, 'MVP', 'Brady', 'NE', 2017),
(DEFAULT, 'MVP', 'Ryan', 'ATL', 2016),
(DEFAULT, 'MVP', 'Cam', 'CAR', 2015),
(DEFAULT, 'MVP', 'Rodgers', 'GB', 2014),
(DEFAULT, 'MVP', 'Manning', 'DEN', 2013),
(DEFAULT, 'MVP', 'Adrian', 'MIN', 2012),
(DEFAULT, 'OPOY', 'CMC', 'SF', 2023),
(DEFAULT, 'OPOY', 'Jefferson', 'MIN', 2022),
(DEFAULT, 'OPOY', 'Kupp', 'LAR', 2021),
(DEFAULT, 'OPOY', 'Henry', 'TEN', 2020),
(DEFAULT, 'OPOY', 'Michael Thomas', 'NO', 2019),
(DEFAULT, 'OPOY', 'Patrick Mahomes', 'KC', 2018),
(DEFAULT, 'OPOY', 'Todd Gurley', 'STL', 2017),
(DEFAULT, 'OPOY', 'Matt Ryan', 'ATL', 2016),
(DEFAULT, 'OPOY', 'Cam Newton', 'CAR', 2015),
(DEFAULT, 'OPOY', 'DeMarco Murray', 'DAL', 2014),
(DEFAULT, 'OPOY', 'Peyton Manning', 'DEN', 2013),
(DEFAULT, 'OPOY', 'Adrian Peterson', 'MIN', 2012),
(DEFAULT, 'OROY', 'C.J. Stroud', 'HOU', 2023),
(DEFAULT, 'OROY', 'Garrett Wilson', 'NYJ', 2022),
(DEFAULT, 'OROY', 'JaMarr Chase', 'CIN', 2021),
(DEFAULT, 'OROY', 'Justin Herbert', 'LAC', 2020),
(DEFAULT, 'OROY', 'Kyler Murray', 'ARI', 2019),
(DEFAULT, 'OROY', 'Saquon Barkley', 'NYG', 2018),
(DEFAULT, 'OROY', 'Alvin Kamara', 'NO', 2017),
(DEFAULT, 'OROY', 'Dak Prescott', 'DAL', 2016),
(DEFAULT, 'OROY', 'Todd Gurley', 'STL', 2015),
(DEFAULT, 'OROY', 'Odell Beckham Jr.', 'NYG', 2014),
(DEFAULT, 'OROY', 'Eddie Lacy', 'GB', 2013),
(DEFAULT, 'OROY', 'Robert Griffin III', 'WASR', 2012);