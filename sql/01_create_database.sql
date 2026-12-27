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
