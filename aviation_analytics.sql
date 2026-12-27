-- Aviation Analytics | MySQL 8.0
-- Run once in a new, empty database. No existing database is dropped.
CREATE DATABASE aviation_analytics_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE aviation_analytics_demo;

CREATE TABLE Airports (
    AirportID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Airlines (
    AirlineID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    Origin INT NOT NULL,
    Destination INT NOT NULL,
    DepartureTime DATETIME NOT NULL,
    ArrivalTime DATETIME NOT NULL,
    AirlineID INT NOT NULL,
    FOREIGN KEY (Origin) REFERENCES Airports(AirportID),
    FOREIGN KEY (Destination) REFERENCES Airports(AirportID),
    FOREIGN KEY (AirlineID) REFERENCES Airlines(AirlineID),
    CHECK (Origin <> Destination),
    CHECK (ArrivalTime >= DepartureTime)
) ENGINE=InnoDB;

CREATE TABLE Passengers (
    PassengerID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    FrequentFlyerStatus VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY,
    PassengerID INT NOT NULL,
    FlightID INT NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (PassengerID) REFERENCES Passengers(PassengerID),
    FOREIGN KEY (FlightID) REFERENCES Flights(FlightID),
    CHECK (Price >= 0)
) ENGINE=InnoDB;

-- Sample data adapted from the original project. Names anonymized; DOB omitted.
USE aviation_analytics_demo;
START TRANSACTION;
INSERT INTO Airports (AirportID, Name, Location, Country) VALUES
(1, 'Indira Gandhi International Airport', 'Delhi', 'India'),
(2, 'Chhatrapati Shivaji Maharaj International Airport', 'Mumbai', 'India'),
(3, 'Heathrow Airport', 'London', 'UK'),
(4, 'John F. Kennedy International Airport', 'New York', 'USA'),
(5, 'Dubai International Airport', 'Dubai', 'UAE');

INSERT INTO Airlines (AirlineID, Name, Country) VALUES
(1, 'Air India', 'India'),
(2, 'British Airways', 'UK'),
(3, 'Emirates', 'UAE'),
(4, 'Delta Airlines', 'USA'),
(5, 'IndiGo', 'India');

INSERT INTO Flights (FlightID, Origin, Destination, DepartureTime, ArrivalTime, AirlineID) VALUES
(101, 1, 3, '2025-08-01 06:00', '2025-08-01 12:00', 1),
(102, 2, 4, '2025-08-02 10:00', '2025-08-02 20:00', 4),
(103, 5, 2, '2025-08-03 05:30', '2025-08-03 09:30', 3),
(104, 3, 1, '2025-08-04 13:00', '2025-08-04 21:00', 2),
(105, 4, 5, '2025-08-05 08:00', '2025-08-05 16:00', 4),
(106, 1, 2, '2025-08-06 07:00', '2025-08-06 09:00', 5),
(107, 2, 5, '2025-08-07 18:00', '2025-08-07 22:30', 1),
(108, 5, 1, '2025-08-08 03:00', '2025-08-08 09:00', 3),
(109, 4, 3, '2025-08-09 14:00', '2025-08-09 22:00', 4),
(110, 3, 5, '2025-08-10 11:00', '2025-08-10 19:00', 2),
(111, 2, 1, '2025-08-11 05:30', '2025-08-11 07:30', 5),
(112, 1, 4, '2025-08-12 06:45', '2025-08-12 14:45', 1),
(113, 4, 2, '2025-08-13 08:00', '2025-08-13 16:30', 4),
(114, 3, 2, '2025-08-14 10:15', '2025-08-14 18:15', 2),
(115, 5, 4, '2025-08-15 23:30', '2025-08-16 07:30', 3),
(116, 1, 2, '2025-08-16 10:00', '2025-08-16 11:55', 1);

INSERT INTO Passengers (PassengerID, Name, FrequentFlyerStatus) VALUES
(201, 'Passenger 201', 'Gold'),
(202, 'Passenger 202', 'Silver'),
(203, 'Passenger 203', 'Platinum'),
(204, 'Passenger 204', 'None'),
(205, 'Passenger 205', 'Gold'),
(206, 'Passenger 206', 'None'),
(207, 'Passenger 207', 'Silver'),
(208, 'Passenger 208', 'Gold'),
(209, 'Passenger 209', 'None'),
(210, 'Passenger 210', 'Platinum'),
(211, 'Passenger 211', 'Silver'),
(212, 'Passenger 212', 'None'),
(213, 'Passenger 213', 'Gold'),
(214, 'Passenger 214', 'Silver'),
(215, 'Passenger 215', 'Platinum'),
(216, 'Passenger 216', 'None'),
(217, 'Passenger 217', 'Gold'),
(218, 'Passenger 218', 'Silver'),
(219, 'Passenger 219', 'None'),
(220, 'Passenger 220', 'Gold'),
(221, 'Passenger 221', 'Silver'),
(222, 'Passenger 222', 'None'),
(223, 'Passenger 223', 'Platinum'),
(224, 'Passenger 224', 'Gold'),
(225, 'Passenger 225', 'Silver');

INSERT INTO Tickets (TicketID, PassengerID, FlightID, Price) VALUES
(301, 201, 101, 6500.00),
(302, 202, 102, 7200.00),
(303, 203, 103, 8500.00),
(304, 204, 104, 9200.00),
(305, 205, 105, 4500.00),
(306, 206, 106, 3200.00),
(307, 207, 107, 6100.00),
(308, 208, 108, 8900.00),
(309, 209, 109, 5100.00),
(310, 210, 110, 9600.00),
(311, 211, 101, 7300.00),
(312, 212, 102, 4700.00),
(313, 213, 103, 8800.00),
(314, 214, 104, 5300.00),
(315, 215, 105, 7600.00),
(316, 216, 106, 8100.00),
(317, 217, 107, 9900.00),
(318, 218, 108, 3400.00),
(319, 219, 109, 3900.00),
(320, 220, 110, 5600.00),
(321, 221, 101, 9200.00),
(322, 222, 102, 2900.00),
(323, 223, 103, 10400.00),
(324, 224, 104, 3300.00),
(325, 225, 105, 4100.00),
(326, 201, 106, 5200.00),
(327, 202, 107, 6200.00),
(328, 203, 108, 5800.00),
(329, 204, 109, 4700.00),
(330, 205, 110, 8200.00),
(331, 206, 101, 7900.00),
(332, 207, 102, 6500.00),
(333, 208, 103, 8700.00),
(334, 209, 104, 3300.00),
(335, 210, 105, 5500.00),
(336, 211, 106, 6300.00),
(337, 212, 107, 3100.00),
(338, 213, 108, 7100.00),
(339, 214, 109, 4600.00),
(340, 215, 110, 8800.00),
(341, 216, 101, 5700.00),
(342, 217, 102, 6200.00),
(343, 218, 103, 4300.00),
(344, 219, 104, 6500.00),
(345, 220, 105, 7900.00),
(346, 221, 106, 9700.00),
(347, 202, 107, 3600.00),
(348, 223, 108, 7100.00),
(349, 224, 109, 8300.00),
(350, 225, 110, 5100.00),
(351, 201, 101, 5900.00),
(352, 202, 102, 9900.00),
(353, 203, 103, 10400.00),
(354, 204, 104, 6800.00);

COMMIT;

USE aviation_analytics_demo;

-- Q1. Identify the busiest departure airport(s).
WITH DepartureCounts AS (
    SELECT A.AirportID, A.Name AS AirportName, COUNT(F.FlightID) AS TotalFlights
    FROM Airports A
    LEFT JOIN Flights F ON A.AirportID = F.Origin
    GROUP BY A.AirportID, A.Name
), Ranked AS (
    SELECT *, DENSE_RANK() OVER (ORDER BY TotalFlights DESC) AS PositionRank
    FROM DepartureCounts
)
SELECT AirportName, TotalFlights
FROM Ranked
WHERE PositionRank = 1
ORDER BY AirportName;

-- Q2. Total ticket sales per airline.
SELECT AL.Name AS AirlineName, COUNT(T.TicketID) AS TicketsSold
FROM Airlines AL
LEFT JOIN Flights F ON AL.AirlineID = F.AirlineID
LEFT JOIN Tickets T ON F.FlightID = T.FlightID
GROUP BY AL.AirlineID, AL.Name
ORDER BY TicketsSold DESC, AirlineName;

-- Q3. List IndiGo flights with origin and destination names.
SELECT F.FlightID, A1.Name AS OriginAirport, A2.Name AS DestinationAirport,
       F.DepartureTime, F.ArrivalTime
FROM Flights F
INNER JOIN Airlines AL ON F.AirlineID = AL.AirlineID
INNER JOIN Airports A1 ON F.Origin = A1.AirportID
INNER JOIN Airports A2 ON F.Destination = A2.AirportID
WHERE AL.Name = 'IndiGo'
ORDER BY F.FlightID;

-- Q4. Top operating airlines per departure airport, including ties.
WITH FlightCounts AS (
    SELECT Origin, AirlineID, COUNT(*) AS FlightCount
    FROM Flights
    GROUP BY Origin, AirlineID
), RankedAirlines AS (
    SELECT *, DENSE_RANK() OVER (PARTITION BY Origin ORDER BY FlightCount DESC) AS PositionRank
    FROM FlightCounts
)
SELECT A.Name AS AirportName, AL.Name AS AirlineName, R.FlightCount
FROM RankedAirlines R
INNER JOIN Airports A ON R.Origin = A.AirportID
INNER JOIN Airlines AL ON R.AirlineID = AL.AirlineID
WHERE R.PositionRank = 1
ORDER BY AirportName, AirlineName;

-- Q5. Classify elapsed schedule time as short (<2 h), medium (2–5 h), long (>5 h).
SELECT FlightID, DepartureTime, ArrivalTime,
       ROUND(TIMESTAMPDIFF(SECOND, DepartureTime, ArrivalTime) / 3600.0, 2) AS DurationHours,
       CASE
           WHEN TIMESTAMPDIFF(SECOND, DepartureTime, ArrivalTime) < 7200 THEN 'Short'
           WHEN TIMESTAMPDIFF(SECOND, DepartureTime, ArrivalTime) <= 18000 THEN 'Medium'
           ELSE 'Long'
       END AS FlightCategory
FROM Flights
ORDER BY FlightID;

-- Q6. First and last booked departure and unique flights per passenger.
SELECT P.PassengerID, P.Name AS PassengerName,
       MIN(F.DepartureTime) AS FirstFlight,
       MAX(F.DepartureTime) AS LastFlight,
       COUNT(DISTINCT F.FlightID) AS TotalFlights
FROM Passengers P
LEFT JOIN Tickets T ON P.PassengerID = T.PassengerID
LEFT JOIN Flights F ON T.FlightID = F.FlightID
GROUP BY P.PassengerID, P.Name
ORDER BY P.PassengerID;

-- Q7. Highest-priced ticket(s) per directed route.
WITH RouteTickets AS (
    SELECT F.FlightID, F.Origin, F.Destination, T.TicketID, T.Price,
           RANK() OVER (PARTITION BY F.Origin, F.Destination ORDER BY T.Price DESC) AS PriceRank
    FROM Tickets T
    INNER JOIN Flights F ON T.FlightID = F.FlightID
)
SELECT RT.FlightID, A1.Name AS OriginAirport, A2.Name AS DestinationAirport,
       RT.Price, RT.TicketID
FROM RouteTickets RT
INNER JOIN Airports A1 ON RT.Origin = A1.AirportID
INNER JOIN Airports A2 ON RT.Destination = A2.AirportID
WHERE RT.PriceRank = 1
ORDER BY OriginAirport, DestinationAirport, RT.TicketID;

-- Q8. Highest-spending passenger(s) per frequent-flyer status.
WITH SpendingByPassenger AS (
    SELECT P.PassengerID, P.Name, P.FrequentFlyerStatus, SUM(T.Price) AS TotalSpent
    FROM Passengers P
    INNER JOIN Tickets T ON P.PassengerID = T.PassengerID
    GROUP BY P.PassengerID, P.Name, P.FrequentFlyerStatus
), RankedSpending AS (
    SELECT *, RANK() OVER (PARTITION BY FrequentFlyerStatus ORDER BY TotalSpent DESC) AS SpendingRank
    FROM SpendingByPassenger
)
SELECT PassengerID, Name AS PassengerName, FrequentFlyerStatus, TotalSpent
FROM RankedSpending
WHERE SpendingRank = 1
ORDER BY FrequentFlyerStatus, PassengerID;

USE aviation_analytics_demo;

-- Expected sample counts: 5, 5, 16, 25, 54; total price 352600.
SELECT (SELECT COUNT(*) FROM Airports) AS Airports,
       (SELECT COUNT(*) FROM Airlines) AS Airlines,
       (SELECT COUNT(*) FROM Flights) AS Flights,
       (SELECT COUNT(*) FROM Passengers) AS Passengers,
       (SELECT COUNT(*) FROM Tickets) AS Tickets,
       (SELECT SUM(Price) FROM Tickets) AS TotalTicketValue;
-- Six scheduled flights have no ticket record.
SELECT F.FlightID FROM Flights F LEFT JOIN Tickets T ON F.FlightID = T.FlightID
WHERE T.TicketID IS NULL ORDER BY F.FlightID;
-- Five passenger-flight pairs contain more than one ticket. Retain as separate records.
SELECT PassengerID, FlightID, COUNT(*) AS TicketCount
FROM Tickets GROUP BY PassengerID, FlightID HAVING COUNT(*) > 1
ORDER BY PassengerID, FlightID;
-- Check for orphans (expected zero rows).
SELECT T.TicketID FROM Tickets T LEFT JOIN Passengers P ON T.PassengerID=P.PassengerID
LEFT JOIN Flights F ON T.FlightID=F.FlightID
WHERE P.PassengerID IS NULL OR F.FlightID IS NULL;
