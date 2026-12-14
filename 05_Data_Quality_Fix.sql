USE movie_rental_dw;

ALTER TABLE dim_customer
ADD UNIQUE (customer_id);

ALTER TABLE dim_film
ADD UNIQUE (film_id);

ALTER TABLE dim_store
ADD UNIQUE (store_id);

ALTER TABLE dim_staff
ADD UNIQUE (staff_id);

ALTER TABLE dim_category
ADD UNIQUE (category_id);