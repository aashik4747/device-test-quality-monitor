# Device Test Quality Monitor (simulated data)

A practice project that simulates device testing, finds a failing station and reports it.
All data is made up.

## Tools
Python (pyodbc), SQL Server Express, SSMS, Power BI Desktop

## Files
- `schema.sql`: database and tables (run first, once)
- `generate.py`: creates test data
- `queries.sql`: analysis and ticket queries
- `Device Test Quality Monitor.pbix`: dashboard
- `root_cause_report.md`: findings
- `sop_station_failure.md`: steps to handle a station failure

## Result
ST3's failure rate rose from 3.4% to 23.5% after test 200.
13 serial numbers were used more than once.
The fault and the repeats were added on purpose.

## Setup
Run `schema.sql`, then `python generate.py`, then `queries.sql`.
