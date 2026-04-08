-- Q1. For every user, get the user_id and last booked room_no.
WITH ranked_bookings AS (
    SELECT
        u.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY u.user_id
            ORDER BY b.booking_date DESC
        ) AS rn
    FROM users u
    LEFT JOIN bookings b
        ON b.user_id = u.user_id
)
SELECT user_id, room_no AS last_booked_room_no, booking_date AS last_booking_date
FROM ranked_bookings
WHERE rn = 1
ORDER BY user_id;

-- Q2. Get booking_id and total billing amount of every booking created in November 2021.
SELECT
    b.booking_id,
    ROUND(SUM(bc.item_quantity * i.item_rate), 2) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc
    ON bc.booking_id = b.booking_id
JOIN items i
    ON i.item_id = bc.item_id
WHERE strftime('%Y', b.booking_date) = '2021'
  AND strftime('%m', b.booking_date) = '11'
GROUP BY b.booking_id
ORDER BY b.booking_id;

-- Q3. Get bill_id and bill amount of all bills raised in October 2021 having bill amount > 1000.
SELECT
    bc.bill_id,
    ROUND(SUM(bc.item_quantity * i.item_rate), 2) AS bill_amount
FROM booking_commercials bc
JOIN items i
    ON i.item_id = bc.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
  AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bill_amount DESC;

-- Q4. Determine the most ordered and least ordered item of each month of year 2021.
WITH monthly_item_orders AS (
    SELECT
        strftime('%Y-%m', bc.bill_date) AS bill_month,
        i.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i
        ON i.item_id = bc.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y-%m', bc.bill_date), i.item_id, i.item_name
),
ranked_items AS (
    SELECT
        bill_month,
        item_id,
        item_name,
        total_quantity,
        DENSE_RANK() OVER (
            PARTITION BY bill_month
            ORDER BY total_quantity DESC, item_name
        ) AS most_rank,
        DENSE_RANK() OVER (
            PARTITION BY bill_month
            ORDER BY total_quantity ASC, item_name
        ) AS least_rank
    FROM monthly_item_orders
)
SELECT bill_month, 'most_ordered' AS item_category, item_id, item_name, total_quantity
FROM ranked_items
WHERE most_rank = 1
UNION ALL
SELECT bill_month, 'least_ordered' AS item_category, item_id, item_name, total_quantity
FROM ranked_items
WHERE least_rank = 1
ORDER BY bill_month, item_category DESC;

-- Q5. Find the customers with the second highest bill value of each month of year 2021.
WITH bill_totals AS (
    SELECT
        strftime('%Y-%m', bc.bill_date) AS bill_month,
        bc.bill_id,
        b.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b
        ON b.booking_id = bc.booking_id
    JOIN users u
        ON u.user_id = b.user_id
    JOIN items i
        ON i.item_id = bc.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y-%m', bc.bill_date), bc.bill_id, b.user_id, u.name
),
ranked_bills AS (
    SELECT
        bill_month,
        bill_id,
        user_id,
        name,
        ROUND(bill_amount, 2) AS bill_amount,
        DENSE_RANK() OVER (
            PARTITION BY bill_month
            ORDER BY bill_amount DESC
        ) AS bill_rank
    FROM bill_totals
)
SELECT bill_month, bill_id, user_id, name, bill_amount
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY bill_month, bill_id;
