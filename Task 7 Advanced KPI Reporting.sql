 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 7:Advanced KPI Reporting
-- Calculate KPIs using SQL queries: 

-- Average Delivery Delay per Region (Start_Location). 

Select r.Start_Location, ROUND(AVG(DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date)),2)
As Avg_Delivery_Delay From orders o Join routes r
On o.Route_ID = r.Route_ID Group By r.Start_Location;

-- On-Time Delivery % = (Total On-Time Deliveries / Total Deliveries) * 100. 

Select ROUND(SUM(Actual_Delivery_Date <= Expected_Delivery_Date) * 100.0 / COUNT(*),2) 
As OnTime_Delivery_Percentage From orders;

-- On Time Delivery % is %56.00

-- Average Traffic Delay per Route. 

Select Route_ID, ROUND(AVG(Traffic_delay_min),2)
As Avg_Traffic_Delay From Routes
Group By Route_ID Order By Avg_Traffic_Delay Desc;

