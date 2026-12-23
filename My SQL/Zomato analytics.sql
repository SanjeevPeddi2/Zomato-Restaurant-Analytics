-- ****  Zomato Restaurant Data Analysis  **** -- 

-- ** OBJECTIVES **
-- 1.Market landscape
-- 2.Cuisines
-- 3.Pricing
-- 4.Service Features

-- *************************************************
-- Database Setup
-- *************************************************

-- 1. Create the project database
CREATE DATABASE Zomato_Analytics;

-- 2. Select the database to work in
USE zomato_analytics;

-- =================================================
-- Table Exploration
-- =================================================

-- 3. List all tables in the database
SHOW TABLES FROM zomato_analytics;

-- 4. View the structure of the restaurant_data table
DESCRIBE restaurant_data;

-- ==================================================
-- Data Cleaning: Column Name Fixes
-- ==================================================

-- 5. Fix the hidden BOM character in the restaurant_data ID column
ALTER TABLE restaurant_data
RENAME COLUMN `ï»¿RestaurantID` TO RestaurantID;

-- 6. Fix the hidden BOM character in the calendar date column
ALTER TABLE calendar
RENAME COLUMN `ï»¿Date` TO Date;

-- 7. Fix the hidden BOM character in the country_code column
ALTER TABLE country_code
RENAME COLUMN `ï»¿CountryCode` TO CountryCode;

-- ******************************
-- 1. Market Landscape
-- We have 4 KPI's and 2 Visuals
-- ******************************
-- ============================================
-- KPI 1.1: Total Restaurants
-- ============================================
SELECT COUNT(*) AS Total_Restaurants
FROM restaurant_data;

-- ============================================
-- KPI 1.2: Total Countries
-- ============================================
SELECT COUNT(DISTINCT country) AS Total_Countries
FROM restaurant_data;

-- ============================================
-- KPI 1.3: Total Cities
-- ============================================
SELECT COUNT(DISTINCT city) AS Total_Cities
FROM restaurant_data;

-- ============================================
-- KPI 1.4: Overall Average Rating
-- ============================================
SELECT ROUND(AVG(rating), 2) AS Average_Rating
FROM restaurant_data
WHERE rating > 0;

-- =============================================
-- Visual 1.1: Top 10 Cities by Restaurant Count	
-- =============================================

SELECT
    Country,
    COUNT(RestaurantID) AS Total_Restaurants
FROM restaurant_data
GROUP BY country
ORDER BY Total_Restaurants DESC;

-- =============================================
-- Visual 1.2: Market Size vs Quality by City
-- =============================================

SELECT
    city,
    ROUND(AVG(Rating), 2) AS Average_Rating
FROM restaurant_data
WHERE Rating > 0
GROUP BY city
ORDER BY Average_Rating DESC;


-- **********************************************
-- 2. Cuisines
-- We have 3 KPI's and 2 Visuals
-- **********************************************

-- ================================================
-- KPI 2.1: Distinct Cuisines
-- ================================================

SELECT COUNT(DISTINCT cuisines) AS Total_Cuisine_Types
FROM restaurant_data;

-- =================================================
-- KPI 2.2: Most Common Cuisine	
-- =================================================

SELECT cuisines, COUNT(*) AS Restaurant_Count
FROM restaurant_data
GROUP BY cuisines
ORDER BY Restaurant_Count DESC
limit 1;

-- ======================================================
-- KPI 2.3: Highest Rated Cuisine
-- ======================================================

SELECT cuisines,
       ROUND(AVG(rating), 2) AS Average_Rating
FROM restaurant_data
WHERE rating > 0
GROUP BY cuisines
ORDER BY Average_Rating DESC
LIMIT 1;

-- ======================================================
-- Visual 2.1: Top 10 Most Common Cuisines
-- ======================================================

SELECT cuisines,
       COUNT(*) AS Restaurant_Count
FROM restaurant_data
GROUP BY cuisines
ORDER BY Restaurant_Count DESC
LIMIT 10;

-- =========================================================
-- Visual 2.2: Cuisines Ranked by Average Rating
-- =========================================================
SELECT cuisines,
       ROUND(AVG(rating), 2) AS Average_Rating
FROM restaurant_data
WHERE rating > 0
GROUP BY cuisines
ORDER BY Average_Rating DESC
LIMIT 10;


-- ************************************************************
-- 3. Pricing
-- We have 3 KPI's and 2 Visuals
-- ************************************************************

-- ============================================================
-- KPI 3.1: Average Votes
-- ============================================================

SELECT ROUND(AVG(votes), 0) AS Average_Votes
FROM restaurant_data;

-- ============================================================
-- KPI 3.2: Average Cost for Two
-- ============================================================

SELECT ROUND(AVG(average_cost_for_two), 2)
       AS Average_Cost_For_Two
FROM restaurant_data;
 
-- =============================================================
-- KPI 3.3: Average Restaurant Rating
-- =============================================================

SELECT ROUND(AVG(rating), 2)
       AS Average_Rating
FROM restaurant_data
WHERE rating > 0;

-- ===============================================================
-- Visual 3.1: Average Rating and Votes by Price Range
-- ===============================================================

SELECT
    price_range,
    ROUND(AVG(rating), 2) AS Average_Rating
FROM restaurant_data
WHERE rating > 0
GROUP BY price_range
ORDER BY price_range;

-- ====================================================================
-- Visual 3.2: Average Cost vs Average Votes by Price Range
-- ====================================================================
SELECT
    price_range,
    ROUND(AVG(average_cost_for_two), 2) AS Average_Cost,
    ROUND(AVG(votes), 0) AS Average_Votes
FROM restaurant_data
GROUP BY price_range
ORDER BY price_range;


-- *****************************************************************
-- 4.Service Features
-- We have 2 KPI's and 2 Visuals
-- *****************************************************************

-- ================================================================
-- KPI 4.1: Restaurants Offering Online Delivery
-- ================================================================

SELECT COUNT(*) AS Online_Delivery_Restaurants
FROM restaurant_data
WHERE has_online_delivery = 'Yes';

-- ===================================================================
-- KPI 4.2: Restaurants Offering Table Booking
-- ===================================================================

SELECT COUNT(*) AS Table_Booking_Restaurants
FROM restaurant_data
WHERE has_table_booking = 'Yes';

-- ==================================================================
-- Visual 4.1: Restaurants by Online Delivery Availability
-- ==================================================================

SELECT
    has_online_delivery,
    COUNT(*) AS Restaurant_Count
FROM restaurant_data
GROUP BY has_online_delivery;

-- =================================================================
-- Visual 4.2: Average Rating by Service Features
-- =================================================================

SELECT
    has_online_delivery,
    has_table_booking,
    ROUND(AVG(rating), 2) AS Average_Rating
FROM restaurant_data
WHERE rating > 0
GROUP BY has_online_delivery, has_table_booking;
