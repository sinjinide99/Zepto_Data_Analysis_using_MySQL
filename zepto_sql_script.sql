CREATE DATABASE zepto;
USE zepto;
 CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Category VARCHAR(100),
    name VARCHAR(255),
    mrp DECIMAL(10,2),
    discountPercent INT,
    availableQuantity INT,
    discountedSellingPrice DECIMAL(10,2),
    weightInGms INT,
    outOfStock BOOLEAN,
    quantity INT
); 



select * from products;


-- Total products
SELECT COUNT(*) FROM products;

-- Products grouped by Category
SELECT Category, COUNT(*) AS product_count
FROM products
GROUP BY Category;

-- Avg discount % per category
SELECT Category, ROUND(AVG(discountPercent),2) AS avg_discount
FROM products
GROUP BY Category;

-- Out of stock products
SELECT name, Category
FROM products
WHERE outOfStock = TRUE;

SELECT Category, COUNT(*) AS out_of_stock_count
FROM products
WHERE outOfStock = 'TRUE'
GROUP BY Category;

-- Top 5 highest discounted products
SELECT name, discountPercent, mrp, discountedSellingPrice
FROM products
ORDER BY discountPercent DESC
LIMIT 5;

-- Find products with discount status (High, Medium, Low)
SELECT 
    name,
    discountPercent,
    CASE 
        WHEN discountPercent >= 50 THEN 'High Discount'
        WHEN discountPercent BETWEEN 20 AND 49 THEN 'Medium Discount'
        ELSE 'Low Discount'
    END AS discount_status
FROM products;

-- Profitability check (MRP vs Selling Price)
SELECT 
    name,
    mrp,
    discountedSellingPrice,
    CASE 
        WHEN discountedSellingPrice < mrp THEN 'Sold at Discount'
        WHEN discountedSellingPrice = mrp THEN 'No Discount'
        ELSE 'Error in Pricing'
    END AS price_check
FROM products;

-- Check stock availability status
SELECT 
    name,
    availableQuantity,
    CASE 
        WHEN availableQuantity = 0 THEN 'Out of Stock'
        WHEN availableQuantity < 10 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS stock_status
FROM products;

-- Total revenue possible if all stock is sold (using discounted price)
SELECT 
    SUM(discountedSellingPrice * availableQuantity) AS potential_revenue
FROM products;

-- Find the Top 5 most expensive products in each category (by MRP)
SELECT 
    Category,
    name,
    mrp,
    RANK() OVER (PARTITION BY Category ORDER BY mrp DESC) AS rank_in_category
FROM products
WHERE mrp IS NOT NULL
ORDER BY Category, rank_in_category
LIMIT 20;




