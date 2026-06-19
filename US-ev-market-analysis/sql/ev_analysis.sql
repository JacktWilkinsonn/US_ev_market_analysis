
DESCRIBE us_ev_market.vehicle_data;

SELECT *
FROM us_ev_market.vehicle_data;

##Calculate the percentage of EVs, PHEVs, HEVs, and Gasoline vehicles for each state.
SELECT State, 
    `Electric (EV)`/ (SELECT SUM(`Electric (EV)`) FROM us_ev_market.vehicle_data) as EV_Market_Share,
    `Plug-In Hybrid Electric (PHEV)`/ (SELECT SUM(`Plug-In Hybrid Electric (PHEV)`) FROM us_ev_market.vehicle_data) as PHEV_Market_Share,
    `Hybrid Electric (HEV)`/ (SELECT SUM(`Hybrid Electric (HEV)`) FROM us_ev_market.vehicle_data) as HEV_Market_Share,
    `Gasoline`/ (SELECT SUM(`Gasoline`) FROM us_ev_market.vehicle_data) as Gasoline_Market_Share
FROM us_ev_market.vehicle_data;
#ORDER BY EV_Market_Share DESC, PHEV_Market_Share DESC, PHEV_Market_Share DESC;

##Identify the top 5 states with the highest EV adoption rate (EVs as a % of all registered vehicles).
SELECT State, 
    `Electric (EV)`,
    `Electric (EV)`/ (SELECT SUM(`Electric (EV)`) FROM us_ev_market.vehicle_data) as EV_Market_Share
FROM us_ev_market.vehicle_data
ORDER BY EV_Market_Share DESC
LIMIT 5;

##Compare EV adoption in California vs. other large states (e.g., Texas, Florida, New York).
SELECT State, 
    `Electric (EV)`,
    CONCAT(ROUND(`Electric (EV)`/ (SELECT SUM(`Electric (EV)`) FROM us_ev_market.vehicle_data)*100, 2),"%") as EV_Market_Share
FROM us_ev_market.vehicle_data
WHERE State IN ('California','Texas','Florida','New York', 'Pennsylvania')
ORDER BY `Electric (EV)` DESC;

##Highlight which alternative fuels (biodiesel, ethanol, hydrogen) have meaningful presence vs. niche usage.
SELECT *
FROM us_ev_market.vehicle_data;

SELECT "Biodiesel" AS Fuel,
    COUNT(State) as State,
    SUM(Biodiesel) as Total_Consumption
FROM us_ev_market.vehicle_data
WHERE Biodiesel <> 0

UNION ALL

SELECT "Ethanol/Flex (E85)" AS Fuel,
    COUNT(State) as State,
    SUM(`Ethanol/Flex (E85)`) as Total_Consumption
FROM us_ev_market.vehicle_data
WHERE `Ethanol/Flex (E85)` <> 0

UNION ALL

SELECT "Hydrogen" AS Fuel,
    COUNT(State) as State,
    SUM(Hydrogen) as Total_Consumption
FROM us_ev_market.vehicle_data
WHERE Hydrogen <> 0;