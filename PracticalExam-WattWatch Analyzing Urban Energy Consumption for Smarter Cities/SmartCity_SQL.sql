CREATE DATABASE SmartCity;
USE SmartCity;

CREATE TABLE SmartCityEnergy (
    MeterID VARCHAR(10),
    Zone VARCHAR(20),
    ConsumerType VARCHAR(20),
    Date DATE,
    EnergyConsumed_kWh FLOAT,
    PeakUsage_kWh FLOAT,
    OutageMinutes INT,
    MeterStatus VARCHAR(10),
    TariffRate FLOAT
);

SELECT 
Zone,
SUM(EnergyConsumed_kWh) AS Total_Energy_kWh,
AVG(EnergyConsumed_kWh) AS Avg_Energy_kWh
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY Total_Energy_kWh DESC;


SELECT 
    ConsumerType,
    MeterID,
    SUM(EnergyConsumed_kWh) AS Total_Energy_kWh
FROM SmartCityEnergy
GROUP BY ConsumerType, MeterID
ORDER BY Total_Energy_kWh DESC
LIMIT 5;


SELECT 
Zone,
DATE_FORMAT(Date, '%Y-%m') AS Month,
SUM(EnergyConsumed_kWh) AS Monthly_Energy_kWh
FROM SmartCityEnergy
GROUP BY Zone, Month
ORDER BY Month, Zone;


SELECT 
Zone,
AVG(EnergyConsumed_kWh * TariffRate) AS Avg_Cost
FROM SmartCityEnergy
GROUP BY Zone
ORDER BY Avg_Cost DESC;



SELECT 
MeterID,
COUNT(*) AS Outage_Count,
SUM(OutageMinutes) AS Total_Outage_Minutes
FROM SmartCityEnergy
WHERE OutageMinutes > 0
GROUP BY MeterID
ORDER BY Total_Outage_Minutes DESC
LIMIT 10;


SELECT 
Zone,
AVG(EnergyConsumed_kWh) AS Avg_Energy,
AVG(OutageMinutes) AS Avg_Outage
FROM SmartCityEnergy
GROUP BY Zone
HAVING Avg_Energy > (
	SELECT AVG(EnergyConsumed_kWh) FROM SmartCityEnergy
)
AND Avg_Outage > (
    SELECT AVG(OutageMinutes) FROM SmartCityEnergy
);


SELECT 
    CASE 
        WHEN DAYOFWEEK(Date) IN (1,7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS DayType,
    AVG(PeakUsage_kWh) AS Avg_Peak_Usage
FROM SmartCityEnergy
GROUP BY DayType;