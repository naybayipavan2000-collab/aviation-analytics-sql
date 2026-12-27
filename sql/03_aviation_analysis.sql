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
