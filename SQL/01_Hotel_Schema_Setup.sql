DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    mail_id TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE bookings (
    booking_id TEXT PRIMARY KEY,
    booking_date TEXT NOT NULL,
    room_no TEXT NOT NULL,
    user_id TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id TEXT PRIMARY KEY,
    item_name TEXT NOT NULL,
    item_rate REAL NOT NULL
);

CREATE TABLE booking_commercials (
    id TEXT PRIMARY KEY,
    booking_id TEXT NOT NULL,
    bill_id TEXT NOT NULL,
    bill_date TEXT NOT NULL,
    item_id TEXT NOT NULL,
    item_quantity REAL NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('usr-1001', 'John Doe', '9700000001', 'john.doe@example.com', '12 Lake View Road, Bengaluru'),
('usr-1002', 'Jane Smith', '9700000002', 'jane.smith@example.com', '44 MG Road, Mysuru'),
('usr-1003', 'Alice Brown', '9700000003', 'alice.brown@example.com', '87 Palm Street, Mumbai'),
('usr-1004', 'Bob Lee', '9700000004', 'bob.lee@example.com', '91 FC Road, Pune'),
('usr-1005', 'Rita Patel', '9700000005', 'rita.patel@example.com', '11 GST Road, Chennai');

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-1001', '2021-01-08 09:15:00', 'rm-101', 'usr-1001'),
('bk-1002', '2021-01-18 14:20:00', 'rm-205', 'usr-1002'),
('bk-1003', '2021-02-11 10:30:00', 'rm-109', 'usr-1003'),
('bk-1004', '2021-02-22 18:05:00', 'rm-310', 'usr-1004'),
('bk-1005', '2021-10-05 11:25:00', 'rm-402', 'usr-1001'),
('bk-1006', '2021-10-11 16:10:00', 'rm-118', 'usr-1002'),
('bk-1007', '2021-10-20 08:45:00', 'rm-515', 'usr-1003'),
('bk-1008', '2021-11-02 12:00:00', 'rm-208', 'usr-1002'),
('bk-1009', '2021-11-15 19:40:00', 'rm-303', 'usr-1004'),
('bk-1010', '2021-11-28 07:50:00', 'rm-612', 'usr-1001');

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-101', 'Tawa Paratha', 18),
('itm-102', 'Mix Veg', 89),
('itm-103', 'Breakfast Buffet', 250),
('itm-104', 'Laundry Service', 120),
('itm-105', 'Room Service Combo', 450),
('itm-106', 'Spa Session', 600);

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('bc-1001', 'bk-1001', 'bl-1001', '2021-01-08 12:05:00', 'itm-101', 4),
('bc-1002', 'bk-1001', 'bl-1001', '2021-01-08 12:05:00', 'itm-103', 1),
('bc-1003', 'bk-1002', 'bl-1002', '2021-01-18 19:10:00', 'itm-102', 2),
('bc-1004', 'bk-1002', 'bl-1002', '2021-01-18 19:10:00', 'itm-104', 1),
('bc-1005', 'bk-1003', 'bl-1003', '2021-02-11 13:00:00', 'itm-105', 1),
('bc-1006', 'bk-1003', 'bl-1003', '2021-02-11 13:00:00', 'itm-101', 2),
('bc-1007', 'bk-1004', 'bl-1004', '2021-02-22 20:20:00', 'itm-106', 1),
('bc-1008', 'bk-1004', 'bl-1004', '2021-02-22 20:20:00', 'itm-104', 2),
('bc-1009', 'bk-1005', 'bl-1005', '2021-10-05 13:45:00', 'itm-106', 1),
('bc-1010', 'bk-1005', 'bl-1005', '2021-10-05 13:45:00', 'itm-105', 1),
('bc-1011', 'bk-1005', 'bl-1005', '2021-10-05 13:45:00', 'itm-104', 1),
('bc-1012', 'bk-1006', 'bl-1006', '2021-10-11 18:30:00', 'itm-103', 2),
('bc-1013', 'bk-1006', 'bl-1006', '2021-10-11 18:30:00', 'itm-102', 3),
('bc-1014', 'bk-1007', 'bl-1007', '2021-10-20 10:10:00', 'itm-106', 2),
('bc-1015', 'bk-1007', 'bl-1007', '2021-10-20 10:10:00', 'itm-105', 1),
('bc-1016', 'bk-1008', 'bl-1008', '2021-11-02 14:25:00', 'itm-103', 1),
('bc-1017', 'bk-1008', 'bl-1008', '2021-11-02 14:25:00', 'itm-101', 2),
('bc-1018', 'bk-1009', 'bl-1009', '2021-11-15 21:00:00', 'itm-106', 1),
('bc-1019', 'bk-1009', 'bl-1009', '2021-11-15 21:00:00', 'itm-103', 1),
('bc-1020', 'bk-1009', 'bl-1009', '2021-11-15 21:00:00', 'itm-104', 1),
('bc-1021', 'bk-1010', 'bl-1010', '2021-11-28 09:10:00', 'itm-105', 2),
('bc-1022', 'bk-1010', 'bl-1010', '2021-11-28 09:10:00', 'itm-102', 1);
