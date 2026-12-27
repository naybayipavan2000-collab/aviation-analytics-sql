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
