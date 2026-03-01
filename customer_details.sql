-- 1)To dispaly all data
SELECT * FROM sales_basket.customer_details;


-- query 1: Query the count by gender of customers
SELECT sex, COUNT(sex)
FROM customer_details
group by sex;

-- query 2: Top 50 long-term customers by their customer_id
SELECT customer_id, tenure
FROM customer_details
ORDER BY tenure DESC LIMIT 50;

-- query 3:Query average age of customer by sex
SELECT sex, round(avg(customer_age), 2)
FROM customer_details
Group BY sex ;


-- query 4: Query the age groups for avg tenure
SELECT 
CASE
  WHEN customer_age BETWEEN 0 AND 20 THEN '0 - 20'
  WHEN customer_age BETWEEN 21 AND 30 THEN '21 - 30'
  WHEN customer_age BETWEEN 31 AND 40 THEN '31 - 40'
  WHEN customer_age BETWEEN 41 AND 50 THEN '41 - 50'
  WHEN customer_age BETWEEN 51 AND 60 THEN '51 - 60'
  ELSE '60 +'
  END AS Age_group,
  ROUND(AVG(tenure),2) AS AVG_TENURE
  FROM customer_details
  GROUP BY Age_group
  ORDER BY Age_group;
  
  
-- query 5; Query about customer_id who has tenure above 80 and age > 30
SELECT customer_id,customer_age, tenure
from customer_details
WHERE tenure>=80 AND customer_age>=30
ORDER BY tenure;


-- CREATING A VIEW AND PERFORMING QUERY ON IT
-- query 6:Query (query 5) but count of total customer and average age group of them
CREATE VIEW Tenure80 AS
SELECT customer_id,customer_age, tenure
from customer_details
WHERE tenure>=80 AND customer_age>=30
ORDER BY tenure;

SELECT COUNT(customer_id) as Total,
   ROUND(AVG(customer_age),2) AS AVG_AGE
FROM Tenure80;


-- query 7:Query the tenure counts having tenure from view
SELECT tenure, count(tenure) as tenure
FROM Tenure80
GROUP BY tenure
HAVING tenure BETWEEN MIN(tenure) AND MAX(tenure);

-- CREATE A SUB QUERY FOR SELECT AND WHERE
-- query 8:Query Male customers whose tenure is greater than minimum tenure of females

SELECT customer_id, tenure, sex
FROM customer_details
WHERE sex = 'Male'
AND tenure > (
    SELECT MIN(tenure)
    FROM customer_details
    WHERE sex = 'Female'
);
