-- Update these values when you want a different reporting period.
WITH params AS (
    SELECT '2021' AS report_year, '02' AS report_month
)
SELECT * FROM params;

-- Q1. Find the revenue we got from each sales channel in a given year.
WITH params AS (
    SELECT '2021' AS report_year
)
SELECT
    cs.sales_channel,
    ROUND(SUM(cs.amount), 2) AS revenue
FROM clinic_sales cs
JOIN params p
    ON strftime('%Y', cs.datetime) = p.report_year
GROUP BY cs.sales_channel
ORDER BY revenue DESC;

-- Q2. Find top 10 most valuable customers for a given year.
WITH params AS (
    SELECT '2021' AS report_year
)
SELECT
    c.uid,
    c.name,
    ROUND(SUM(cs.amount), 2) AS total_revenue
FROM clinic_sales cs
JOIN customer c
    ON c.uid = cs.uid
JOIN params p
    ON strftime('%Y', cs.datetime) = p.report_year
GROUP BY c.uid, c.name
ORDER BY total_revenue DESC, c.name
LIMIT 10;

-- Q3. Find month-wise revenue, expense, profit, and status for a given year.
WITH params AS (
    SELECT '2021' AS report_year
),
monthly_revenue AS (
    SELECT
        strftime('%Y-%m', datetime) AS month_key,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
    GROUP BY strftime('%Y-%m', datetime)
),
monthly_expense AS (
    SELECT
        strftime('%Y-%m', datetime) AS month_key,
        SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
    GROUP BY strftime('%Y-%m', datetime)
)
SELECT
    COALESCE(r.month_key, e.month_key) AS month_key,
    ROUND(COALESCE(r.revenue, 0), 2) AS revenue,
    ROUND(COALESCE(e.expense, 0), 2) AS expense,
    ROUND(COALESCE(r.revenue, 0) - COALESCE(e.expense, 0), 2) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) >= 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM monthly_revenue r
LEFT JOIN monthly_expense e
    ON e.month_key = r.month_key
UNION
SELECT
    COALESCE(r.month_key, e.month_key) AS month_key,
    ROUND(COALESCE(r.revenue, 0), 2) AS revenue,
    ROUND(COALESCE(e.expense, 0), 2) AS expense,
    ROUND(COALESCE(r.revenue, 0) - COALESCE(e.expense, 0), 2) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) >= 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM monthly_expense e
LEFT JOIN monthly_revenue r
    ON r.month_key = e.month_key
WHERE r.month_key IS NULL
ORDER BY month_key;

-- Q4. For each city, find the most profitable clinic for a given month.
WITH params AS (
    SELECT '2021' AS report_year, '02' AS report_month
),
revenue AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
      AND strftime('%m', datetime) = (SELECT report_month FROM params)
    GROUP BY cid
),
expense AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
      AND strftime('%m', datetime) = (SELECT report_month FROM params)
    GROUP BY cid
),
profit_by_clinic AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN revenue r
        ON r.cid = cl.cid
    LEFT JOIN expense e
        ON e.cid = cl.cid
),
ranked AS (
    SELECT
        city,
        cid,
        clinic_name,
        ROUND(profit, 2) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY profit DESC, clinic_name
        ) AS rn
    FROM profit_by_clinic
)
SELECT city, cid, clinic_name, profit
FROM ranked
WHERE rn = 1
ORDER BY city;

-- Q5. For each state, find the second least profitable clinic for a given month.
WITH params AS (
    SELECT '2021' AS report_year, '02' AS report_month
),
revenue AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic_sales
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
      AND strftime('%m', datetime) = (SELECT report_month FROM params)
    GROUP BY cid
),
expense AS (
    SELECT cid, SUM(amount) AS expense
    FROM expenses
    WHERE strftime('%Y', datetime) = (SELECT report_year FROM params)
      AND strftime('%m', datetime) = (SELECT report_month FROM params)
    GROUP BY cid
),
profit_by_clinic AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN revenue r
        ON r.cid = cl.cid
    LEFT JOIN expense e
        ON e.cid = cl.cid
),
ranked AS (
    SELECT
        state,
        cid,
        clinic_name,
        ROUND(profit, 2) AS profit,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY profit ASC, clinic_name
        ) AS rn
    FROM profit_by_clinic
)
SELECT state, cid, clinic_name, profit
FROM ranked
WHERE rn = 2
ORDER BY state;
