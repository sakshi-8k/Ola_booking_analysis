select *from booking;

1. Retrieve all successful bookings:
CREATE VIEW Successful_Booking AS
SELECT * FROM booking
WHERE booking_status = 'Success';

select * from Successful_Booking;

2. Find the average ride distance for each vehicle type:
Create view ride_distance_by_vechicle as
Select vehicle_type, round(avg(ride_distance),2) as average_distance
from booking
group by vehicle_type;
select* from ride_distance_by_vechicle;

3. Get the total number of cancelled rides by customers:
create view cancelled_rides_by_customers as
select count(*) from booking
where booking_status = 'Canceled by Customer';

4. List the top 5 customers who booked the highest number of rides:
create view total_rides_by_customers as
select customer_id, count(booking_id) as total_rides 
from booking
group by customer_id
order by total_rides DESC
limit 5;

5. Get the number of rides cancelled by drivers due to personal and car-related issues:
Create view car_related_issues as
select count(*) from booking 
where canceled_rides_by_driver = 'personal & car-related issues';

6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
create view max_min_rating as
SELECT MAX(Driver_Ratings) as max_rating, MIN(Driver_Ratings) as min_rating FROM
booking WHERE Vehicle_Type = 'Prime Sedan';

7. Retrieve all rides where payment was made using UPI:
create view upi as
SELECT * FROM booking WHERE Payment_Method = 'UPI';

8. Find the average customer rating per vehicle type:
create view rating_by_vechicle_type as
SELECT Vehicle_Type, AVG(Customer_Rating) as avg_customer_rating FROM booking
GROUP BY Vehicle_Type;

9. Calculate the total booking value of rides completed successfully:
create view total_booking_sucess as
SELECT SUM(Booking_Value) as total_successful_value FROM booking WHERE
Booking_Status = 'Success';

10. List all incomplete rides along with the reason:
create view incomplete_rides_by_customers as
SELECT Booking_ID, Incomplete_Rides_Reason FROM booking 
WHERE Incomplete_Rides = 'yes'
group by booking_id;