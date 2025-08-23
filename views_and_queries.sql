SELECT CONCAT(p.FirstName, ' ', p.LastName) AS PlayerName,
       g.GameDate,
       g.Location
FROM Players p
JOIN Attendance a ON p.PlayerID = a.PlayerID
JOIN Games g ON a.GameID = g.GameID
WHERE p.FirstName = 'Alice' AND p.LastName = 'Brown';

SELECT CONCAT(p.FirstName, ' ', p.LastName) AS PlayerName,
       AVG(ps.PointsScored) AS AvgPoints
FROM Players p
JOIN performance_stats ps ON p.PlayerID = ps.PlayerID
GROUP BY p.PlayerID, PlayerName
ORDER BY AvgPoints DESC
LIMIT 5;

SELECT CONCAT(c.FirstName, ' ', c.LastName) AS CoachName, s.Role AS StakeholderRole
FROM Coaches c
JOIN Stakeholders s ON c.StakeholderID = s.StakeholderID;

SELECT g.GameDate, g.Location, CONCAT(p.FirstName, ' ', p.LastName) AS PlayerName
FROM Games g
JOIN Attendance a ON g.GameID = a.GameID
JOIN Players p ON a.PlayerID = p.PlayerID
ORDER BY g.GameDate;

CREATE OR REPLACE VIEW PlayerAveragePerformance AS
SELECT
    p.PlayerID,
    CONCAT(p.FirstName, ' ', p.LastName) AS PlayerName,
    AVG(ps.PointsScored) AS AvgPoints,
    AVG(ps.Assists) AS AvgAssists,
    AVG(ps.Rebounds) AS AvgRebounds
FROM performance_stats ps
JOIN Players p ON ps.PlayerID = p.PlayerID
GROUP BY p.PlayerID, PlayerName;

CREATE OR REPLACE VIEW GameAttendance AS
SELECT
    g.GameID,
    g.GameDate,
    g.Location,
    COUNT(a.PlayerID) AS PlayersAttended
FROM Games g
LEFT JOIN Attendance a ON g.GameID = a.GameID
GROUP BY g.GameID, g.GameDate, g.Location;
