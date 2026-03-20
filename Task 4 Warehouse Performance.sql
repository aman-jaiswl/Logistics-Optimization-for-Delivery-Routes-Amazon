 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 4: Warehouse Performance

-- Find the top 3 warehouses with the highest average processing time. 

Select Warehouse_ID from warehouses where Processing_Time_Min order by Processing_Time_Min Desc limit 3;

-- The Top 3 Warehouses with the highest Avg. processing time is WO10, WO09 & WO07.

-- ● Calculate total vs. delayed shipments for each warehouse. 

Select w.Warehouse_ID, COUNT(o.Order_ID) As Total_Shipments,
SUM(Case
When DATEDIFF(o.Actual_Delivery_Date, o.Expected_Delivery_Date) > 0
Then 1 Else 0
    End) As Delayed_Shipments From warehouses w Join orders o
On w.Warehouse_ID = o.Warehouse_ID Group By w.Warehouse_ID
Order By Delayed_shipments;

-- Use CTEs to find bottleneck warehouses where processing time > global average.

With Avg_Process_Time As (
Select AVG(Processing_Time_Min) As Global_Avg
From warehouses
)
Select Warehouse_ID, Processing_Time_Min From warehouses,
Avg_Process_Time Where Processing_Time_Min > Global_Avg;

-- Rank warehouses based on on-time delivery percentage. 

Select warehouse_ID, Round( Sum( Actual_Delivery_Date <= Expected_Delivery_date)*100.0/ Count(*), 2)
As ON_Time_Percentage, Rank() Over( Order By Sum( Actual_Delivery_Date <= Expected_Delivery_date)*100.0/ Count(*)
Desc) As Warehouse_Rank From orders Group By warehouse_id;
