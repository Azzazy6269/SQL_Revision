## Retrieve all columns and rows from the actor table
SELECT * FROM actor;


## Retrieve only the title, rating, and rental_rate from the film table.
SELECT title, rating, rental_rate FROM film;


## List all unique rating values in the film table (no duplicates).
SELECT DISTINCT rating FROM film;


## Find all films that have a rating of 'PG-13' and a rental_rate greater than 2.99
SELECT * FROM film WHERE rating='PG-13' AND rental_rate>2.99;


## Find all films whose rating is 'G', 'PG', or 'PG-13'
SELECT * FROM film WHERE rating IN('G', 'PG', 'PG-13');


## Find all films with a length from 90 to 120 minutes, inclusive
SELECT * FROM film WHERE length between 90 AND 120;


## Find all actors whose first_name starts with the letter 'J'
SELECT * FROM actor WHERE first_name LIKE 'J%';


## Find all payments in the payment table that do not have an associated rental_id
SELECT * FROM payment WHERE rental_id IS NULL;


## Retrieve all films sorted by rental_rate from highest to lowest, and sort ties alphabetically by title.
SELECT * FROM film ORDER BY rental_rate DESC, title;


## Retrieve the title and length of the 5 longest films.
SELECT title, length FROM film ORDER BY length DESC LIMIT 5;


## Retrieve the first_name and last_name of all customers from the customer table who are inactive (active is 0) and belong to store_id 1
SELECT first_name, last_name FROM customer WHERE active=0 and store_id=1;


## Find all films whose title contains the word 'DRAGON' anywhere in it.
SELECT * FROM film WHERE title LIKE '%DRAGON%';


## Find all actors whose last_name is exactly 4 characters long.
SELECT * FROM actor WHERE length(last_name)=4; 


## Find all rentals in the rental table that have already been returned (i.e., return_date is recorded).
SELECT * FROM rental WHERE return_date IS NOT NULL;


## Find all films whose rating is neither 'R' nor 'NC-17'.
SELECT * FROM film WHERE rating NOT IN('R','NC-17');


## Retrieve all unique district values from the address table, sorted alphabetically.
SELECT DISTINCT district FROM address ORDER BY district ASC; 


## Find all payments with an amount greater than 9.99 or made by staff_id 2 with an amount less than 1.00.
SELECT * FROM payment WHERE amount>9.99 OR (staff_id=2 AND  amount<1.00);


## Retrieve the title, rental_rate, and replacement_cost of all films, displaying replacement_cost under the column header cost_to_replace.
SELECT title, rental_rate, replacement_cost AS cost_to_replace FROM  film;


## Skip the first 10 films when ordered alphabetically by title, and return the next 10.
SELECT * FROM film ORDER BY title LIMIT 10 OFFSET 10;


## Find all films that have a rental_duration of 3 or 4 days and a replacement_cost less than or equal to 15.00, ordered by replacement_cost ascending.
SELECT * FROM film WHERE rental_duration IN (3,4) AND replacement_cost <= 15.00 ORDER BY replacement_cost ASC;


