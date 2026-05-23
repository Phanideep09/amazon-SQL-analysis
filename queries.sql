-- 1. Show first 10 rows
SELECT * 
FROM amazon_project.`amazon - copy`
LIMIT 10;

-- 2. Total number of rows
SELECT COUNT(*) AS total_rows
FROM amazon_project.`amazon - copy`;

-- 3. Unique categories
SELECT DISTINCT category
FROM amazon_project.`amazon - copy`;

-- 4. Product count by category
SELECT category, COUNT(*) AS total_products
FROM amazon_project.`amazon - copy`
GROUP BY category;

-- 5. Product count by category (highest to lowest)
SELECT category, COUNT(*) AS total_products
FROM amazon_project.`amazon - copy`
GROUP BY category
ORDER BY total_products DESC;

-- 6. Products with rating above 4
SELECT *
FROM amazon_project.`amazon - copy`
WHERE rating > 4;

-- 7. Electronics with rating above 4
SELECT *
FROM amazon_project.`amazon - copy`
WHERE rating > 4
AND category = 'Electronics';

-- 8. Products containing Cable in name
SELECT *
FROM amazon_project.`amazon - copy`
WHERE product_name LIKE '%Cable%';

-- 9. Categories with more than 2 products
SELECT category, COUNT(*) AS total_products
FROM amazon_project.`amazon - copy`
GROUP BY category
HAVING COUNT(*) > 2;

-- 10. Average rating
SELECT AVG(rating) AS average_rating
FROM amazon_project.`amazon - copy`;

-- 11. Highest rating
SELECT MAX(rating) AS highest_rating
FROM amazon_project.`amazon - copy`;

-- 12. Lowest rating
SELECT MIN(rating) AS lowest_rating
FROM amazon_project.`amazon - copy`;

-- 13. Top 5 highest rated products
SELECT product_name, rating
FROM amazon_project.`amazon - copy`
ORDER BY rating DESC
LIMIT 5;

-- 14. Rating classification using CASE
SELECT product_name,
       rating,
       CASE
           WHEN rating >= 4.5 THEN 'Excellent'
           WHEN rating >= 4.0 THEN 'Good'
           ELSE 'Average'
       END AS rating_category
FROM amazon_project.`amazon - copy`;

-- 15. Total reviews
SELECT SUM(rating_count) AS total_reviews
FROM amazon_project.`amazon - copy`;

-- 16. Product with highest rating (Subquery)
SELECT product_name, rating
FROM amazon_project.`amazon - copy`
WHERE rating = (
    SELECT MAX(rating)
    FROM amazon_project.`amazon - copy`
);

-- 17. Average rating by category
SELECT category, AVG(rating) AS avg_rating
FROM amazon_project.`amazon - copy`
GROUP BY category
ORDER BY avg_rating DESC;