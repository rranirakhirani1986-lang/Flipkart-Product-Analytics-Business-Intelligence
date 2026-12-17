-- Find the total number of product listings and average customer rating

SELECT 
    COUNT(*) AS total_product_listings,
    AVG(rating) AS average_customer_rating
FROM flipkart_other_products_cleaned;

--	Find the minimum, maximum, and average retail price.

SELECT 
    MIN(retail_price) AS minimum_price,
    MAX(retail_price) AS maximum_price,
    AVG(retail_price) AS average_price
FROM flipkart_other_products_cleaned;

 -- Find the minimum, maximum, and average calculated discount percentage
 
 SELECT
    MIN(((retail_price - discount_price) / retail_price) * 100) AS min_discount_percentage,
    MAX(((retail_price - discount_price) / retail_price) * 100) AS max_discount_percentage,
    AVG(((retail_price - discount_price) / retail_price) * 100) AS avg_discount_percentage
FROM flipkart_other_products_cleaned;
 

-- Find products with a calculated discount percentage greater than 30%

SELECT *
FROM flipkart_other_products_cleaned
WHERE ((retail_price - discount_price) / retail_price) * 100 > 30;

-- Find products with a customer rating of 4.0 or higher


SELECT *
FROM flipkart_other_products_cleaned
WHERE rating >= 4.0;

-- Find the number of product listings in each category and subcategory

SELECT
    category,
    sub_category,
    COUNT(*) AS product_count
FROM flipkart_other_products_cleaned
GROUP BY category, sub_category
ORDER BY product_count DESC;

-- Find the average calculated discount percentage for each category

SELECT
    category,
    AVG(((retail_price - discount_price) / retail_price) * 100) AS avg_discount_percentage
FROM flipkart_other_products_cleaned
GROUP BY category
ORDER BY avg_discount_percentage DESC;

-- Find categories having more than 100 product listings

SELECT
    category,
    COUNT(*) AS product_count
FROM flipkart_other_products_cleaned
GROUP BY category
HAVING COUNT(*) > 100
ORDER BY product_count DESC;

-- Find brands having more than 10 product listings

SELECT
    brand,
    COUNT(*) AS product_count
FROM flipkart_other_products_cleaned
GROUP BY brand
HAVING COUNT(*) > 10
ORDER BY product_count DESC;

 -- Find the minimum, maximum, and average calculated discount percentage
 
 SELECT
    MIN(((retail_price - discount_price) / retail_price) * 100) AS min_discount_percentage,
    MAX(((retail_price - discount_price) / retail_price) * 100) AS max_discount_percentage,
    AVG(((retail_price - discount_price) / retail_price) * 100) AS avg_discount_percentage
FROM flipkart_other_products_cleaned;



--	Find sellers whose listed products have more than 10,000 customer reviews in total

SELECT
    seller_name,
    SUM(num_reviews) AS total_customer_reviews
FROM flipkart_other_products_cleaned
GROUP BY seller_name
HAVING SUM(num_reviews) > 10000
ORDER BY total_customer_reviews DESC;

--	 Compare sellers by average product rating and total customer review count.

SELECT
    seller_name,
    ROUND(AVG(rating), 2) AS avg_rating,
    SUM(num_reviews) AS total_reviews
FROM flipkart_other_products_cleaned
GROUP BY seller_name
ORDER BY avg_rating DESC, total_reviews DESC;

-- Find the top 10 products with the highest calculated discount percentage.

SELECT
    product_name,
    retail_price,
    discount_price,
    ROUND(
        ((retail_price - discount_price) * 100.0 / retail_price),
        2
    ) AS discount_percentage
FROM flipkart_other_products_cleaned
WHERE retail_price > 0
ORDER BY discount_percentage DESC
LIMIT 10;

--	Find products whose discount price is higher than the average discount price using a subquery.

SELECT
    product_name,
    discount_price
FROM flipkart_other_products_cleaned
WHERE discount_price >
(
    SELECT AVG(discount_price)
    FROM flipkart_other_products_cleaned
);

 

 

 
 
