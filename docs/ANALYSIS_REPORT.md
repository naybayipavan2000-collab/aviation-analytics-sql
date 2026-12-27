# Analysis report

## Executive summary

The sample contains 16 flight records, 54 ticket records and 25 passenger identifiers. The analysis measures operational flight frequency, ticket activity, price extremes, and loyalty-segment spending; it does not measure a real airline's market share or verified revenues.

| Query | Insight | Interpretation |
|---|---|---|
| Q1 | Delhi leads with 4 departures | Rank airports by recorded departures, not arrivals. |
| Q2 | Delta Airlines has 16 tickets (29.6%); Air India, British Airways and Emirates have 11 each; IndiGo has 5 | Counts refer only to this sample. |
| Q3 | IndiGo operates two recorded flights: Delhi–Mumbai and Mumbai–Delhi | The airport table is joined twice, once for origin and once for destination. |
| Q4 | Delhi: Air India (3); Dubai: Emirates (3); Heathrow: British Airways (3); JFK: Delta Airlines (3); Mumbai: Air India, Delta Airlines, and IndiGo (1 each) | DENSE_RANK returns all joint winners. |
| Q5 | Short: 1; Medium: 4; Long: 11 | Schedule-time arithmetic with thresholds <2, 2–5, and >5 hours. |
| Q6 | Multiple ticket rows exist for five passenger-flight pairs | COUNT(DISTINCT FlightID) measures unique booked flights; MIN/MAX use scheduled departures. |
| Q7 | Highest observed ticket price is 10,400 | Ranking is by directed origin/destination route and preserves ties. |
| Q8 | Gold: 17,600 each (two passengers); Silver: 26,900; Platinum: 24,700; None: 20,700 | Spending is the sum of recorded ticket values per passenger, not independently verified realized revenue. |

## Reconciliation

- Five airports, five airlines, sixteen flights, twenty-five passengers, fifty-four tickets.
- Total ticket price: 352,600 (currency unspecified).
- Flight IDs 111–116 have no ticket rows; these are not automatically canceled flights.
- Ticket IDs uniquely identify transactions. Five passenger-flight pairs repeat; they are kept, not presumed erroneous.
- No original passenger names or dates of birth are published.

## Suggested discussion in an interview

“I designed a five-table relational aviation database and built eight SQL analyses. I joined the airport table twice for route reporting, used partitioned ranking to identify market leaders in the sample, and handled tied ranks and duplicate ticket-to-flight relationships explicitly. I reconciled counts and ticket values before reporting findings. The next step is scaling the same analytical approach to a documented public aviation dataset.”
