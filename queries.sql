-- query 1 Retrieve booking information along with customer name and vehicle name
select
  booking_id,
  users.name as user_name,
  vehicles.name as vehicle_name,
  start_date,
  end_date,
  bookings.status
from
  bookings
  inner join users on bookings.user_id = users.user_id
  inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id
  
-- query 2 Find all vehicles that have never been booked
select
  *
from
  vehicles
where
  not exists (
    select
      1
    from
      bookings where bookings.vehicle_id = vehicles.vehicle_id
  );

-- query 3 Retrieve all available vehicles of a specific type (car)
select
  *
from
  vehicles
where
type
  = 'car'
  and status = 'available';

-- query 4 Find those vehicles that have more than 2 bookings
select
  vehicles.name as vehicle_name,
  count(*) as total_bookings
from
  bookings
  inner join vehicles on bookings.vehicle_id = vehicles.vehicle_id
group by
  bookings.vehicle_id,
  vehicles.name
having
  count(*) > 2;