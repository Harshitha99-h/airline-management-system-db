CREATE TABLE Passenger (
    passenger_id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    email VARCHAR2(100),
    phone VARCHAR2(15)
);

CREATE TABLE Flight (
    flight_id NUMBER PRIMARY KEY,
    source VARCHAR2(50),
    destination VARCHAR2(50),
    departure_time DATE
);

CREATE TABLE Ticket (
    ticket_id NUMBER PRIMARY KEY,
    passenger_id NUMBER,
    flight_id NUMBER,
    seat_no VARCHAR2(5),
    price NUMBER,
    FOREIGN KEY (passenger_id) REFERENCES Passenger(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES Flight(flight_id)
);
