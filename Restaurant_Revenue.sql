-- SQL queries equivalent to the Tableau analyses
-- Data source: daily_sales table (92 rows, March 1 - May 31, 2026)

-- Query 1: Daily sales trend (Slide 1)
-- Returns each day's total revenue across the 3-month period
SELECT 
    date,
    day_of_week,
    total_sales
FROM daily_sales
ORDER BY date;

-- Query 2: Average revenue by day of week (Slide 2)
-- Identifies the busiest and slowest days of the week
SELECT 
    day_of_week,
    AVG(total_sales) AS avg_revenue,
    COUNT(*) AS day_count
FROM daily_sales
GROUP BY day_of_week
ORDER BY avg_revenue DESC;

-- Query 3: Channel breakdown by day of week (Slide 3)
-- Shows revenue distribution across delivery, dine-in, and take-out
SELECT 
    day_of_week,
    AVG(delivery_sales) AS avg_delivery,
    AVG(dine_in_sales) AS avg_dine_in,
    AVG(take_out_sales) AS avg_take_out
FROM daily_sales
GROUP BY day_of_week
ORDER BY 
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END;

-- Query 4: Holiday comparison (Slide 4)
-- Compares major US holidays to non-holiday baseline
SELECT 
    COALESCE(holiday, 'Non-Holiday') AS day_type,
    AVG(total_sales) AS avg_revenue,
    COUNT(*) AS day_count
FROM daily_sales
GROUP BY COALESCE(holiday, 'Non-Holiday')
ORDER BY avg_revenue DESC;

-- Query 5: Weather impact on channel mix (Slide 5)
-- Tests hypothesis that weather shifts customer behavior across channels
SELECT 
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END AS weather_category,
    AVG(delivery_sales) AS avg_delivery,
    AVG(dine_in_sales) AS avg_dine_in,
    AVG(take_out_sales) AS avg_take_out,
    COUNT(*) AS day_count
FROM daily_sales
GROUP BY 
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END;

-- Query 6: Total revenue by weather (Slide 6)
-- Tests whether weather affects total revenue (it does not)
SELECT 
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END AS weather_category,
    AVG(total_sales) AS avg_total_revenue,
    COUNT(*) AS day_count
FROM daily_sales
GROUP BY 
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END;

-- Query 7: Weekday/weekend split within rainy days
-- Controls for day-of-week when measuring weather impact
SELECT 
    CASE 
        WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END AS weather_category,
    AVG(total_sales) AS avg_revenue,
    COUNT(*) AS day_count
FROM daily_sales
GROUP BY 
    CASE 
        WHEN day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END,
    CASE 
        WHEN conditions LIKE '%Rain%' THEN 'Rainy'
        ELSE 'Clear/Cloudy'
    END
ORDER BY day_type, weather_category;

-- Query 8: Day-of-week % difference from baseline
-- Shows how each day compares to the overall daily average
SELECT 
    day_of_week,
    AVG(total_sales) AS avg_revenue,
    (AVG(total_sales) - (SELECT AVG(total_sales) FROM daily_sales)) 
        / (SELECT AVG(total_sales) FROM daily_sales) * 100 AS pct_vs_baseline
FROM daily_sales
GROUP BY day_of_week
ORDER BY avg_revenue DESC;

