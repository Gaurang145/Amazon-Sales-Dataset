SELECT * FROM amazon_products

--1. Which products have the highest ratings?

SELECT product_name, rating, rating_count
FROM amazon_products
WHERE rating > 4
ORDER BY rating_count DESC
LIMIT 10


--2. Which categories generate the most products?

SELECT main_category, COUNT(*) AS total_products
FROM amazon_products
GROUP BY main_category
ORDER BY total_products DESC


--3. Which products offer the highest discounts?

SELECT product_name, discount_percentage, actual_price, discounted_price
FROM amazon_products
ORDER BY discount_percentage DESC
LIMIT 10


--4. Average rating by category

SELECT main_category,
       ROUND(AVG(rating), 2) AS avg_rating
FROM amazon_products
GROUP BY main_category
ORDER BY avg_rating DESC


--5. Products with high discount but low rating (Risk Items)

SELECT product_name, discount_percentage, rating
FROM amazon_products
WHERE discount_percentage > 50
  AND rating < 3.5
ORDER BY discount_percentage DESC


--6. Top reviewed products

SELECT product_name, rating_count
FROM amazon_products
ORDER BY rating_count DESC
LIMIT 10


--7. Category-wise discount strategy

SELECT main_category,
       ROUND(AVG(discount_percentage), 2) AS avg_discount
FROM amazon_products
GROUP BY main_category
ORDER BY avg_discount DESC


--8. Products with excellent rating but low visibility

SELECT product_name, rating, rating_count
FROM amazon_products
WHERE rating > 4 AND rating_count < 100
ORDER BY rating DESC