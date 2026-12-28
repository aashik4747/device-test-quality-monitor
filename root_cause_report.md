# Root Cause Report: High failures at ST3 (simulated data)

## Problem
Station ST3 had far more failures than ST1 and ST2.

## Impact
607 tests, 46 failures (7.58%). 34 of the 46 failures were at ST3.

## Findings
- ST3 failure rate, tests 1-200: 3.4% (2 of 59)
- ST3 failure rate, tests 201-607: 23.5% (32 of 136)
- ST1 and ST2 stayed low overall.
- Error code recorded: E101

## Cause
The data narrows the problem to ST3, starting around test 200.
The exact cause cannot be determined from this data.
(In this simulation, the fault was added on purpose.)

## Data quality issue
13 serial numbers were used more than once (27 device records, 14 extra repeats).
(These were also added on purpose.)

## Recommended actions
1. Check ST3 equipment, software and recent changes.
2. Retest failed devices on another station.
3. Monitor ST3's failure rate after the fix.
4. Clean up duplicates and block repeated serial numbers.
