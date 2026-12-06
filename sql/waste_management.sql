CREATE DATABASE Waste_Management;
Use Waste_Management;

SELECT * 
FROM cleaned_data;

SELECT COUNT(*) AS Total 
FROM cleaned_data;


-- -------------------------------------------------------------------------------------

-- Which zones have the highest and lowest total waste collection?
SELECT Zone,
       SUM(Collected_Tonnes) AS Total_Waste
FROM cleaned_data
GROUP BY Zone
ORDER BY Total_Waste DESC;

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

-- -------------------------------------------------------------------------------------

-- Which waste type is collected most frequently?
SELECT Waste_Type,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Waste_Type
ORDER BY Total_Collections DESC;


-- What is the total quantity of each waste type collected?
SELECT Waste_Type,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Waste_Type
ORDER BY Total_Waste DESC;


-- Which vehicle types are most commonly used for each waste type?
SELECT Waste_Type,
       Vehicle_Type,
       COUNT(*) AS Usage_Count
FROM municipal_waste_collection
GROUP BY Waste_Type, Vehicle_Type
ORDER BY Waste_Type, Usage_Count DESC;


-- Which zones collect the highest quantities of each waste type?
SELECT Waste_Type,
       Zone,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Waste_Type, Zone
ORDER BY Waste_Type, Total_Waste DESC;


-- Which waste types have the lowest collection efficiency?
SELECT Waste_Type,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Waste_Type
ORDER BY Avg_Efficiency ASC;

-- -------------------------------------------------------------------------------------
-- Which vehicle types are used most frequently?
SELECT Vehicle_Type,
       COUNT(*) AS Usage_Count
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Usage_Count DESC;


-- Which contractors operate each vehicle type?
SELECT DISTINCT
       Vehicle_Type,
       Contractor
FROM municipal_waste_collection
ORDER BY Vehicle_Type, Contractor;


-- How much fuel does each vehicle type consume?
SELECT Vehicle_Type,
       SUM(Fuel_Consumed_L) AS Total_Fuel_Consumed
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Total_Fuel_Consumed DESC;


-- How many tonnes does each vehicle type collect?
SELECT Vehicle_Type,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Total_Waste DESC;


-- Which vehicle types have the highest fuel efficiency?
SELECT Vehicle_Type,
       AVG(Fuel_Efficiency) AS Avg_Fuel_Efficiency
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Fuel_Efficiency DESC;


-- Which vehicle types have the longest average trip duration?
SELECT Vehicle_Type,
       AVG(Trip_Duration_Min) AS Avg_Trip_Duration
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Trip_Duration DESC;


-- Which vehicle types have the longest average distance travelled?
SELECT Vehicle_Type,
       AVG(Distance_KM) AS Avg_Distance
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Distance DESC;


-- Which disposal sites are served by each vehicle type?
SELECT DISTINCT
       Vehicle_Type,
       Disposal_Site
FROM municipal_waste_collection
ORDER BY Vehicle_Type, Disposal_Site;


-- Which vehicle types have the highest average operating cost per tonne?
SELECT Vehicle_Type,
       AVG(Cost_Per_Tonne) AS Avg_Cost_Per_Tonne
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Cost_Per_Tonne DESC;


-- Which vehicle types have the highest collection completion rates?
SELECT Vehicle_Type,
       ROUND(
           100 * SUM(CASE WHEN Collection_Status='Completed' THEN 1 ELSE 0 END)
           / COUNT(*),2
       ) AS Completion_Rate
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Completion_Rate DESC;
-- -------------------------------------------------------------------------------------
-- Which contractors handle the highest number of collection operations?
SELECT Contractor,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Total_Collections DESC;


-- Which contractors have the highest collection completion rates?
SELECT Contractor,
       ROUND(
           100 * SUM(CASE WHEN Collection_Status='Completed' THEN 1 ELSE 0 END)
           / COUNT(*),2
       ) AS Completion_Rate
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Completion_Rate DESC;


-- Which contractors collect the highest total quantity of waste?
SELECT Contractor,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Total_Waste DESC;


-- Which contractors receive the highest number of complaints?
SELECT Contractor,
       SUM(Complaints_Received) AS Total_Complaints
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Total_Complaints DESC;


-- Which contractors record the highest overtime?
SELECT Contractor,
       SUM(Overtime_Min) AS Total_Overtime
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Total_Overtime DESC;


-- Which contractors have the highest average operating cost per tonne?
SELECT Contractor,
       AVG(Cost_Per_Tonne) AS Avg_Cost_Per_Tonne
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Avg_Cost_Per_Tonne DESC;


-- What are the most common delay reasons associated with each contractor?
SELECT Contractor,
       Delay_Reason,
       COUNT(*) AS Frequency
FROM municipal_waste_collection
GROUP BY Contractor, Delay_Reason
ORDER BY Contractor, Frequency DESC;
-- -------------------------------------------------------------------------------------
-- What is the distribution of collection statuses?
SELECT Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Total_Collections DESC;


-- How does collection status vary by zone?
SELECT Zone,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Zone, Collection_Status
ORDER BY Zone, Total_Collections DESC;


-- How does collection status vary by vehicle type?
SELECT Vehicle_Type,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Vehicle_Type, Collection_Status
ORDER BY Vehicle_Type, Total_Collections DESC;


-- How does collection status vary by contractor?
SELECT Contractor,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Contractor, Collection_Status
ORDER BY Contractor, Total_Collections DESC;


-- How does collection status vary by waste type?
SELECT Waste_Type,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Waste_Type, Collection_Status
ORDER BY Waste_Type, Total_Collections DESC;


-- How does collection status vary across different weather conditions?
SELECT Weather,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Weather, Collection_Status
ORDER BY Weather, Total_Collections DESC;


-- Does collection shortfall vary across collection statuses?
SELECT Collection_Status,
       AVG(Collection_Shortfall) AS Avg_Shortfall,
       SUM(Collection_Shortfall) AS Total_Shortfall
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Shortfall DESC;


-- Is trip duration associated with delayed or missed collections?
SELECT Collection_Status,
       AVG(Trip_Duration_Min) AS Avg_Trip_Duration
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Trip_Duration DESC;


-- Is distance travelled associated with delayed or missed collections?
SELECT Collection_Status,
       AVG(Distance_KM) AS Avg_Distance
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Distance DESC;


-- How does crew size vary across different collection statuses?
SELECT Collection_Status,
       AVG(Crew_Size) AS Avg_Crew_Size
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Crew_Size DESC;


-- How does overtime vary across collection statuses?
SELECT Collection_Status,
       AVG(Overtime_Min) AS Avg_Overtime,
       SUM(Overtime_Min) AS Total_Overtime
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Overtime DESC;


-- How does operating cost vary across collection statuses?
SELECT Collection_Status,
       AVG(Operating_Cost_INR) AS Avg_Cost,
       SUM(Operating_Cost_INR) AS Total_Cost
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Cost DESC;
-- -------------------------------------------------------------------------------------
-- Which disposal sites are used most frequently?
SELECT Disposal_Site,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Disposal_Site
ORDER BY Total_Collections DESC;


-- What is the total quantity of waste delivered to each disposal site?
SELECT Disposal_Site,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Disposal_Site
ORDER BY Total_Waste DESC;


-- Which waste types are delivered to each disposal site?
SELECT Disposal_Site,
       Waste_Type,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Disposal_Site, Waste_Type
ORDER BY Disposal_Site, Total_Collections DESC;


-- Which zones send the highest quantities of waste to each disposal site?
SELECT Disposal_Site,
       Zone,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Disposal_Site, Zone
ORDER BY Disposal_Site, Total_Waste DESC;
-- -------------------------------------------------------------------------------------
-- Which weather conditions occur most frequently?
SELECT Weather,
       COUNT(*) AS Frequency
FROM municipal_waste_collection
GROUP BY Weather
ORDER BY Frequency DESC;


-- How does collection status vary across different weather conditions?
SELECT Weather,
       Collection_Status,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Weather, Collection_Status
ORDER BY Weather, Total_Collections DESC;


-- Does collection efficiency differ across weather conditions?
SELECT Weather,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Weather
ORDER BY Avg_Efficiency DESC;


-- Which weather conditions are associated with the highest number of complaints?
SELECT Weather,
       SUM(Complaints_Received) AS Total_Complaints
FROM municipal_waste_collection
GROUP BY Weather
ORDER BY Total_Complaints DESC;
-- -------------------------------------------------------------------------------------
-- What are the most frequently reported delay reasons?
SELECT Delay_Reason,
       COUNT(*) AS Frequency
FROM municipal_waste_collection
GROUP BY Delay_Reason
ORDER BY Frequency DESC;


-- Which delay reasons are associated with the highest number of missed collections?
SELECT Delay_Reason,
       COUNT(*) AS Missed_Collections
FROM municipal_waste_collection
WHERE Collection_Status = 'Missed'
GROUP BY Delay_Reason
ORDER BY Missed_Collections DESC;


-- Which zones experience each delay reason most frequently?
SELECT Zone,
       Delay_Reason,
       COUNT(*) AS Frequency
FROM municipal_waste_collection
GROUP BY Zone, Delay_Reason
ORDER BY Zone, Frequency DESC;


-- Which contractors experience each delay reason most frequently?
SELECT Contractor,
       Delay_Reason,
       COUNT(*) AS Frequency
FROM municipal_waste_collection
GROUP BY Contractor, Delay_Reason
ORDER BY Contractor, Frequency DESC;
-- -------------------------------------------------------------------------------------
-- Which month has the highest total waste collection?
SELECT Collection_Month,
       SUM(Collected_Tonnes) AS Total_Waste
FROM municipal_waste_collection
GROUP BY Collection_Month
ORDER BY Total_Waste DESC;


-- Which month has the highest collection efficiency?
SELECT Collection_Month,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Collection_Month
ORDER BY Avg_Efficiency DESC;


-- Which months experience the most delayed collections?
SELECT Collection_Month,
       COUNT(*) AS Delayed_Collections
FROM municipal_waste_collection
WHERE Collection_Status = 'Delayed'
GROUP BY Collection_Month
ORDER BY Delayed_Collections DESC;


-- Which months experience the most missed collections?
SELECT Collection_Month,
       COUNT(*) AS Missed_Collections
FROM municipal_waste_collection
WHERE Collection_Status = 'Missed'
GROUP BY Collection_Month
ORDER BY Missed_Collections DESC;


-- Which months receive the highest number of complaints?
SELECT Collection_Month,
       SUM(Complaints_Received) AS Total_Complaints
FROM municipal_waste_collection
GROUP BY Collection_Month
ORDER BY Total_Complaints DESC;


-- Does collection performance vary by day of the week?
SELECT Collection_Day,
       AVG(Collection_Efficiency) AS Avg_Efficiency,
       ROUND(
          100 * SUM(CASE WHEN Collection_Status='Completed' THEN 1 ELSE 0 END)
          / COUNT(*),2
       ) AS Completion_Rate
FROM municipal_waste_collection
GROUP BY Collection_Day
ORDER BY Avg_Efficiency DESC;


-- Does collection performance vary by collection time?
SELECT HOUR(Collection_Time) AS Collection_Hour,
       AVG(Collection_Efficiency) AS Avg_Efficiency,
       COUNT(*) AS Total_Collections
FROM municipal_waste_collection
GROUP BY Collection_Hour
ORDER BY Collection_Hour;


-- Which months have the highest operating costs?
SELECT Collection_Month,
       SUM(Operating_Cost_INR) AS Total_Operating_Cost
FROM municipal_waste_collection
GROUP BY Collection_Month
ORDER BY Total_Operating_Cost DESC;
-- -------------------------------------------------------------------------------------
-- Is there a relationship between planned tonnes and collected tonnes?
SELECT Planned_Tonnes,
       Collected_Tonnes
FROM municipal_waste_collection;


-- Does crew size have a relationship with trip duration?
SELECT Crew_Size,
       AVG(Trip_Duration_Min) AS Avg_Trip_Duration
FROM municipal_waste_collection
GROUP BY Crew_Size
ORDER BY Crew_Size;


-- Does crew size have a relationship with overtime?
SELECT Crew_Size,
       AVG(Overtime_Min) AS Avg_Overtime
FROM municipal_waste_collection
GROUP BY Crew_Size
ORDER BY Crew_Size;


-- Is the number of complaints associated with delayed or missed collections?
SELECT Collection_Status,
       AVG(Complaints_Received) AS Avg_Complaints,
       SUM(Complaints_Received) AS Total_Complaints
FROM municipal_waste_collection
GROUP BY Collection_Status
ORDER BY Avg_Complaints DESC;


-- Is the number of complaints associated with operating costs?
SELECT Complaints_Received,
       Operating_Cost_INR
FROM municipal_waste_collection;


-- Does crew size have a relationship with operating costs?
SELECT Crew_Size,
       AVG(Operating_Cost_INR) AS Avg_Operating_Cost
FROM municipal_waste_collection
GROUP BY Crew_Size
ORDER BY Crew_Size;


-- Is fuel consumption associated with operating costs?
SELECT Fuel_Consumed_L,
       Operating_Cost_INR
FROM municipal_waste_collection;


-- Are distance travelled and trip duration strongly correlated?
SELECT Distance_KM,
       Trip_Duration_Min
FROM municipal_waste_collection;


-- How do distance travelled and trip duration relate to operating costs?
SELECT Distance_KM,
       Trip_Duration_Min,
       Operating_Cost_INR
FROM municipal_waste_collection;
-- -------------------------------------------------------------------------------------
-- Which zones have the highest average collection efficiency?
SELECT Zone,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Zone
ORDER BY Avg_Efficiency DESC;


-- Which contractors have the highest collection efficiency?
SELECT Contractor,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Avg_Efficiency DESC;


-- Which vehicle types achieve the highest collection efficiency?
SELECT Vehicle_Type,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Efficiency DESC;


-- Which waste types have the lowest collection efficiency?
SELECT Waste_Type,
       AVG(Collection_Efficiency) AS Avg_Efficiency
FROM municipal_waste_collection
GROUP BY Waste_Type
ORDER BY Avg_Efficiency ASC;
-- -------------------------------------------------------------------------------------
-- Which zones have the highest total collection shortfall?
SELECT Zone,
       SUM(Collection_Shortfall) AS Total_Shortfall
FROM municipal_waste_collection
GROUP BY Zone
ORDER BY Total_Shortfall DESC;


-- Which waste types have the highest collection shortfall?
SELECT Waste_Type,
       SUM(Collection_Shortfall) AS Total_Shortfall
FROM municipal_waste_collection
GROUP BY Waste_Type
ORDER BY Total_Shortfall DESC;


-- Which contractors have the highest average collection shortfall?
SELECT Contractor,
       AVG(Collection_Shortfall) AS Avg_Shortfall
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Avg_Shortfall DESC;
-- -------------------------------------------------------------------------------------
-- Which vehicle types have the highest average fuel efficiency?
SELECT Vehicle_Type,
       AVG(Fuel_Efficiency) AS Avg_Fuel_Efficiency
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Fuel_Efficiency DESC;


-- Which zones have the lowest average fuel efficiency?
SELECT Zone,
       AVG(Fuel_Efficiency) AS Avg_Fuel_Efficiency
FROM municipal_waste_collection
GROUP BY Zone
ORDER BY Avg_Fuel_Efficiency ASC;
-- -------------------------------------------------------------------------------------
-- Which contractors have the highest and lowest cost per tonne?
SELECT Contractor,
       AVG(Cost_Per_Tonne) AS Avg_Cost_Per_Tonne
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Avg_Cost_Per_Tonne DESC;


-- Which vehicle types have the highest cost per tonne?
SELECT Vehicle_Type,
       AVG(Cost_Per_Tonne) AS Avg_Cost_Per_Tonne
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Cost_Per_Tonne DESC;


-- Which zones have the highest cost per tonne?
SELECT Zone,
       AVG(Cost_Per_Tonne) AS Avg_Cost_Per_Tonne
FROM municipal_waste_collection
GROUP BY Zone
ORDER BY Avg_Cost_Per_Tonne DESC;
-- -------------------------------------------------------------------------------------
-- Which zones collect the highest quantity of waste per crew member?
SELECT Zone,
       AVG(Waste_Per_Crew_Member) AS Avg_Waste_Per_Crew_Member
FROM municipal_waste_collection
GROUP BY Zone
ORDER BY Avg_Waste_Per_Crew_Member DESC;


-- Which vehicle types collect the highest quantity of waste per crew member?
SELECT Vehicle_Type,
       AVG(Waste_Per_Crew_Member) AS Avg_Waste_Per_Crew_Member
FROM municipal_waste_collection
GROUP BY Vehicle_Type
ORDER BY Avg_Waste_Per_Crew_Member DESC;


-- Does waste collected per crew member vary across contractors?
SELECT Contractor,
       AVG(Waste_Per_Crew_Member) AS Avg_Waste_Per_Crew_Member
FROM municipal_waste_collection
GROUP BY Contractor
ORDER BY Avg_Waste_Per_Crew_Member DESC;
-- -------------------------------------------------------------------------------------