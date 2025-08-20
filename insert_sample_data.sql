INSERT INTO Teams (TeamName) VALUES
('Eagles'),
('Tigers'),
('Sharks');

INSERT INTO Coaches (CoachName, TeamID) VALUES
('Coach Miller', 1),
('Coach Smith', 2),
('Coach Johnson', 3);

INSERT INTO Players (PlayerName, TeamID) VALUES
('Alice Brown', 1),
('Bob White', 1),
('Charlie Green', 2),
('Diana Black', 2),
('Ethan Gray', 3);

INSERT INTO Games (GameDate, Location) VALUES
('2025-01-15', 'Stadium A'),
('2025-01-22', 'Stadium B'),
('2025-02-01', 'Stadium C');

INSERT INTO Attendance (PlayerID, GameID) VALUES
(1, 1), (2, 1), (3, 1),
(1, 2), (4, 2), (5, 2),
(2, 3), (3, 3), (5, 3);

INSERT INTO PerformanceStats (PlayerID, GameID, Points, Assists, Rebounds) VALUES
(1, 1, 15, 5, 7),
(2, 1, 20, 3, 10),
(3, 1, 8, 7, 4),

(1, 2, 25, 6, 5),
(4, 2, 10, 2, 8),
(5, 2, 18, 4, 6),

(2, 3, 22, 5, 11),
(3, 3, 12, 8, 7),
(5, 3, 30, 3, 9);
