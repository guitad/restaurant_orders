-- Objective 1: Explore the items table
-- View the menu_items table
SELECT * FROM menu_items;

-- How many items are there on the menu?
SELECT COUNT(*) FROM menu_items;

-- What are the least and most expensive menu items?
SELECT item_name, price FROM menu_items
	ORDER BY price DESC;

-- How many italian dishes are on the menu?
SELECT COUNT(*) FROM menu_items
	WHERE category = "Italian";

-- What are the most and least expensive Italian dishes?
SELECT item_name, price FROM menu_items
	WHERE category = "Italian"
    ORDER BY price DESC;
    
-- How many dishes are in each category?
SELECT category, COUNT(*) AS item_count FROM menu_items
	GROUP BY category;

-- What is the average dish price within each category?
SELECT category, AVG(price) AS avg_price FROM menu_items
	GROUP BY category;
    
-- Objective 2: Explore the orders table
-- View the order_details table 
SELECT * FROM order_details;

-- What is the date range of the table?
SELECT MAX(order_date), MIN(order_date) FROM order_details;

-- How many items were ordered within this date range?
SELECT COUNT(*) AS total_count FROM order_details;

-- How many orders were made within this date range?
SELECT COUNT(DISTINCT(order_id)) FROM order_details;

-- Which orders had the most numbers of items?
SELECT order_id, COUNT(item_id) AS count FROM order_details
	GROUP BY order_id
    ORDER BY count DESC
    LIMIT 20;
    
-- How many orders had more than 12 items?
SELECT COUNT(*) FROM
	(SELECT order_id, COUNT(item_id) AS count FROM order_details
		GROUP BY order_id
		HAVING count > 12) AS num_orders;
        
-- Objective 3: Analyze customer behavior
-- Combine menu_items and orders_details
SELECT * FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    ORDER BY order_date;

-- What are the least and most ordered items? What categories were they in?
SELECT item_id, item_name, category, COUNT(order_details_id) AS num_items_ordered FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE item_id IS NOT NULL
    GROUP BY item_id
    ORDER BY num_items_ordered DESC;
    
-- What were the top 5 orders that spent the most money?
SELECT order_id, SUM(price) AS total FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    GROUP BY order_id
    ORDER BY total DESC
    LIMIT 5;

-- View the details of the highest spend order. Which specific items were purchased?
SELECT item_name, category, price FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE order_id = 440;
    
-- View the details of the top 5 highest spend orders
SELECT order_id, category, price FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE order_id IN (440, 2075, 1957, 330, 2675)
    ORDER BY order_date;