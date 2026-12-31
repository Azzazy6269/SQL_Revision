## Find the total number of rows in the film table.
SELECT COUNT(*) 
FROM film;


## Find the number of payments in the payment table that have a non-null rental_id.
SELECT COUNT(*) 
FROM payment
WHERE rental_id IS NOT NULL;


## Find the total number of distinct district values in the address table.
SELECT COUNT(DISTINCT district) 
FROM address;


## Calculate the total revenue (sum of amount) collected across all rows in the payment table.
SELECT SUM(amount) AS total_revenue 
FROM payment;


## Find the average length of all films in the film table.
SELECT AVG(length) 
FROM film;


## Find the shortest and longest film length in the film table in a single query.
SELECT MAX(length), MIN(length) 
FROM film;


## Find the lowest and highest amount ever recorded in the payment table.
SELECT MAX(amount), MIN(amount) 
FROM payment;


## Count how many films belong to each rating in the film table.
SELECT COUNT(film_id), rating 
FROM film 
GROUP BY rating;


## Find the average rental_rate for each rating in the film table, sorted from highest average rate to lowest.
SELECT AVG(rental_rate) AS rental_rate_avg, rating 
FROM film 
GROUP BY rating 
ORDER BY rental_rate_avg DESC;


## Count how many customers belong to each store_id in the customer table, and count only active customers (active = 1).
SELECT COUNT(customer_id), store_id
FROM customer 
WHERE active=1 
GROUP BY store_id;


## Find the total amount collected by each staff_id in the payment table.
SELECT SUM(amount), staff_id 
FROM payment 
GROUP BY staff_id;


## Count how many rentals each customer_id has made in the rental table, and show only the top 5 customers with the most rentals.
SELECT COUNT(*) AS num_of_rentals, customer_id 
FROM rental 
GROUP BY customer_id 
ORDER BY num_of_rentals DESC 
LIMIT 5;


## Count how many films share each combination of rating and rental_duration in the film table.
SELECT COUNT(rating), rating, rental_duration 
FROM film 
GROUP BY rating, rental_duration;


## Find all rating values in the film table that have more than 200 films.
SELECT rating, COUNT(rating) AS count_rating 
FROM film 
GROUP BY rating
HAVING count_rating>200;


## Find all customer_id values in the payment table whose total amount paid is greater than 150.
SELECT customer_id, SUM(amount) AS total_amount 
FROM payment 
GROUP BY customer_id 
HAVING total_amount>150;


## Find all district values in the address table that appear at least 5 times, ordered from most frequent to least frequent.
SELECT district, COUNT(district) AS count_district 
FROM address 
GROUP BY district 
HAVING count_district>=5 
ORDER BY count_district DESC;


## For each rating, calculate the average replacement_cost considering only films longer than 100 minutes.
SELECT rating, AVG(replacement_cost) 
FROM film 
WHERE film.length>100 
GROUP BY rating;


## For each rating, calculate the average length (rounded to 2 decimal places) and keep only ratings where that average length is greater than 115 minutes.
SELECT rating, ROUND(AVG(length),2) AS avg_length 
FROM film 
GROUP BY rating 
HAVING avg_length>115;


## Find the number of copies (rows in inventory) available for each film_id, and return only those films that have exactly 8 copies in stock.
SELECT film_id, COUNT(inventory_id) AS num_of_copies 
FROM inventory 
GROUP BY film_id 
HAVING num_of_copies=8;


## Count how many actors share each last_name in the actor table, showing only last names that belong to more than one actor,
## sorted by the count descending and then alphabetically by last_name.
SELECT last_name, COUNT(actor_id) AS num_of_actors 
FROM actor 
GROUP BY last_name 
HAVING num_of_actors>1 
ORDER BY num_of_actors DESC, last_name ASC;