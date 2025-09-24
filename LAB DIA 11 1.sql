USE Sakila; 

SELECT * FROM ACTOR, FILM, CUSTOMER; 

SELECT title FROM film; 

SELECT COUNT(*) AS 'TOTAL STORES' FROM STORE;

SELECT COUNT(*) AS total_employees FROM staff;

SELECT first_name, last_name FROM staff;

SELECT * FROM actor WHERE first_name = 'SCARLETT';

SELECT * FROM actor WHERE last_name = 'JOHANSSON';

SELECT COUNT(*) AS total_inventory_copies FROM inventory;

SELECT COUNT(*) AS available_now
FROM inventory
WHERE inventory_id NOT IN (
  SELECT inventory_id
  FROM rental
  WHERE return_date IS NULL
);

SELECT COUNT(*) AS total_rentals FROM rental;

SELECT 
  MIN(rental_duration) AS min_period,
  MAX(rental_duration) AS max_period
FROM film;

SELECT 
  MIN(length) AS min_duration,
  MAX(length) AS max_duration
FROM film;

SELECT AVG(LENGHT) FROM FILM; 

SELECT 
  FLOOR(AVG(length) / 60) AS hours,
  MOD(ROUND(AVG(length)), 60) AS minutes
FROM film;

SELECT COUNT(*) AS films_longer_than_3h
FROM film
WHERE length > 180;

SELECT CONCAT(first_name, ' ', UPPER(last_name), ' - ', LOWER(email)) AS formatted
FROM customer;

SELECT MAX(CHAR_LENGTH(title)) AS longest_title_length
FROM film;

