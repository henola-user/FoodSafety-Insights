
DROP TABLE IF EXISTS violations;
DROP TABLE IF EXISTS inspections;
DROP TABLE IF EXISTS establishments;
DROP TABLE IF EXISTS violation_codes;

CREATE TABLE establishments (
    est_id TEXT PRIMARY KEY,
    name TEXT,
    address TEXT,
    borough TEXT,
    zip_code TEXT,
    cuisine TEXT,
    group_outlets INTEGER CHECK (group_outlets >= 0),
    permit_date TEXT
);

CREATE TABLE violation_codes (
    violation_code TEXT PRIMARY KEY,
    description TEXT,
    category TEXT,
    is_critical TEXT CHECK (is_critical IN ('0', '1', 'True', 'False')),
    points INTEGER CHECK (points >= 0)
);

CREATE TABLE inspections (
    inspection_id TEXT PRIMARY KEY,
    est_id TEXT NOT NULL,
    inspection_date TEXT,
    inspection_type TEXT,
    action TEXT,
    score REAL,
    grade TEXT,
    FOREIGN KEY (est_id) REFERENCES establishments(est_id)
);

CREATE TABLE violations (
    violation_id TEXT PRIMARY KEY,
    inspection_id TEXT NOT NULL,
    violation_code TEXT NOT NULL,
    critical_flag TEXT,
    FOREIGN KEY (inspection_id) REFERENCES inspections(inspection_id),
    FOREIGN KEY (violation_code) REFERENCES violation_codes(violation_code)
);

ALTER TABLE inspections ADD COLUMN inspection_year INTEGER;
ALTER TABLE inspections ADD COLUMN inspection_month INTEGER;

CREATE INDEX idx_inspections_est ON inspections(est_id);
CREATE INDEX idx_violations_ins ON violations(inspection_id);
CREATE INDEX idx_violations_code ON violations(violation_code);
