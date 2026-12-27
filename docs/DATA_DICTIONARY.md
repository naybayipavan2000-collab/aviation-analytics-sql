# Data dictionary

| Table | Column | Type | Meaning |
|---|---|---|---|
| Airports | AirportID | INT PK | Unique airport key |
| Airports | Name | VARCHAR(100) | Airport name |
| Airports | Location | VARCHAR(100) | City |
| Airports | Country | VARCHAR(50) | Country |
| Airlines | AirlineID | INT PK | Unique carrier key |
| Airlines | Name | VARCHAR(100) | Carrier name |
| Airlines | Country | VARCHAR(50) | Carrier country |
| Flights | FlightID | INT PK | Unique flight record |
| Flights | Origin | INT FK | Departure airport key |
| Flights | Destination | INT FK | Arrival airport key |
| Flights | DepartureTime | DATETIME | Scheduled departure; timezone unspecified |
| Flights | ArrivalTime | DATETIME | Scheduled arrival; timezone unspecified |
| Flights | AirlineID | INT FK | Operating airline |
| Passengers | PassengerID | INT PK | Unique passenger identifier |
| Passengers | Name | VARCHAR(100) | Anonymized label |
| Passengers | FrequentFlyerStatus | VARCHAR(50) | Loyalty tier, including None |
| Tickets | TicketID | INT PK | Unique ticket record |
| Tickets | PassengerID | INT FK | Passenger identifier |
| Tickets | FlightID | INT FK | Associated flight |
| Tickets | Price | DECIMAL(10,2) | Ticket value; currency unspecified |

PK = primary key. FK = foreign key. Airports are referenced twice by Flights; Flights and Passengers each have a one-to-many relationship to Tickets. A passenger can own multiple ticket records for one flight.
