USE us_ev_market;
#DROP TABLE vehicle_data;

#Change Data format
SELECT DISTINCT `Electric (EV)`
FROM us_ev_market.vehicle_data;

SELECT `Electric (EV)`, CAST(REPLACE(`Electric (EV)`, ',', '') AS UNSIGNED) as Electric_Vehicle
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET `Electric (EV)` = CAST(REPLACE(`Electric (EV)`, ',', '') AS UNSIGNED);

SELECT State, CAST(`Electric (EV)` AS UNSIGNED) as EV
FROM us_ev_market.vehicle_data
ORDER BY EV DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Electric (EV)` INT UNSIGNED;

SELECT *
FROM us_ev_market.vehicle_data
ORDER BY `Electric (EV)` DESC;
#--------------------------------------------------------------------------------------------------
SELECT *
FROM us_ev_market.vehicle_data;

SELECT `Plug-In Hybrid Electric (PHEV)`, CAST(REPLACE(`Plug-In Hybrid Electric (PHEV)`,',','') AS UNSIGNED) AS PHEV
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET `Plug-In Hybrid Electric (PHEV)` = CAST(REPLACE(`Plug-In Hybrid Electric (PHEV)`,',','') AS UNSIGNED);

SELECT State, CAST(`Plug-In Hybrid Electric (PHEV)` AS UNSIGNED) AS PHEV
FROM us_ev_market.vehicle_data
ORDER BY PHEV DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Plug-In Hybrid Electric (PHEV)` INT UNSIGNED;

SELECT *
FROM us_ev_market.vehicle_data
ORDER BY `Plug-In Hybrid Electric (PHEV)` DESC;
#-------------------------------------------------------------------------------------------------------------
SELECT `Hybrid Electric (HEV)`, CAST(REPLACE(`Hybrid Electric (HEV)`, ',','') AS UNSIGNED) AS HEV
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET `Hybrid Electric (HEV)` = CAST(REPLACE(`Hybrid Electric (HEV)`, ',','') AS UNSIGNED);

SELECT State, CAST(`Hybrid Electric (HEV)` AS UNSIGNED) AS HEV
FROM us_ev_market.vehicle_data
ORDER BY HEV DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Hybrid Electric (HEV)` INT UNSIGNED;

SELECT `Hybrid Electric (HEV)`
FROM us_ev_market.vehicle_data
ORDER BY `Hybrid Electric (HEV)` DESC;
#-------------------------------------------------------------------------------------------------------------
SELECT Biodiesel, CAST(REPLACE(Biodiesel,',','') AS UNSIGNED) AS Biodiesel
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET Biodiesel = CAST(REPLACE(Biodiesel,',','') AS UNSIGNED);

SELECT State, CAST(Biodiesel AS UNSIGNED) AS Bio
FROM us_ev_market.vehicle_data
ORDER BY Bio DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN Biodiesel INT UNSIGNED;

SELECT State, Biodiesel
FROM us_ev_market.vehicle_data
ORDER BY Biodiesel DESC;
#------------------------------------------------------------------------------------------------------------
SELECT `Ethanol/Flex (E85)`, CAST(REPLACE(`Ethanol/Flex (E85)`,',','') AS UNSIGNED) AS Ethanol_E85
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET `Ethanol/Flex (E85)`= CAST(REPLACE(`Ethanol/Flex (E85)`,',','') AS UNSIGNED);

SELECT State, CAST(`Ethanol/Flex (E85)` AS UNSIGNED) AS Ethanol_E85
FROM us_ev_market.vehicle_data;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Ethanol/Flex (E85)` INT UNSIGNED;

SELECT State, `Ethanol/Flex (E85)`
FROM us_ev_market.vehicle_data
ORDER BY `Ethanol/Flex (E85)` DESC;
#-----------------------------------------------------------------------------------------------------------
SELECT `Compressed Natural Gas (CNG)`, CAST(REPLACE(`Compressed Natural Gas (CNG)`,',','') AS UNSIGNED) AS CNG
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET `Compressed Natural Gas (CNG)`= CAST(REPLACE(`Compressed Natural Gas (CNG)`,',','') AS UNSIGNED);

SELECT State, CAST(`Compressed Natural Gas (CNG)` AS UNSIGNED) AS CNG
FROM us_ev_market.vehicle_data
ORDER BY CNG DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Compressed Natural Gas (CNG)` INT UNSIGNED;

SELECT State, `Compressed Natural Gas (CNG)`
FROM us_ev_market.vehicle_data
ORDER BY `Compressed Natural Gas (CNG)` DESC;
#-------------------------------------------------------------------------------------------------------------
SELECT Propane, CAST(REPLACE(Propane,',','') AS UNSIGNED) AS Prop
FROM us_ev_market.vehicle_data
ORDER BY Prop DESC;

UPDATE us_ev_market.vehicle_data
SET Propane = CAST(REPLACE(Propane,',','') AS UNSIGNED);

SELECT State, CAST(Propane AS UNSIGNED) AS Prop
FROM us_ev_market.vehicle_data
ORDER BY Prop DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN Propane INT UNSIGNED;

SELECT State, Propane
FROM us_ev_market.vehicle_data
ORDER BY Propane DESC;
#---------------------------------------------------------------------------------------------------------------
SELECT Hydrogen, CAST(REPLACE(Hydrogen, ',', '') AS UNSIGNED) AS Hydro
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET Hydrogen = CAST(REPLACE(Hydrogen, ',', '') AS UNSIGNED);

SELECT State, CAST(Hydrogen AS UNSIGNED) AS Hyd
FROM us_ev_market.vehicle_data
ORDER BY Hyd DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN Hydrogen INT UNSIGNED;

SELECT State, Hydrogen
FROM us_ev_market.vehicle_data
ORDER BY Hydrogen DESC;
#-----------------------------------------------------------------------------------------------------------------
SELECT Methanol, CAST(REPLACE(Methanol,',','') AS UNSIGNED) AS Meth
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET Methanol = CAST(REPLACE(Methanol,',','') AS UNSIGNED);

SELECT state, Methanol
FROM us_ev_market.vehicle_data
ORDER BY Methanol DESC;
#-------------------------------------------------------------------------------------------------------------------
SELECT Gasoline, CAST(REPLACE(Gasoline,',','') AS UNSIGNED) AS Gas
FROM us_ev_market.vehicle_data
ORDER BY Gas DESC;

UPDATE us_ev_market.vehicle_data
SET Gasoline = CAST(REPLACE(Gasoline,',','') AS UNSIGNED);

SELECT State, CAST(Gasoline AS UNSIGNED) AS Gas
FROM us_ev_market.vehicle_data
ORDER BY Gas DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN Gasoline INT UNSIGNED;

SELECT State, Gasoline
FROM us_ev_market.vehicle_data
ORDER BY Gasoline DESC;
#--------------------------------------------------------------------------------------------------------------------
SELECT Diesel, CAST(REPLACE(Diesel,',','') AS UNSIGNED) AS Die
FROM us_ev_market.vehicle_data;

UPDATE us_ev_market.vehicle_data
SET Diesel = CAST(REPLACE(Diesel,',','') AS UNSIGNED);

SELECT State, CAST(Diesel AS UNSIGNED) AS Die
FROM us_ev_market.vehicle_data
ORDER BY Die DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN Diesel INT UNSIGNED;

SELECT State, Diesel
FROM us_ev_market.vehicle_data
ORDER BY Diesel DESC;
#-------------------------------------------------------------------------------------------------------------------
SELECT `Unknown Fuel`, CAST(REPLACE(`Unknown Fuel`,',','') AS UNSIGNED) AS Unknown
FROM us_ev_market.vehicle_data
ORDER BY `Unknown Fuel` DESC;

UPDATE us_ev_market.vehicle_data
SET `Unknown Fuel`= CAST(REPLACE(`Unknown Fuel`,',','') AS UNSIGNED);

SELECT State, CAST(`Unknown Fuel` AS UNSIGNED) AS Uk_Fuel
FROM us_ev_market.vehicle_data
ORDER BY Uk_Fuel DESC;

ALTER TABLE us_ev_market.vehicle_data
MODIFY COLUMN `Unknown Fuel` INT UNSIGNED;

SELECT State, `Unknown Fuel`
FROM us_ev_market.vehicle_data
ORDER BY `Unknown Fuel` DESC;