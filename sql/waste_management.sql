CREATE DATABASE Waste_Management;
Use Waste_Management;

SELECT * 
FROM cleaned_data;

SELECT COUNT(*) AS Total 
FROM cleaned_data;


-- Which zones have the highest and lowest total waste collection?
SELECT Zone,
       SUM(Collected_Tonnes) AS Total_Waste
FROM cleaned_data
GROUP BY Zone
ORDER BY Total_Waste DESC;

-- -------------------------------------------------------------------------------------
-- What types of waste are collected in each zone?
SELECT Zone,
       Waste_Type,
       COUNT(*) AS Collections
FROM cleaned_data
GROUP BY Zone, Waste_Type
ORDER BY Zone, Collections DESC;


-- Which vehicle types are most commonly used in each zone?
SELECT Zone,
       Vehicle_Type,
       COUNT(*) AS Usage_Count
FROM cleaned_data
GROUP BY Zone, Vehicle_Type
ORDER BY Zone, Usage_Count DESC;


-- Which contractors operate in each zone?
SELECT DISTINCT
       Zone,
       Contractor
FROM cleaned_data
ORDER BY Zone, Contractor;


-- Which zones have the highest collection completion rates?
SELECT Zone,
       ROUND(
           100 * SUM(CASE WHEN Collection_Status='Completed' THEN 1 ELSE 0 END)
           / COUNT(*),2
       ) AS Completion_Rate
FROM cleaned_data
GROUP BY Zone
ORDER BY Completion_Rate DESC;


-- Which zones experience the most delays and missed collections?
SELECT Zone,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM cleaned_data
WHERE Collection_Status IN ('Delayed','Missed')
GROUP BY Zone, Collection_Status
ORDER BY Total_Collections DESC;


-- What are the most common delay reasons in each zone?
SELECT Zone,
       Delay_Reason,
       COUNT(*) AS Frequency
FROM cleaned_data
GROUP BY Zone, Delay_Reason
ORDER BY Zone, Frequency DESC;


-- Which zones receive the highest number of complaints?
SELECT Zone,
       SUM(Complaints_Received) AS Total_Complaints
FROM cleaned_data
GROUP BY Zone
ORDER BY Total_Complaints DESC;


-- Which zones record the highest overtime?
SELECT Zone,
       SUM(Overtime_Min) AS Total_Overtime
FROM cleaned_data
GROUP BY Zone
ORDER BY Total_Overtime DESC;


-- Which zones have the highest fuel consumption?
SELECT Zone,
       SUM(Fuel_Consumed_L) AS Fuel_Consumption
FROM cleaned_data
GROUP BY Zone
ORDER BY Fuel_Consumption DESC;


-- Which zones have the longest average trip duration?
SELECT Zone,
       AVG(Trip_Duration_Min) AS Avg_Trip_Duration
FROM cleaned_data
GROUP BY Zone
ORDER BY Avg_Trip_Duration DESC;


-- Which zones have the longest average distance travelled?
SELECT Zone,
       AVG(Distance_KM) AS Avg_Distance
FROM cleaned_data
GROUP BY Zone
ORDER BY Avg_Distance DESC;


-- Which zones have the highest operating costs?
SELECT Zone,
       SUM(Operating_Cost_INR) AS Total_Cost
FROM cleaned_data
GROUP BY Zone
ORDER BY Total_Cost DESC;