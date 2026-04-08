DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    mobile TEXT NOT NULL
);

CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT NOT NULL,
    cid TEXT NOT NULL,
    amount REAL NOT NULL,
    datetime TEXT NOT NULL,
    sales_channel TEXT NOT NULL,
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT NOT NULL,
    description TEXT NOT NULL,
    amount REAL NOT NULL,
    datetime TEXT NOT NULL,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-1001', 'Alpha Care', 'Bengaluru', 'Karnataka', 'India'),
('cnc-1002', 'Prime Health', 'Mysuru', 'Karnataka', 'India'),
('cnc-1003', 'Sunrise Clinic', 'Mumbai', 'Maharashtra', 'India'),
('cnc-1004', 'Westside Clinic', 'Pune', 'Maharashtra', 'India'),
('cnc-1005', 'Lotus Clinic', 'Chennai', 'Tamil Nadu', 'India');

INSERT INTO customer (uid, name, mobile) VALUES
('cus-1001', 'Jon Doe', '9800000001'),
('cus-1002', 'Anita Roy', '9800000002'),
('cus-1003', 'Vikram Shah', '9800000003'),
('cus-1004', 'Sara Khan', '9800000004'),
('cus-1005', 'Manoj Iyer', '9800000005'),
('cus-1006', 'Priya Das', '9800000006');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-1001', 'cus-1001', 'cnc-1001', 18000, '2021-01-05 10:15:00', 'walk-in'),
('ord-1002', 'cus-1002', 'cnc-1001', 12000, '2021-01-18 14:25:00', 'online'),
('ord-1003', 'cus-1003', 'cnc-1002', 9500, '2021-01-21 09:40:00', 'referral'),
('ord-1004', 'cus-1004', 'cnc-1003', 22000, '2021-01-24 16:00:00', 'online'),
('ord-1005', 'cus-1005', 'cnc-1004', 14000, '2021-01-27 13:30:00', 'walk-in'),
('ord-1006', 'cus-1006', 'cnc-1005', 11000, '2021-01-29 11:00:00', 'online'),
('ord-1007', 'cus-1001', 'cnc-1001', 15000, '2021-02-03 10:10:00', 'walk-in'),
('ord-1008', 'cus-1002', 'cnc-1002', 13000, '2021-02-07 12:15:00', 'online'),
('ord-1009', 'cus-1003', 'cnc-1003', 21000, '2021-02-11 15:45:00', 'referral'),
('ord-1010', 'cus-1004', 'cnc-1004', 17000, '2021-02-16 17:25:00', 'walk-in'),
('ord-1011', 'cus-1005', 'cnc-1001', 9000, '2021-03-02 09:20:00', 'referral'),
('ord-1012', 'cus-1006', 'cnc-1005', 16000, '2021-03-18 18:50:00', 'online'),
('ord-1013', 'cus-1002', 'cnc-1003', 8000, '2021-03-20 14:05:00', 'walk-in'),
('ord-1014', 'cus-1001', 'cnc-1004', 12500, '2021-03-22 10:35:00', 'online');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-1001', 'cnc-1001', 'medical supplies', 7000, '2021-01-10 08:00:00'),
('exp-1002', 'cnc-1002', 'staff salaries', 6000, '2021-01-12 08:00:00'),
('exp-1003', 'cnc-1003', 'rent', 9000, '2021-01-15 08:00:00'),
('exp-1004', 'cnc-1004', 'equipment maintenance', 5000, '2021-01-17 08:00:00'),
('exp-1005', 'cnc-1005', 'medical supplies', 6500, '2021-01-19 08:00:00'),
('exp-1006', 'cnc-1001', 'staff salaries', 9000, '2021-02-10 08:00:00'),
('exp-1007', 'cnc-1002', 'rent', 7000, '2021-02-12 08:00:00'),
('exp-1008', 'cnc-1003', 'medical supplies', 11000, '2021-02-14 08:00:00'),
('exp-1009', 'cnc-1004', 'staff salaries', 8000, '2021-02-16 08:00:00'),
('exp-1010', 'cnc-1001', 'marketing', 4000, '2021-03-11 08:00:00'),
('exp-1011', 'cnc-1003', 'staff salaries', 9500, '2021-03-14 08:00:00'),
('exp-1012', 'cnc-1004', 'rent', 6000, '2021-03-16 08:00:00'),
('exp-1013', 'cnc-1005', 'equipment maintenance', 7000, '2021-03-19 08:00:00');
