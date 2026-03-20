 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 3: Route Optimization Insights 

-- For each route, calculate: 
-- ○ Average delivery time (in days). 
-- ○ Average traffic delay. 
-- ○ Distance-to-time efficiency ratio: Distance_KM / Average_Travel_Time_Min. 
-- Using Orders Table And Routes table and Join each other to display the Result.

Select o.Route_ID, Round(AVG(DATEDIFF(o.Actual_Delivery_Date,o.Order_Date)), 2) As Avg_Delivery_Time_Days,
Round(AVG(r.Traffic_Delay_Min), 2) As Avg_Traffic_Delay, Round(r.Distance_KM / AVG(r.Average_Travel_Time_Min),2)
As Efficiency_Ratio From orders o Join routes r On o.Route_ID = r.Route_ID
Group BY o.Route_ID, r.Distance_KM;

--  Identify 3 routes with the worst efficiency ratio. 

Select Route_ID, Round(Distance_KM / Average_Travel_Time_Min,2) 
As Worst_Efficiency_Ratio from routes Order by Worst_Efficiency_Ratio Asc Limit 3;

-- The Following Worst Efficiency Ratio are route_ID RO16, RO06 & RO08

-- Find routes with >20% delayed shipments. 

Select Route_ID, ROUND( SUM(Case When DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) > 0 
Then 1 Else 0 End) * 100.0 / COUNT(*), 2)
 As Delay_Percentage From orders Group By Route_ID having Delay_Percentage > 20;

-- Recommend potential routes for optimization

-- Routes with the highest average delivery delays should be prioritized for optimization. 
-- Specifically, Route_ID RO16, RO06, and RO08 show significant delays and require improvements in route planning and traffic management. 
-- Additionally, Route_ID RO12 and RO20 have the highest percentage of delayed shipments, indicating the need for operational 
-- improvements to enhance overall delivery efficiency and reduce delays.

