-- query 1:QUERY all distinct customers by their customer id
SELECT DISTINCT count(customer_id)
FROM basket_details;

-- query 2:Find at which date most purchases have done
SELECT basket_date, COUNT(basket_date) AS NUM_PURCHASES
FROM basket_details
GROUP BY basket_date
HAVING basket_date
ORDER BY NUM_PURCHASES DESC LIMIT 1;

-- query 3:Find at which date least purchases have done
SELECT basket_date, COUNT(basket_date) AS NUM_PURCHASES
FROM basket_details
GROUP BY basket_date
HAVING basket_date
ORDER BY NUM_PURCHASES asc LIMIT 1;

-- query 4: Query the top 5 customer who have more basket counts and print their customer id and count
SELECT customer_id, basket_count
FROM basket_details
order by basket_count desc limit 5;

-- query 5:Query total different type of products sold
Select DISTINCT COUNT(product_id)
FROM basket_details;

-- query 6:Query the average basket count of each person and the total sales done in the company
SELECT AVG(basket_count) as AVG_COUNT, SUM(basket_count) as total_sales
FROM basket_details;

-- query 7:Query the products purchased by more than 10 different customers.
SELECT product_id
FROM basket_details
GROUP BY product_id
HAVING COUNT(product_id) >10;




