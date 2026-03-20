 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;
-- Rank agents (per route) by on-time delivery percentage  

SELECT d.Agent_ID,
o.Route_ID,
ROUND(SUM(o.Actual_Delivery_Date <= o.Expected_Delivery_Date) * 100.0 / COUNT(*),2) AS OnTime_Percentage,
Dense_RANK() OVER(
PARTITION BY o.Route_ID
ORDER BY SUM(o.Actual_Delivery_Date <= o.Expected_Delivery_Date) * 100.0 / COUNT(*) DESC
) AS Agent_Rank
FROM orders o
JOIN delivery_agents d
ON o.Route_ID = d.Route_ID
GROUP BY d.Agent_ID, o.Route_ID;

-- Find agents with on-time % < 80%. 

  SELECT d.Agent_ID,
ROUND(SUM(o.Actual_Delivery_Date <= o.Expected_Delivery_Date) * 100.0 / COUNT(*),2) AS OnTime_Percentage
FROM orders o
JOIN delivery_agents d
ON o.Route_ID = d.Route_ID
GROUP BY d.Agent_ID
HAVING OnTime_Percentage < 80;

-- Compare average speed of top 5 vs bottom 5 agents using subqueries. 

SELECT 
(SELECT Round(AVG(Avg_Speed_KM_HR),2)
 FROM ( SELECT Avg_Speed_KM_HR
       FROM delivery_agents ORDER BY Avg_Speed_KM_HR DESC
      LIMIT 5 ) AS Top_Agents) AS Top5_Avg_Speed,
(SELECT Round(AVG(Avg_Speed_KM_HR),2)
 FROM ( SELECT Avg_Speed_KM_HR
      FROM delivery_agents ORDER BY Avg_Speed_KM_HR ASC
      LIMIT 5 ) AS Bottom_Agents) AS Bottom5_Avg_Speed;

