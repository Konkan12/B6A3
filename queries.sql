CREATE DATABASE VehicleRental


CREATE TABLE users(
  u_id SERIAL PRIMARY KEY,
  u_name VARCHAR (50),
  email VARCHAR(200) UNIQUE NOT NULL,
  phone_number VARCHAR(15),
  role VARCHAR (15)
);

CREATE TABLE vehicles(
  v_id SERIAL PRIMARY KEY,
  v_name VARCHAR(50),
  v_type VARCHAR(15),
  v_model VARCHAR (20),
  reg_number VARCHAR(20),
  rental_price DECIMAL(10, 2),
  v_status VARCHAR(15)
);

CREATE TABLE bookings(
  b_id SERIAL PRIMARY KEY,
  u_id INT REFERENCES users(u_id),
  v_id INT REFERENCES vehicles(v_id),
  rental_start DATE,
  rental_end DATE,
  b_status VARCHAR(15),
  total_cost DECIMAL(10, 2)
);
--Query 1: JOIN
SELECT 
  b.b_id AS booking_id,   
  u.u_name AS customer_name,
  v.v_name AS vehicle_name,
  b.rental_start,
  b.rental_end,
  b.b_status AS status
FROM bookings b
JOIN users u ON b.u_id = u.u_id
JOIN vehicles v ON b.v_id = v.v_id;

--Query 2: EXISTS

SELECT * 
  FROM vehicles v
  WHERE NOT EXISTS(
  SELECT 1
  FROM bookings b 
  WHERE b.v_id = v.v_id
  )
  --Query 3: WHERE
  SELECT * 
  FROM vehicles
  WHERE v_type ='car'
  AND v_status ='available'

  --Query 4: GROUP BY and HAVING
  SELECT 
   v.v_name ,
   COUNT(b.b_id) 
   FROM vehicles v
   JOIN bookings  b on b.v_id = v.v_id
   GROUP BY v.v_name
   HAVING COUNT(b.b_id) > 2

INSERT INTO users (u_id, u_name, email, phone_number, role) VALUES
(1, 'Alice', 'alice@example.com', '1234567890', 'Customer'),
(2, 'Bob', 'bob@example.com', '0987654321', 'Admin'),
(3, 'Charlie', 'charlie@example.com', '1122334455', 'Customer');


INSERT INTO vehicles 
(v_id, v_name, v_type, v_model, reg_number,rental_price, v_status) 
VALUES
(1, 'Toyota Corolla', 'car', 2022, 'ABC-123', 50, 'available'),
(2, 'Honda Civic', 'car', 2021, 'DEF-456', 60, 'rented'),
(3, 'Yamaha R15', 'bike', 2023, 'GHI-789', 30, 'available'),
(4, 'Ford F-150', 'truck', 2020, 'JKL-012', 100, 'maintenance');

INSERT INTO bookings
(b_id, u_id, v_id, rental_start, rental_end, b_status, total_cost)
VALUES
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);
