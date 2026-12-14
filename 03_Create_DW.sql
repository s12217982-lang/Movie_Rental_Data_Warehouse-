CREATE DATABASE IF NOT EXISTS movie_rental_dw;

USE movie_rental_dw;

SHOW TABLES;
CREATE TABLE IF NOT EXISTS dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    full_name VARCHAR(100),
    address VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100),
    active INT
);
SHOW TABLES;
CREATE TABLE IF NOT EXISTS dim_film (
    film_key INT AUTO_INCREMENT PRIMARY KEY,
    film_id INT NOT NULL,
    title VARCHAR(255),
    release_year INT,
    language VARCHAR(50),
    length_minutes INT,
    rating VARCHAR(10),
    rental_duration INT,
    rental_rate DECIMAL(5,2)
);
CREATE TABLE IF NOT EXISTS dim_store (
    store_key INT AUTO_INCREMENT PRIMARY KEY,
    store_id INT NOT NULL,
    manager_name VARCHAR(100),
    address VARCHAR(100),
    city VARCHAR(100),
    country VARCHAR(100)
);
CREATE TABLE IF NOT EXISTS dim_staff (
    staff_key INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT NOT NULL,
    full_name VARCHAR(100),
    store_id INT,
    active INT
);
CREATE TABLE IF NOT EXISTS dim_category (
    category_key INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    category_name VARCHAR(50)
);
CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT,
    year INT,
    day_name VARCHAR(20)
);
CREATE TABLE IF NOT EXISTS bridge_film_category (
    film_key INT NOT NULL,
    category_key INT NOT NULL,

    PRIMARY KEY (film_key, category_key),

    FOREIGN KEY (film_key)
        REFERENCES dim_film(film_key),

    FOREIGN KEY (category_key)
        REFERENCES dim_category(category_key)
);
SHOW TABLES;
CREATE TABLE IF NOT EXISTS fact_rental (
    rental_id INT PRIMARY KEY,
    customer_key INT NOT NULL,
    film_key INT NOT NULL,
    store_key INT NOT NULL,
    staff_key INT NOT NULL,
    rental_date_key INT NOT NULL,
    return_date_key INT,
    rental_count INT DEFAULT 1,
    expected_duration INT,
    actual_duration DECIMAL(10,4),
    late_days DECIMAL(10,4),
    late_return_flag INT,
    rental_status VARCHAR(20),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (film_key)
        REFERENCES dim_film(film_key),

    FOREIGN KEY (store_key)
        REFERENCES dim_store(store_key),

    FOREIGN KEY (staff_key)
        REFERENCES dim_staff(staff_key),

    FOREIGN KEY (rental_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (return_date_key)
        REFERENCES dim_date(date_key)
);
CREATE TABLE IF NOT EXISTS fact_payment (
    payment_id INT PRIMARY KEY,
    rental_id INT,
    customer_key INT NOT NULL,
    film_key INT,
    store_key INT,
    staff_key INT NOT NULL,
    payment_date_key INT NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_count INT DEFAULT 1,

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (film_key)
        REFERENCES dim_film(film_key),

    FOREIGN KEY (store_key)
        REFERENCES dim_store(store_key),

    FOREIGN KEY (staff_key)
        REFERENCES dim_staff(staff_key),

    FOREIGN KEY (payment_date_key)
        REFERENCES dim_date(date_key)
);
SHOW TABLES FROM movie_rental_dw;