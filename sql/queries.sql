-- View all passengers
SELECT * FROM Passenger;

-- View flights
SELECT * FROM Flight;

-- Ticket details
SELECT p.name, f.source, f.destination, t.seat_no
FROM Passenger p
JOIN Ticket t ON p.passenger_id = t.passenger_id
JOIN Flight f ON f.flight_id = t.flight_id;
