Vehicle Rental System — SQL Queries Documentation

Overview
This project is based on a **Vehicle Rental System Database** that manages:
- Users
- Vehicles
- Bookings

The purpose of this document is to clearly explain the SQL queries written in
`queries.sql`, demonstrate their functionality, and show how they match real-world business logic.

---

 Queries & Explanations

---

 Query 1 — Retrieve Booking Information with Customer & Vehicle Name  
 Objective  
Get booking details along with:
✔️ Customer Name  
✔️ Vehicle Name  

Concept Used  
`INNER JOIN`

SQL Solution

SELECT
  booking_id,
  users.name AS user_name,
  vehicles.name AS vehicle_name,
  start_date,
  end_date,
  bookings.status
FROM bookings
INNER JOIN users 
    ON bookings.user_id = users.user_id
INNER JOIN vehicles 
    ON bookings.vehicle_id = vehicles.vehicle_id;



Query 2 — Find Vehicles That Have Never Been Booked
Purpose:

To list all vehicles that do not appear in the bookings table.
This uses a NOT EXISTS subquery.

SQL Query:
SELECT *
FROM vehicles
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings 
    WHERE bookings.vehicle_id = vehicles.vehicle_id
);


Query 3 — Get All Available Vehicles of a Specific Type (Car)
Purpose:

To retrieve all available vehicles filtered by vehicle type.

SQL Query:
SELECT *
FROM vehicles
WHERE type = 'car'
  AND availability_status = 'available';


Query 4 — Vehicles with More Than 2 Bookings
Purpose:

To find vehicles that have been booked more than twice.
This query uses GROUP BY and HAVING.

SQL Query:
SELECT
  vehicles.name AS vehicle_name,
  COUNT(*) AS total_bookings
FROM bookings
INNER JOIN vehicles 
  ON bookings.vehicle_id = vehicles.vehicle_id
GROUP BY
  bookings.vehicle_id,
  vehicles.name
HAVING COUNT(*) > 2;
