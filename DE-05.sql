CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team (
    team_id VARCHAR(10) PRIMARY KEY NOT NULL,
    team_name VARCHAR(100) NOT NULL,
    team_national VARCHAR(50) NOT NULL,
    owners VARCHAR(100),
    founded_year INT
);

CREATE TABLE Player (
    player_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    nickname VARCHAR(50) NOT NULL UNIQUE,
    positions VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    team_id VARCHAR(10),
    FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

CREATE TABLE Matchs (
    match_id VARCHAR(10) NOT NULL PRIMARY KEY,
    start_time DATETIME NOT NULL,
    result VARCHAR(20)
);

CREATE TABLE Match_Statistic (
    match_id VARCHAR(10) NOT NULL,
    player_id VARCHAR(10) NOT NULL,
    kills INT NOT NULL,
    deaths INT NOT NULL,
    assists INT NOT NULL,
    PRIMARY KEY (match_id, player_id), 
    FOREIGN KEY (match_id) REFERENCES Matchs(match_id),
    FOREIGN KEY (player_id) REFERENCES Player(player_id)
);

ALTER TABLE Matchs
ADD prize DECIMAL(12,2);

ALTER TABLE Team
RENAME COLUMN team_national TO team_area;

INSERT INTO Team 
VALUES ('T01', 'GAM Esports', 'Vietnam', 'Owner A', 2015),
	('T02', 'T1', 'Korea', 'Owners B', 2012),
	('T03', 'EDG', 'China', 'Owners C', 2014),
	('T04', 'G2', 'Europe', 'Owners D', 2013),
	('T05', 'TSM', 'USA', 'Owners E', 2011);

INSERT INTO Player 
VALUES ('P01', 'Nguyen Van A', 'Levi', 'Jungler', 100000000, 'T01'),
	('P02', 'Tran Van B', 'Kati', 'Mid', 80000000, 'T01'),
	('P03', 'Lee Sang Hyeok', 'Faker', 'Mid', 200000000, 'T02'),
	('P04', 'Player D', 'Caps', 'Mid', 150000000, 'T04'),
	('P05', 'Player E', 'Spica', 'Jungler', 90000000, 'T05');

INSERT INTO Matchs (match_id, start_time, result, prize)
VALUES ('MS_001', '2026-01-01 10:00:00', '2-1', 50000000),
	('MS_002', '2026-01-02 15:00:00', '1-2', 40000000),
	('MS_003', '2026-01-03 18:00:00', '2-0', 60000000),
	('MS_004', '2026-01-04 20:00:00', '0-2', 30000000),
	('MS_007', '2026-01-07 19:00:00', '2-1', 70000000);

INSERT INTO Match_Statistic 
VALUES ('MS_001', 'P01', 10, 2, 5),
	('MS_002', 'P03', 12, 1, 7),
	('MS_003', 'P04', 8, 2, 6),
	('MS_007', 'P05', 9, 4, 3);

UPDATE Player
SET salary = salary * 1.2
WHERE positions = 'Jungler';

DELETE FROM Player
WHERE team_id = 'T05';

DELETE FROM Team
WHERE owners IS NULL;

SELECT * FROM Player
WHERE salary >= 50000000 AND salary <= 150000000;

SELECT * FROM Matchs
WHERE match_id = 'MS_007';

SELECT nickname, positions
FROM Player
WHERE team_id = 'T01';