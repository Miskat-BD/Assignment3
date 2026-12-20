-- QUERY 1: Booking History

SELECT b.id AS "booking_id",u.name AS "attendee_name", b.event_id, 
e.title AS "event_title", b.tickets_booked, 
b.total_price, b.status FROM bookings AS b
INNER JOIN users AS u ON b.attendee_id=u.id
INNER JOIN events AS e ON e.id=b.event_id
ORDER BY b.id ASC


-- QUERY 2: Events with no Booking History
  
SELECT e.id AS "event_id", title, category FROM events AS e
WHERE NOT EXISTS (
  SELECT * FROM bookings AS b
  WHERE e.id=b.event_id
)
  ORDER BY e.id ASC


-- QUERY 3: Available tech events
  
SELECT id AS "event_id", title, available_seats, price from events 
WHERE category='tech' AND available_seats > 0 AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, id ASC


-- QUERY 4: Ticket sales and revenue
  
SELECT e.id AS "event_id", title, COUNT(*) AS "confirmed_bookings",
SUM(b.tickets_booked) AS "tickets_sold",
SUM(b.total_price) AS "revenue" FROM events AS e
INNER JOIN bookings AS b ON b.event_id=e.id
WHERE status = 'confirmed'
GROUP BY e.id
HAVING COUNT(*) > 2 
ORDER BY SUM(b.total_price) DESC, e.id ASC
