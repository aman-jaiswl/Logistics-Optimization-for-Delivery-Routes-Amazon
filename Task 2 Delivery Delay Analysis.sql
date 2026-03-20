 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 2: Delivery Delay Analysis
-- Calculate delivery delay (in days) for each order 

-- Use Orders Table to Find the Delay_Days of the Delivery of the Products.
Select *, DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date)
As Delay_Days From orders
order by Delay_days;

-- Find Top 10 delayed routes based on average delay days. 
-- Use Orders Table to find the Top 10 Delays Routes.

Select Route_ID, Round(AVG(DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date)), 2)
 As AVG_Delay_days From orders Group By Route_ID Order by AVG_Delay_days Desc
 Limit 10;
 
 -- The Top 10 Delayed Routes has been Mentioned where R012 has the Highest AVG_Delay_days.
 
 -- Use window functions to rank all orders by delay within each warehouse. 
-- Use Orders Table to find the Rank.

Select Order_ID, Warehouse_ID, DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) As Delay_Days,
dense_rank() Over ( Partition By Warehouse_ID Order By DATEDIFF(Actual_Delivery_Date, Expected_Delivery_Date) Desc
) As Delay_Rank From orders;
-- Used Dense Rank to Rank all Orders by delay Within Each WareHouse.