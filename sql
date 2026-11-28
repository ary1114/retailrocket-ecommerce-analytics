
-- ============================================================
-- RETAILROCKET E-COMMERCE ANALYTICS
-- SQL ANALYSIS | DUCKDB
-- ============================================================


-- 1. DATA VALIDATION

SELECT COUNT(*) AS total_rows
FROM events;

DESCRIBE events;


-- 2. EVENT ANALYSIS

SELECT
    event,
    COUNT(*) AS total_events,
    COUNT(DISTINCT visitorid) AS unique_visitors,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM events),
        2
    ) AS event_percentage
FROM events
GROUP BY event
ORDER BY total_events DESC;


-- 3. TOP 10 PRODUCTS BY VIEWS

SELECT
    itemid,
    COUNT(*) FILTER (WHERE event = 'view') AS views,
    COUNT(DISTINCT visitorid)
        FILTER (WHERE event = 'view') AS unique_viewers,
    COUNT(*) FILTER (WHERE event = 'addtocart') AS cart_events,
    COUNT(*) FILTER (WHERE event = 'transaction')
        AS transaction_events
FROM events
GROUP BY itemid
ORDER BY views DESC
LIMIT 10;


-- 4. DAILY ACTIVITY VIEW

CREATE OR REPLACE VIEW daily_activity AS
SELECT
    event_date,
    COUNT(*) AS total_events,
    COUNT(DISTINCT visitorid) AS unique_visitors,
    COUNT(*) FILTER (WHERE event = 'view') AS views,
    COUNT(*) FILTER (WHERE event = 'addtocart') AS cart_events,
    COUNT(*) FILTER (WHERE event = 'transaction') AS transactions
FROM events
GROUP BY event_date;


-- 5. PRODUCT PERFORMANCE VIEW

CREATE OR REPLACE VIEW product_performance AS
SELECT
    itemid,
    COUNT(*) FILTER (WHERE event = 'view') AS views,
    COUNT(DISTINCT visitorid)
        FILTER (WHERE event = 'view') AS unique_viewers,
    COUNT(*) FILTER (WHERE event = 'addtocart') AS cart_events,
    COUNT(DISTINCT visitorid)
        FILTER (WHERE event = 'addtocart') AS cart_visitors,
    COUNT(*) FILTER (WHERE event = 'transaction') AS transaction_events,
    COUNT(DISTINCT visitorid)
        FILTER (WHERE event = 'transaction') AS transaction_visitors
FROM events
GROUP BY itemid;


-- 6. VISITOR SEGMENTATION VIEW

CREATE OR REPLACE VIEW visitor_segments AS
WITH visitor_summary AS (
    SELECT
        visitorid,
        COUNT(*) AS total_events,
        COUNT(*) FILTER (WHERE event = 'addtocart') AS cart_events,
        COUNT(*) FILTER (WHERE event = 'transaction') AS transaction_events
    FROM events
    GROUP BY visitorid
)
SELECT
    visitorid,
    total_events,
    CASE
        WHEN transaction_events > 0 THEN 'Transacting Visitors'
        WHEN cart_events > 0 THEN 'Cart-Only Visitors'
        WHEN total_events > 1 THEN 'Repeat Browsers'
        ELSE 'Single-Event Visitors'
    END AS visitor_segment
FROM visitor_summary;


-- 7. VISITOR SEGMENT SUMMARY VIEW

CREATE OR REPLACE VIEW visitor_segment_summary AS
SELECT
    visitor_segment,
    COUNT(*) AS total_visitors,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS visitor_percentage
FROM visitor_segments
GROUP BY visitor_segment;


-- 8. WEEKDAY AND HOURLY ACTIVITY VIEW
-- Excludes incomplete boundary dates.

CREATE OR REPLACE VIEW weekday_hour_activity AS
SELECT
    day_of_week,
    event_hour,
    COUNT(*) AS total_events,
    COUNT(DISTINCT visitorid) AS unique_visitors,
    COUNT(*) FILTER (WHERE event = 'transaction') AS transactions
FROM events
WHERE event_date > DATE '2015-05-03'
  AND event_date < DATE '2015-09-18'
GROUP BY day_of_week, event_hour;


-- 9. VALIDATE THE ANALYTICAL VIEWS

SELECT * FROM daily_activity ORDER BY event_date;

SELECT * FROM product_performance LIMIT 10;

SELECT * FROM visitor_segment_summary
ORDER BY total_visitors DESC;

SELECT * FROM weekday_hour_activity
ORDER BY day_of_week, event_hour;


-- END OF ANALYSIS

