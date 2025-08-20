SELECT p.PlayerName, g.GameDate, g.Location
FROM Players p
JOIN Attendance a ON p.PlayerID = a.PlayerID
JOIN Games g ON a.GameID = g.GameID
WHERE p.PlayerName = 'Alice Brown';

SELECT p.PlayerName, AVG(ps.Points) AS AvgPoints
FROM Players p
JOIN PerformanceStats ps ON p.PlayerID = ps.PlayerID
GROUP BY p.PlayerName
ORDER BY AvgPoints DESC
LIMIT 5;

SELECT t.TeamName, c.CoachName
FROM Teams t
JOIN Coaches c ON t.TeamID = c.TeamID;

SELECT g.GameDate, g.Location, p.PlayerName
FROM Games g
JOIN Attendance a ON g.GameID = a.GameID
JOIN Players p ON a.PlayerID = p.PlayerID
ORDER BY g.GameDate;

CREATE OR REPLACE VIEW PlayerAveragePerformance AS
SELECT
    p.PlayerID,
    p.PlayerName,
    AVG(ps.Points) AS AvgPoints,
    AVG(ps.Assists) AS AvgAssists,
    AVG(ps.Rebounds) AS AvgRebounds
FROM PerformanceStats ps
JOIN Players p ON ps.PlayerID = p.PlayerID
GROUP BY p.PlayerID, p.PlayerName;

CREATE OR REPLACE VIEW GameAttendance AS
SELECT
    g.GameID,
    g.GameDate,
    g.Location,
    COUNT(a.PlayerID) AS PlayersAttended
FROM Games g
LEFT JOIN Attendance a ON g.GameID = a.GameID
GROUP BY g.GameID, g.GameDate, g.Location;
