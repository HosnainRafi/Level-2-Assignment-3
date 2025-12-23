select
  b.booking_id, u.name as customer_name , v.name as vehicle_name, b.start_date, b.end_date, b.status
from
  bookings as b
  join vehicles as v on b.vehicle_id = v.vehicle_id
  join users as u on b.user_id = u.user_id



select *
from vehicles 
where not exists (
  select * from bookings 
  where vehicles.vehicle_id = bookings.vehicle_id
);



select * from vehicles where type='car' and status='available'


select
  v.name,
  count(*) as total_bookings
from
  bookings as b
  join vehicles as v
  on b.vehicle_id= v.vehicle_id
group by
  v.vehicle_id
having
  count(*) > 2;