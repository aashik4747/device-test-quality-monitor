import pyodbc, random, time
from datetime import datetime

drivers = [d for d in pyodbc.drivers() if "for SQL Server" in d]
con = pyodbc.connect(
    f"DRIVER={{{drivers[-1]}}};SERVER=localhost\\SQLEXPRESS;"
    "DATABASE=SupportDB;Trusted_Connection=yes;TrustServerCertificate=yes",
    autocommit=True)
cur = con.cursor()

count, serial = 0, None
while True:
    count += 1
    if serial is None or random.random() > 0.02:   # about 2% repeat a serial
        serial = f"SN{random.randrange(10**8):08d}"
    cur.execute("INSERT INTO devices VALUES (?,?,?,?)", serial,
                random.choice(["Phone", "Tablet", "Watch"]),
                random.choice(["Chennai", "Pune"]), datetime.now())
    station = random.choice(["ST1", "ST2", "ST3"])
    # planted problem: ST3 fails more often after 200 devices
    fail = random.random() < (0.30 if station == "ST3" and count > 200 else 0.03)
    cur.execute("INSERT INTO test_results (serial_no, station, result, error_code, tested_at) "
                "VALUES (?,?,?,?,?)", serial, station, "FAIL" if fail else "PASS",
                "E101" if fail else None, datetime.now())
    print(count, serial, station, "FAIL" if fail else "PASS")
    time.sleep(1)
