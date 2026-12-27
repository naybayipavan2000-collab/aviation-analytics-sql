# Validation

All eight query result sets were generated from the supplied, anonymized seed dataset using a SQLite compatibility harness. MySQL-specific database selection, InnoDB DDL options, transaction syntax and TIMESTAMPDIFF were adapted for the test harness; TIMESTAMPDIFF was evaluated in seconds. Foreign-key checks, row counts, sample totals, ties, missing ticket records and duration bands passed.

The SQL files target MySQL 8.0. A real MySQL server was not available in the packaging environment, so MySQL execution itself has not been independently verified. Run the supplied scripts in MySQL Workbench and cross-check the CSVs before marking the repository as MySQL-tested.

## Control totals

- Airports 5; Airlines 5; Flights 16; Passengers 25; Tickets 54.
- Ticket value 352,600; 6 flight records without tickets.
- 5 repeated passenger-flight pairs.
- 8 query outputs; the Q4 result contains 7 rows including the 3-way Mumbai tie.
- The Gold loyalty group contains 2 tied highest spenders.

The CSVs are expected sample results, not exports from your machine.
