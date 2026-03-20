 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 6: Shipment Tracking Analytics

-- For each order, list the last checkpoint and time. 

Select Order_ID, Checkpoint, MAX(Checkpoint_Time) As Last_Checkpoint_Time
FROM shipment_tracking Group by Order_ID, Checkpoint;

-- Find the most common delay reasons (excluding None). 

Select Delay_Reason, Count(*) As Delay_Count
From Shipment_tracking Where Delay_Reason <>'None'
Group By Delay_Reason Order By Delay_Count Desc;

-- Identify orders with >2 delayed checkpoints
 
Select Order_ID, COUNT(*) As Delayed_Checkpoints
From shipment_tracking Where Delay_Reason <> 'None'
Group By Order_ID Having COUNT(*) > 2;

-- There are No Orders with 2 Delay Checkpoints.