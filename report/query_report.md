# 🍝 Restaurant order analysis

## 📌 1. Explore the items table

### 1.1. View the menu table

```sql
SELECT * FROM menu_items;
```
![menu items table](assets/menu_items_table.png)

***

### 1.2. How many items are there on the menu?
```sql
SELECT COUNT(*) FROM menu_items;
```
There are 32 items on the menu.

***

### 1.3. What are the least and most expensive menu items?
```sql
SELECT item_name, price FROM menu_items
	ORDER BY price DESC;
```
![least expensive items](assets/least_expensive_items.png)
![most expensive items](assets/most_expensive_items.png)

***

### 1.4. How many italian dishes are on the menu?
```sql
SELECT COUNT(*) FROM menu_items
	WHERE category = "Italian";
```
There are 9 italian dishes on the menu.

***

### 1.5. What are the most and least expensive Italian dishes?
```sql
SELECT item_name, price FROM menu_items
	WHERE category = "Italian"
    ORDER BY price DESC;
```
![most and least expensive italian dishes](assets/most&least_expensive_it_dishes.png)

***

### 1.6. How many dishes are in each category?
```sql
SELECT category, COUNT(*) AS item_count FROM menu_items
	GROUP BY category;
```
![number of dishes per category](assets/numb_dishes_per_category.png)

***

### 1.7. What is the average dish price within each category?
```sql
SELECT category, AVG(price) AS avg_price FROM menu_items
	GROUP BY category;
```
![average dish price per category](assets/avg_dish_price_per_category.png)

***

## 📌 2. Explore the orders table

### 2.1. View the order_details table
```sql
SELECT * FROM order_details;
```
![order details table](assets/order_details_table.png)

***

### 2.2. What is the date range of the table?
```sql
SELECT MAX(order_date), MIN(order_date) FROM order_details;
```
The minimum order date is 2023-01-01 and the maximum is 2023-03-31.

***

### 2.3. How many items were ordered within this date range?
```sql
SELECT COUNT(*) AS total_count FROM order_details;
```
12234 items were ordered  within this date range.

***

### 2.4. How many orders were made within this date range?
```sql
SELECT COUNT(DISTINCT(order_id)) FROM order_details;
```
5370 orders were made within this date range.

***

### 2.5. Which orders had the most numbers of items?
```sql
SELECT order_id, COUNT(item_id) AS count FROM order_details
	GROUP BY order_id
    ORDER BY count DESC
    LIMIT 20;
```
![orders with the most number of items](assets/orders_most_numb_items.png)

***

### 2.6. How many orders had more than 12 items?
```sql
SELECT COUNT(*) FROM
	(SELECT order_id, COUNT(item_id) AS count FROM order_details
		GROUP BY order_id
		HAVING count > 12) AS num_orders;
```
20 orders had more than 12 items.

***

## 📌 3. Analyze customer behavior
### 3.1. Combine menu_items and orders_details
```sql
SELECT * FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    ORDER BY order_date;
```
![combined table](assets/combined_tables.png)

***

### 3.2. What are the least and most ordered items? What categories were they in?
```sql
SELECT item_id, item_name, category, COUNT(order_details_id) AS num_items_ordered FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE item_id IS NOT NULL
    GROUP BY item_id
    ORDER BY num_items_ordered DESC;
```
![most ordered items](assets/most_ordered_items.png)
![least ordered items](assets/least_ordered_items.png)

***

### 3.3. What were the top 5 orders that spent the most money?
```sql
SELECT order_id, SUM(price) AS total FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    GROUP BY order_id
    ORDER BY total DESC
    LIMIT 5;
```
![top 5 orders that spent the most money](assets/top5_most_money.png)

***

### 3.4. View the details of the highest spend order. Which specific items were purchased?
```sql
SELECT item_name, category, price FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE order_id = 440;
```
![details highest spend order](assets/details_highest_spend_order.png)

***

### 3.5. View the details of the top 5 highest spend orders
```sql
SELECT order_id, category, price FROM menu_items
	RIGHT JOIN order_details ON item_id = menu_item_id
    WHERE order_id IN (440, 2075, 1957, 330, 2675)
    ORDER BY order_date;
```
![top 5 details](assets/details_top5.png)