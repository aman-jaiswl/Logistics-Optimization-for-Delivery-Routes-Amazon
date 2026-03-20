Create database Logistics_optimization;
 use logistics_optimization;
 
select * from delivery_agents;
 
select * from orders;

select * from routes;

select * from shipment_tracking;

select * from warehouses;

-- Task 1: Data Cleaning & Preparation (10 Marks) 
-- Identify and delete duplicate Order_ID records. 

-- Identify Duplicates in Order_ID records
-- Orde_ID in Orders Table
Select Order_ID , count(*) 
 from orders group by order_ID
 having count(*) > 1;

-- NO duplicate Order_ID has been found in Order Tables.
 
 -- Order_ID in Shipment_tracking Table
 Select Order_ID, count(*)
 from shipment_tracking group by order_ID
 having count(*)> 1;
 
 -- Delete Duplicate Order_ID from Shipment_tracking
 -- Using Join to Delete the Order_ID
 
DELETE t1
FROM Shipment_tracking t1
JOIN Shipment_tracking t2
ON t1.Order_ID = t2.Order_ID
AND t1.Shipment_ID > t2.Shipment_ID;

Select * from shipment_tracking;

-- Replace null Traffic_Delay_Min with the average delay for that route.
-- Find Null Traffic_Delay_Min
Select * from routes where Traffic_Delay_Min IS NULL;

-- No Null Traffic_Delay_Min in Routes Table

Select *from routes;

-- Convert all date columns into YYYY-MM-DD format using SQL functions. 
-- order Tables
Select * from orders;

 Select DATE_FORMAT(Order_date,'%Y-%m-%d') AS Order_Date,
 DATE_FORMAT(Expected_delivery_date,'%Y-%m-%d') AS Expected_delivery_date,
  DATE_FORMAT(Actual_Delivery_Date,'%Y-%m-%d') AS Actual_Delivery_Date
 from  orders;
Select * from orders;

-- Shipment_tracking tables
Select * from shipment_tracking;

Select DATE_FORMAT(Checkpoint_time,'%Y-%m-%d') AS Checkpoint_time
 from  shipment_tracking;
 
 Select * from shipment_tracking;

-- Ensure that no Actual_Delivery_Date is before Order_Date (flag such records). 

Select *, Case When Actual_Delivery_Date < Order_Date Then 'Invalid Record'
    Else 'Valid' End As Delivery_Status from orders;
-- There is no such reocrds of the actual_deliver_date is before Order_date.
