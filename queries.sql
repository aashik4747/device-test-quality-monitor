USE SupportDB;

-- 1. Failure rate by station
SELECT station, COUNT(*) AS tests,
       SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) AS failures,
       CAST(100.0 * SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS failure_pct
FROM test_results
GROUP BY station
ORDER BY failure_pct DESC;

-- 2. Failures by batch of 100 tests
SELECT (test_id - 1) / 100 + 1 AS batch, station, COUNT(*) AS tests,
       SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) AS failures
FROM test_results
GROUP BY (test_id - 1) / 100, station
ORDER BY batch, station;

-- 3. ST3 before and after test 200
SELECT CASE WHEN test_id <= 200 THEN 'Before' ELSE 'After' END AS period,
       COUNT(*) AS tests,
       SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) AS failures,
       CAST(100.0 * SUM(CASE WHEN result = 'FAIL' THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,1)) AS failure_pct
FROM test_results
WHERE station = 'ST3'
GROUP BY CASE WHEN test_id <= 200 THEN 'Before' ELSE 'After' END;

-- 4. Duplicate serial numbers
SELECT serial_no, COUNT(*) AS times_used
FROM devices
GROUP BY serial_no
HAVING COUNT(*) > 1;

-- 5. Create tickets for failures (skips tickets that already exist)
INSERT INTO tickets (serial_no, issue, priority, status, opened_at)
SELECT r.serial_no,
       CONCAT('Test failed at ', r.station, ', error ', r.error_code),
       CASE WHEN r.station = 'ST3' THEN 'High' ELSE 'Medium' END,
       'Open', r.tested_at
FROM test_results r
WHERE r.result = 'FAIL'
  AND NOT EXISTS (SELECT 1 FROM tickets t
                  WHERE t.serial_no = r.serial_no AND t.opened_at = r.tested_at);
