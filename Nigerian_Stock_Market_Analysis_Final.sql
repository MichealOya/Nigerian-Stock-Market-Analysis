-- =====================================================
-- PROJECT: NIGERIAN STOCK MARKET ANALYSIS
-- TOOL: MySQL
-- OBJECTIVE: Analyse company prices, sector performance
-- and stock positions within their 52-week trading ranges.
-- =====================================================
-- PROJECT HEADER

-- =========================================
-- 1. DATABASE CREATION AND TABLE DESIGN
-- =========================================
-- -----------------------------------------
-- TABLE 2: DAILY PRICES
-- Stores daily stock prices and trading information.
-- -----------------------------------------

CREATE DATABASE ngx_stock_analysis;

USE ngx_stock_analysis;

CREATE TABLE companies (
    symbol VARCHAR(20) PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    sector VARCHAR(100)
);
CREATE TABLE daily_prices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    symbol VARCHAR(20) NOT NULL,
    report_date DATE NOT NULL,
    last_trade_date DATE,
    market_price DECIMAL(18,2),
    business_done_price DECIMAL(18,2),
    trading_quantity BIGINT,
    high_52_week DECIMAL(18,2),
    low_52_week DECIMAL(18,2),
    eps DECIMAL(18,2),
    pe_ratio DECIMAL(18,2),

    FOREIGN KEY (symbol) REFERENCES companies(symbol),
    UNIQUE (symbol, report_date)
);

SHOW TABLES;
USE ngx_stock_analysis;

INSERT INTO companies (symbol, company_name, sector)
VALUES
('GTCO', 'Guaranty Trust Holding Company PLC', 'Financial Services'),
('BUAFOODS', 'BUA Foods PLC', 'Consumer Goods'),
('AIRTELAFRI', 'Airtel Africa PLC', 'ICT'),
('BUACEMENT', 'BUA Cement PLC', 'Industrial Goods'),
('FIDSON', 'Fidson Healthcare PLC', 'Healthcare'),
('PRESCO', 'Presco PLC', 'Agriculture'),
('NESTLE', 'Nestle Nigeria PLC', 'Consumer Goods'),
('CWG', 'CWG PLC', 'ICT'),
('AIICO', 'AIICO Insurance PLC', 'Financial Services'),
('DANGSUGAR', 'Dangote Sugar Refinery PLC', 'Consumer Goods');
SELECT * FROM companies;
SELECT
    symbol,
    company_name,
    sector
FROM companies
ORDER BY sector, company_name;
USE ngx_stock_analysis;

INSERT INTO daily_prices (
    symbol,
    report_date,
    last_trade_date,
    market_price,
    business_done_price,
    trading_quantity,
    high_52_week,
    low_52_week
)
VALUES
('PRESCO', '2026-11-19', '2026-11-19', 1656.80, 1491.20, 1000, 2315.40, 1425.00),
('BUAFOODS', '2026-11-19', '2026-11-19', 760.60, 684.70, 2, 967.00, 734.20),
('DANGSUGAR', '2026-11-19', '2026-11-19', 70.00, 68.50, 200, 95.80, 53.55),
('NESTLE', '2026-11-19', '2026-11-19', 2650.00, 2625.00, 284, 3395.00, 1780.00),
('AIICO', '2026-11-19', '2026-11-19', 3.97, 3.97, 3000, 5.21, 3.15),
('GTCO', '2026-11-19', '2026-11-19', 116.00, 115.90, 35, 156.95, 80.50),
('FIDSON', '2026-11-19', '2026-11-19', 91.80, 88.00, 8000, 136.50, 43.00),
('AIRTELAFRI', '2026-11-19', '2026-11-19', 6258.20, 5632.40, 21000, 6300.00, 2497.00),
('CWG', '2026-11-19', '2026-11-19', 18.70, 18.10, 2000, 25.40, 15.30),
('BUACEMENT', '2026-11-19', '2026-11-19', 298.00, 287.20, 40, 460.00, 151.20);
SELECT * FROM daily_prices;
SELECT
    symbol,
    market_price,
    business_done_price,
    trading_quantity
FROM daily_prices
ORDER BY market_price DESC;

SELECT
    SUM(trading_quantity) AS total_trading_quantity
FROM daily_prices;
SELECT
    AVG(trading_quantity) AS average_market_price
FROM daily_prices;
SELECT
    AVG(market_price) AS average_market_price
FROM daily_prices;
SELECT
    MAX(market_price) AS highest_market_price,
    MIN(market_price) AS lowest_market_price
FROM daily_prices;

SELECT
    c.sector,
    AVG(d.market_price) AS average_market_price
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
GROUP BY c.sector;
SELECT
    c.sector,
    AVG(d.market_price) AS average_market_price,
    COUNT(*) AS number_of_companies,
    SUM(d.trading_quantity) AS total_trading_quantity
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
GROUP BY c.sector
HAVING SUM(d.trading_quantity) > 1000
ORDER BY total_trading_quantity DESC;

SELECT
    c.company_name,
    d.symbol,
    d.market_price,
    d.trading_quantity
FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol
ORDER BY d.market_price DESC;

SELECT
    c.company_name,
    d.symbol,
    d.trading_quantity
FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol
ORDER BY d.trading_quantity DESC
LIMIT 1;
SELECT
    c.company_name,
    d.symbol,
    d.trading_quantity
FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol
ORDER BY d.trading_quantity DESC
LIMIT 3;
SELECT
    c.company_name,
    SUM(d.trading_quantity) AS total_trading_quantity
FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol
GROUP BY c.company_name
ORDER BY total_trading_quantity DESC;
SELECT
    c.company_name,
    d.market_price
FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol
WHERE d.market_price > (
    SELECT AVG(market_price)
    FROM daily_prices
);
SELECT 
    c.company_name, 
    d.market_price,
    CASE 
        WHEN d.market_price > 2000 THEN 'Above ₦2,000'
        WHEN d.market_price >= 500 AND d.market_price <= 2000 THEN 'Between ₦500 and ₦2,000'
        ELSE 'Below ₦500'
    END AS price_category
FROM daily_prices d
JOIN companies c 
    ON d.symbol = c.symbol;



SELECT 
    c.company_name, 
    d.trading_quantity,
    CASE 
        WHEN d.trading_quantity > 5000 THEN 'High Volume'
        WHEN d.trading_quantity >= 1000 AND d.trading_quantity <= 5000 THEN 'Medium Volume'
        ELSE 'Low Volume'
    END AS trading_activity
FROM daily_prices d
JOIN companies c 
    ON d.symbol = c.symbol;

SELECT
    c.sector,
    COUNT(DISTINCT c.symbol) AS number_of_companies,
    ROUND(AVG(d.market_price), 2) AS average_market_price,
    SUM(d.trading_quantity) AS total_trading_quantity
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
GROUP BY c.sector
ORDER BY total_trading_quantity DESC;

SELECT
    c.company_name,
    c.sector,
    SUM(d.trading_quantity) AS total_trading_quantity,
    ROUND(AVG(d.market_price), 2) AS average_market_price
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
GROUP BY
    c.company_name,
    c.sector
ORDER BY total_trading_quantity DESC
LIMIT 5;


SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.trading_quantity,
    RANK() OVER (
        ORDER BY d.trading_quantity DESC
    ) AS trading_volume_rank
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
ORDER BY trading_volume_rank
LIMIT 5;
SELECT
    c.sector,
    COUNT(DISTINCT c.symbol) AS number_of_companies,
    SUM(d.trading_quantity) AS total_trading_quantity,
    ROUND(AVG(d.market_price), 2) AS average_market_price
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
GROUP BY c.sector
ORDER BY total_trading_quantity DESC;
SELECT
    c.sector,
    c.company_name,
    d.market_price
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
WHERE d.market_price = (
    SELECT MAX(d2.market_price)
    FROM daily_prices d2
    JOIN companies c2
        ON d2.symbol = c2.symbol
    WHERE c2.sector = c.sector
)
ORDER BY d.market_price DESC;
DESCRIBE daily_prices;
SELECT *
FROM daily_prices
LIMIT 10;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT symbol) AS unique_companies,
    COUNT(DISTINCT report_date) AS reporting_dates
FROM daily_prices;
SELECT
    COUNT(*) AS total_records,
    SUM(market_price IS NULL) AS missing_market_price,
    SUM(trading_quantity IS NULL) AS missing_trading_quantity,
    SUM(eps IS NULL) AS missing_eps,
    SUM(pe_ratio IS NULL) AS missing_pe_ratio
FROM daily_prices;
SELECT
    d.symbol,
    COUNT(*) AS price_records
FROM daily_prices d
LEFT JOIN companies c
    ON d.symbol = c.symbol
WHERE c.symbol IS NULL
GROUP BY d.symbol;
SELECT
    COUNT(*) AS total_companies,
    COUNT(DISTINCT symbol) AS unique_symbols
FROM companies;
SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.high_52_week,
    d.low_52_week,
    d.trading_quantity,

    ROUND(
        (d.market_price / NULLIF(d.high_52_week, 0)) * 100,
        2
    ) AS percentage_of_52_week_high,

    ROUND(
        ((d.high_52_week - d.market_price)
        / NULLIF(d.high_52_week, 0)) * 100,
        2
    ) AS percentage_below_52_week_high

FROM daily_prices d
JOIN companies c
    ON d.symbol = c.symbol

ORDER BY percentage_of_52_week_high DESC;

SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.high_52_week,

    ROUND(
        (d.market_price / d.high_52_week) * 100,
        2
    ) AS percentage_of_52_week_high,

    CASE
        WHEN (d.market_price / d.high_52_week) * 100 >= 90
            THEN 'Near 52-Week High'

        WHEN (d.market_price / d.high_52_week) * 100 >= 75
            THEN 'Moderately Close'

        ELSE 'Far from 52-Week High'
    END AS price_position

FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.high_52_week > 0

ORDER BY percentage_of_52_week_high DESC;

SELECT
    c.sector,
    COUNT(c.symbol) AS number_of_companies,

    ROUND(AVG(d.market_price), 2) AS average_market_price,

    ROUND(
        AVG((d.market_price / d.high_52_week) * 100),
        2
    ) AS average_percentage_of_52_week_high

FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.high_52_week > 0

GROUP BY c.sector

ORDER BY average_percentage_of_52_week_high DESC;


SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.high_52_week,

    ROUND(
        (d.market_price / d.high_52_week) * 100,
        2
    ) AS percentage_of_52_week_high,

    CASE
        WHEN (d.market_price / d.high_52_week) * 100 >= 80
            THEN 'Strong'
        WHEN (d.market_price / d.high_52_week) * 100 >= 70
            THEN 'Moderate'
        ELSE 'Weak'
    END AS price_position

FROM companies c

JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.high_52_week > 0

ORDER BY percentage_of_52_week_high DESC;
SELECT
    COUNT(*) AS total_companies,
    ROUND(AVG(market_price), 2) AS average_market_price,
    MAX(market_price) AS highest_market_price,
    MIN(market_price) AS lowest_market_price,
    ROUND(AVG(trading_quantity), 2) AS average_trading_quantity,
    ROUND(AVG(percentage_of_52_week_high), 2) AS average_position_near_52_week_high
FROM daily_prices
WHERE market_price IS NOT NULL;


SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.high_52_week,
    d.low_52_week
FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol
ORDER BY d.market_price DESC;
SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.low_52_week,
    d.high_52_week,

    ROUND(
        ((d.market_price - d.low_52_week) /
        (d.high_52_week - d.low_52_week)) * 100, 2
    ) AS position_within_52_week_range

FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.high_52_week > d.low_52_week

ORDER BY position_within_52_week_range DESC;
SELECT
    c.company_name,
    c.sector,
    d.market_price,
    d.low_52_week,
    d.high_52_week,

    ROUND(
        ((d.market_price - d.low_52_week) /
        (d.high_52_week - d.low_52_week)) * 100, 2
    ) AS position_within_52_week_range,

    CASE
        WHEN ((d.market_price - d.low_52_week) /
              (d.high_52_week - d.low_52_week)) * 100 >= 75
            THEN 'Near 52-Week High'
        WHEN ((d.market_price - d.low_52_week) /
              (d.high_52_week - d.low_52_week)) * 100 >= 50
            THEN 'Upper Half'
        WHEN ((d.market_price - d.low_52_week) /
              (d.high_52_week - d.low_52_week)) * 100 >= 25
            THEN 'Lower Half'
        ELSE 'Near 52-Week Low'
    END AS price_position

FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.high_52_week > d.low_52_week

ORDER BY position_within_52_week_range DESC;

-- =====================================================
-- SECTOR ANALYSIS: AVERAGE PRICE AND 52-WEEK RANGE POSITION
-- =====================================================
SELECT
    c.sector,
    COUNT(DISTINCT c.symbol) AS number_of_companies,
    ROUND(AVG(d.market_price), 2) AS average_market_price,
    ROUND(AVG(
        ((d.market_price - d.low_52_week) /
        (d.high_52_week - d.low_52_week)) * 100
    ), 2) AS average_52_week_position

FROM companies c
JOIN daily_prices d
    ON c.symbol = d.symbol

WHERE d.market_price IS NOT NULL
  AND d.high_52_week > d.low_52_week

GROUP BY c.sector

ORDER BY average_52_week_position DESC;

-- =====================================================
-- SECTOR RANKING: BASED ON 52-WEEK RANGE POSITION
-- =====================================================
WITH sector_analysis AS (
    SELECT
        c.sector,
        COUNT(DISTINCT c.symbol) AS number_of_companies,
        ROUND(
            AVG(
                ((d.market_price - d.low_52_week) /
                (d.high_52_week - d.low_52_week)) * 100
            ), 2
        ) AS average_52_week_position

    FROM companies c
    JOIN daily_prices d
        ON c.symbol = d.symbol

    WHERE d.market_price IS NOT NULL
      AND d.high_52_week > d.low_52_week

    GROUP BY c.sector
)

SELECT
    *,
    DENSE_RANK() OVER (
        ORDER BY average_52_week_position DESC
    ) AS sector_rank

FROM sector_analysis;
-- =====================================================
-- END OF PROJECT ANALYSIS
-- =====================================================