DROP DATABASE IF EXISTS sports;
CREATE DATABASE sports;
USE sports;

CREATE TABLE Stakeholders (
    StakeholderID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50),
    ContactInfo VARCHAR(255)
);

CREATE TABLE Players (
    PlayerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(30),
    JerseyNumber INT,
    DateOfBirth DATE,
    Nationality VARCHAR(50)
);


CREATE TABLE Coaches (
    CoachID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Role VARCHAR(30),
    DateOfBirth DATE,
    Nationality VARCHAR(50)
);


CREATE TABLE Games (
    GameID INT AUTO_INCREMENT PRIMARY KEY,
    Opponent VARCHAR(100),
    GameDate DATE NOT NULL,
    Location VARCHAR(100),
    HomeOrAway ENUM('Home', 'Away') NOT NULL
);

CREATE TABLE Attendance (
    AttendanceID INT AUTO_INCREMENT PRIMARY KEY,
    GameID INT NOT NULL,
    PlayerID INT NOT NULL,
    Status ENUM('Present', 'Absent', 'Injured', 'Suspended') NOT NULL,
    FOREIGN KEY (GameID) REFERENCES Games(GameID),
    FOREIGN KEY (PlayerID) REFERENCES Players(PlayerID)
);


CREATE TABLE performance_stats (
    PerformanceID INT AUTO_INCREMENT PRIMARY KEY,
    GameID INT NOT NULL,
    PlayerID INT NOT NULL,
    PointsScored INT DEFAULT 0,
    Assists INT DEFAULT 0,
    Rebounds INT DEFAULT 0,
    MinutesPlayed DECIMAL(4,2),
    FOREIGN KEY (GameID) REFERENCES Games(GameID),
    FOREIGN KEY (PlayerID) REFERENCES Players(PlayerID)
);

CREATE TABLE Notifications (
    NotificationID INT AUTO_INCREMENT PRIMARY KEY,
    RecipientID INT NOT NULL,
    RecipientType ENUM('Player', 'Coach', 'Stakeholder') NOT NULL,
    Message TEXT NOT NULL,
    IsRead BOOLEAN DEFAULT FALSE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (RecipientID) 
        REFERENCES Players(PlayerID)
);

-- 1. Rename PlayerID to StakeholderID in players table
ALTER TABLE players
CHANGE COLUMN PlayerID StakeholderID INT NOT NULL;

-- Remove AUTO_INCREMENT if it exists (StakeholderID comes from stakeholders)
ALTER TABLE players MODIFY StakeholderID INT;

-- Set StakeholderID as Primary Key
ALTER TABLE players
DROP PRIMARY KEY,
ADD PRIMARY KEY (StakeholderID);

-- Add Foreign Key from players -> stakeholders
ALTER TABLE players
ADD CONSTRAINT fk_players_stakeholder
FOREIGN KEY (StakeholderID)
REFERENCES stakeholders(StakeholderID)
ON DELETE CASCADE;

-- 2. Rename CoachID to StakeholderID in coaches table
ALTER TABLE coaches
CHANGE COLUMN CoachID StakeholderID INT NOT NULL;

ALTER TABLE coaches MODIFY StakeholderID INT;

ALTER TABLE coaches
DROP PRIMARY KEY,
ADD PRIMARY KEY (StakeholderID);

ALTER TABLE coaches
ADD CONSTRAINT fk_coaches_stakeholder
FOREIGN KEY (StakeholderID)
REFERENCES stakeholders(StakeholderID)
ON DELETE CASCADE;

-- 3. Update attendance to reference players.StakeholderID
ALTER TABLE attendance
DROP FOREIGN KEY attendance_ibfk_1, 
ADD CONSTRAINT fk_attendance_player
FOREIGN KEY (PlayerID)
REFERENCES players(StakeholderID)
ON DELETE CASCADE;

-- 4. Update performance_stats to reference players.StakeholderID
ALTER TABLE performance_stats
DROP FOREIGN KEY performance_stats_ibfk_1, 
ADD CONSTRAINT fk_performance_player
FOREIGN KEY (PlayerID)
REFERENCES players(StakeholderID)
ON DELETE CASCADE;

-- 5. Update notifications to reference stakeholders.StakeholderID
ALTER TABLE notifications
DROP FOREIGN KEY notifications_ibfk_1, 
ADD CONSTRAINT fk_notifications_recipient
FOREIGN KEY (RecipientID)
REFERENCES stakeholders(StakeholderID)
ON DELETE CASCADE;

INSERT INTO Stakeholders (Name, Role, ContactInfo) VALUES
('Alice Johnson', 'Player', 'alice.j@example.com'),
('Bob Smith', 'Coach', 'bob.smith@example.com'),
('Carol Martinez', 'Player', 'carol.m@example.com'),
('David Lee', 'Player', 'david.l@example.com'),
('Emma Davis', 'Coach', 'emma.d@example.com'),
('Frank Wilson', 'Player', 'frank.w@example.com'),
('Grace Kim', 'Player', 'grace.k@example.com'),
('Henry Brown', 'Coach', 'henry.b@example.com'),
('Irene White', 'Player', 'irene.w@example.com'),
('Jack Green', 'Staff', 'jack.g@example.com'),
('Karen Scott', 'Player', 'karen.s@example.com'),
('Larry King', 'Coach', 'larry.k@example.com'),
('Mark Reed', 'Player', 'mark.r@example.com'),
('Nina Wallace', 'Staff', 'nina.w@example.com'),
('Oscar Young', 'Player', 'oscar.y@example.com'),
('Paula Adams', 'Coach', 'paula.a@example.com'),
('Quincy Bell', 'Player', 'quincy.b@example.com'),
('Rachel Clark', 'Player', 'rachel.c@example.com'),
('Steve Fox', 'Coach', 'steve.f@example.com'),
('Tina Harris', 'Player', 'tina.h@example.com'),
('Ulysses Grant', 'Player', 'ulysses.g@example.com'),
('Vera Hall', 'Coach', 'vera.h@example.com'),
('Will King', 'Player', 'will.k@example.com'),
('Xena Lane', 'Player', 'xena.l@example.com'),
('Yvonne Moore', 'Staff', 'yvonne.m@example.com'),
('Zach Nelson', 'Player', 'zach.n@example.com'),
('Amy Parker', 'Coach', 'amy.p@example.com'),
('Brian Quinn', 'Player', 'brian.q@example.com'),
('Cindy Ross', 'Player', 'cindy.r@example.com'),
('Derek Stone', 'Coach', 'derek.s@example.com'),
('Ella Turner', 'Player', 'ella.t@example.com'),
('Fred Underwood', 'Player', 'fred.u@example.com'),
('Gina Vance', 'Coach', 'gina.v@example.com'),
('Harry West', 'Player', 'harry.w@example.com'),
('Isabel Xu', 'Player', 'isabel.x@example.com'),
('Jason Young', 'Staff', 'jason.y@example.com'),
('Kelly Zane', 'Player', 'kelly.z@example.com'),
('Leo Allen', 'Coach', 'leo.a@example.com'),
('Mia Baker', 'Player', 'mia.b@example.com'),
('Nick Carter', 'Player', 'nick.c@example.com');

INSERT INTO Players (FirstName, LastName, Position, JerseyNumber, DateOfBirth, Nationality) VALUES
('Alice', 'Johnson', 'Forward', 9, '1995-04-12', 'USA'),
('Carol', 'Martinez', 'Guard', 12, '1998-07-23', 'USA'),
('David', 'Lee', 'Center', 15, '1996-11-05', 'Canada'),
('Frank', 'Wilson', 'Guard', 7, '1997-02-17', 'USA'),
('Grace', 'Kim', 'Forward', 22, '1999-09-10', 'South Korea'),
('Irene', 'White', 'Guard', 11, '1994-01-29', 'USA'),
('Karen', 'Scott', 'Forward', 8, '1995-06-01', 'USA'),
('Mark', 'Reed', 'Center', 23, '1997-07-30', 'USA'),
('Oscar', 'Young', 'Guard', 10, '1996-10-14', 'USA'),
('Quincy', 'Bell', 'Forward', 13, '1998-03-22', 'USA'),
('Rachel', 'Clark', 'Guard', 5, '1999-11-11', 'USA'),
('Tina', 'Harris', 'Forward', 20, '1995-09-09', 'USA'),
('Ulysses', 'Grant', 'Center', 21, '1994-08-08', 'USA'),
('Will', 'King', 'Guard', 3, '1997-12-25', 'USA'),
('Xena', 'Lane', 'Forward', 14, '1996-06-16', 'USA'),
('Yvonne', 'Moore', 'Guard', 6, '1998-02-02', 'USA'),
('Zach', 'Nelson', 'Center', 24, '1995-05-05', 'USA'),
('Brian', 'Quinn', 'Forward', 11, '1997-04-04', 'USA'),
('Cindy', 'Ross', 'Guard', 7, '1996-03-03', 'USA'),
('Ella', 'Turner', 'Center', 16, '1999-01-01', 'USA'),
('Fred', 'Underwood', 'Guard', 8, '1994-12-12', 'USA'),
('Gina', 'Vance', 'Forward', 18, '1995-10-10', 'USA'),
('Harry', 'West', 'Center', 25, '1998-09-09', 'USA'),
('Isabel', 'Xu', 'Guard', 4, '1997-07-07', 'USA'),
('Kelly', 'Zane', 'Forward', 15, '1996-06-06', 'USA'),
('Leo', 'Allen', 'Center', 19, '1999-05-05', 'USA'),
('Mia', 'Baker', 'Guard', 2, '1995-04-04', 'USA'),
('Nick', 'Carter', 'Forward', 17, '1997-03-03', 'USA'),
('Paul', 'Davis', 'Center', 20, '1996-02-02', 'USA'),
('Rachel', 'Evans', 'Guard', 9, '1998-01-01', 'USA'),
('Steve', 'Fox', 'Forward', 14, '1995-12-12', 'USA'),
('Tina', 'Grant', 'Guard', 10, '1994-11-11', 'USA'),
('Uma', 'Hall', 'Center', 21, '1997-10-10', 'USA'),
('Victor', 'Irwin', 'Guard', 3, '1996-09-09', 'USA'),
('Wendy', 'Jones', 'Forward', 5, '1999-08-08', 'USA'),
('Xander', 'King', 'Center', 22, '1995-07-07', 'USA'),
('Yara', 'Lopez', 'Guard', 11, '1997-06-06', 'USA'),
('Zane', 'Morris', 'Forward', 7, '1996-05-05', 'USA'),
('Amy', 'Nelson', 'Center', 18, '1999-04-04', 'USA'),
('Brian', 'Owen', 'Guard', 4, '1995-03-03', 'USA');

INSERT INTO Coaches (FirstName, LastName, Role, DateOfBirth, Nationality) VALUES
('Bob', 'Smith', 'Head Coach', '1975-03-12', 'USA'),
('Emma', 'Davis', 'Assistant Coach', '1980-05-30', 'USA'),
('Henry', 'Brown', 'Assistant Coach', '1978-07-19', 'Canada'),
('Larry', 'King', 'Head Coach', '1973-01-25', 'USA'),
('Paula', 'Adams', 'Coach', '1982-04-10', 'USA'),
('Steve', 'Fox', 'Coach', '1976-09-05', 'USA'),
('Vera', 'Hall', 'Coach', '1979-11-20', 'USA'),
('Amy', 'Parker', 'Assistant Coach', '1981-12-12', 'USA'),
('Derek', 'Stone', 'Coach', '1974-06-22', 'USA'),
('Gina', 'Vance', 'Assistant Coach', '1983-08-14', 'USA'),
('Leo', 'Allen', 'Coach', '1977-02-28', 'USA'),
('Mark', 'Baker', 'Head Coach', '1970-07-18', 'USA'),
('Nina', 'Wallace', 'Assistant Coach', '1984-03-17', 'USA'),
('Oscar', 'Young', 'Coach', '1975-01-09', 'USA'),
('Paula', 'Zane', 'Coach', '1982-10-21', 'USA'),
('Quincy', 'Bell', 'Assistant Coach', '1980-11-30', 'USA'),
('Rachel', 'Clark', 'Coach', '1979-05-05', 'USA'),
('Steve', 'Fox', 'Head Coach', '1976-09-05', 'USA'),
('Tina', 'Grant', 'Assistant Coach', '1983-01-12', 'USA'),
('Ulysses', 'Grant', 'Coach', '1974-04-20', 'USA'),
('Vera', 'Hall', 'Head Coach', '1979-11-20', 'USA'),
('Will', 'King', 'Assistant Coach', '1982-08-08', 'USA'),
('Xena', 'Lane', 'Coach', '1975-09-14', 'USA'),
('Yvonne', 'Moore', 'Assistant Coach', '1981-12-25', 'USA'),
('Zach', 'Nelson', 'Coach', '1976-03-30', 'USA'),
('Amy', 'Parker', 'Head Coach', '1981-12-12', 'USA'),
('Brian', 'Quinn', 'Assistant Coach', '1983-07-07', 'USA'),
('Cindy', 'Ross', 'Coach', '1978-10-11', 'USA'),
('Derek', 'Stone', 'Head Coach', '1974-06-22', 'USA'),
('Ella', 'Turner', 'Assistant Coach', '1985-05-05', 'USA'),
('Fred', 'Underwood', 'Coach', '1977-09-09', 'USA'),
('Gina', 'Vance', 'Head Coach', '1983-08-14', 'USA'),
('Harry', 'West', 'Assistant Coach', '1979-03-03', 'USA'),
('Isabel', 'Xu', 'Coach', '1975-11-11', 'USA'),
('Jason', 'Young', 'Head Coach', '1972-12-12', 'USA'),
('Kelly', 'Zane', 'Assistant Coach', '1980-02-02', 'USA'),
('Leo', 'Allen', 'Coach', '1977-02-28', 'USA'),
('Mia', 'Baker', 'Head Coach', '1974-04-04', 'USA'),
('Nick', 'Carter', 'Assistant Coach', '1979-09-09', 'USA');


INSERT INTO Games (Opponent, GameDate, Location, HomeOrAway) VALUES
('Tigers', '2025-08-01', 'Home Stadium', 'Home'),
('Hawks', '2025-08-05', 'Away Arena', 'Away'),
('Lions', '2025-08-10', 'Home Stadium', 'Home'),
('Bears', '2025-08-15', 'Away Arena', 'Away'),
('Wolves', '2025-08-20', 'Home Stadium', 'Home'),
('Eagles', '2025-08-25', 'Away Arena', 'Away'),
('Sharks', '2025-08-30', 'Home Stadium', 'Home'),
('Panthers', '2025-09-04', 'Away Arena', 'Away'),
('Falcons', '2025-09-09', 'Home Stadium', 'Home'),
('Raptors', '2025-09-14', 'Away Arena', 'Away'),
('Bulls', '2025-09-19', 'Home Stadium', 'Home'),
('Knights', '2025-09-24', 'Away Arena', 'Away'),
('Dragons', '2025-09-29', 'Home Stadium', 'Home'),
('Giants', '2025-10-04', 'Away Arena', 'Away'),
('Titans', '2025-10-09', 'Home Stadium', 'Home'),
('Wizards', '2025-10-14', 'Away Arena', 'Away'),
('Jets', '2025-10-19', 'Home Stadium', 'Home'),
('Vikings', '2025-10-24', 'Away Arena', 'Away'),
('Cheetahs', '2025-10-29', 'Home Stadium', 'Home'),
('Storm', '2025-11-03', 'Away Arena', 'Away'),
('Rangers', '2025-11-08', 'Home Stadium', 'Home'),
('Kings', '2025-11-13', 'Away Arena', 'Away'),
('Knights', '2025-11-18', 'Home Stadium', 'Home'),
('Pirates', '2025-11-23', 'Away Arena', 'Away'),
('Raiders', '2025-11-28', 'Home Stadium', 'Home'),
('Spartans', '2025-12-03', 'Away Arena', 'Away'),
('Titans', '2025-12-08', 'Home Stadium', 'Home'),
('Vikings', '2025-12-13', 'Away Arena', 'Away'),
('Warriors', '2025-12-18', 'Home Stadium', 'Home'),
('Wolves', '2025-12-23', 'Away Arena', 'Away'),
('Falcons', '2025-12-28', 'Home Stadium', 'Home'),
('Grizzlies', '2026-01-02', 'Away Arena', 'Away'),
('Hornets', '2026-01-07', 'Home Stadium', 'Home'),
('Jets', '2026-01-12', 'Away Arena', 'Away'),
('Kings', '2026-01-17', 'Home Stadium', 'Home'),
('Lions', '2026-01-22', 'Away Arena', 'Away'),
('Panthers', '2026-01-27', 'Home Stadium', 'Home'),
('Raiders', '2026-02-01', 'Away Arena', 'Away'),
('Raptors', '2026-02-06', 'Home Stadium', 'Home'),
('Spartans', '2026-02-11', 'Away Arena', 'Away');

SELECT GameID FROM Games ORDER BY GameID;


INSERT INTO Attendance (GameID, PlayerID, Status) VALUES
(1, 1, 'Present'),
(1, 3, 'Present'),
(2, 4, 'Absent'),
(2, 6, 'Present'),
(3, 7, 'Injured'),
(3, 9, 'Present'),
(4, 11, 'Present'),
(4, 13, 'Suspended'),
(5, 15, 'Present'),
(5, 17, 'Present'),
(6, 19, 'Absent'),
(6, 21, 'Present'),
(7, 23, 'Present'),
(7, 25, 'Present'),
(8, 27, 'Present'),
(8, 29, 'Absent'),
(9, 31, 'Present'),
(9, 33, 'Present'),
(10, 35, 'Present'),
(10, 37, 'Suspended'),
(11, 39, 'Present'),
(11, 1, 'Present'),
(12, 3, 'Absent'),
(12, 5, 'Present'),
(13, 7, 'Present'),
(13, 9, 'Injured'),
(14, 11, 'Present'),
(14, 13, 'Present'),
(15, 15, 'Present'),
(15, 17, 'Present'),
(16, 19, 'Absent'),
(16, 21, 'Present'),
(17, 23, 'Present'),
(17, 25, 'Present'),
(18, 27, 'Present'),
(18, 29, 'Absent'),
(19, 31, 'Present'),
(19, 33, 'Present');

INSERT INTO performance_stats (GameID, PlayerID, PointsScored, Assists, Rebounds, MinutesPlayed) VALUES
(1, 1, 22, 5, 8, 35.5),
(1, 3, 15, 7, 4, 30.0),
(2, 4, 10, 3, 6, 25.0),
(2, 6, 18, 2, 7, 32.0),
(3, 7, 20, 4, 9, 38.0),
(3, 9, 12, 5, 5, 29.5),
(4, 11, 17, 6, 8, 33.0),
(4, 13, 11, 3, 7, 27.0),
(5, 15, 21, 8, 10, 40.0),
(5, 17, 16, 4, 6, 34.0),
(6, 19, 14, 5, 8, 31.5),
(6, 21, 19, 7, 9, 37.0),
(7, 23, 13, 2, 4, 28.0),
(7, 25, 15, 6, 7, 35.0),
(8, 27, 18, 5, 8, 36.0),
(8, 29, 11, 3, 6, 30.0),
(9, 31, 20, 7, 10, 39.0),
(9, 33, 17, 4, 8, 34.5),
(10, 35, 16, 6, 9, 33.0),
(10, 37, 14, 3, 5, 29.0);
