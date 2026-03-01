# SQL-Ecommerce-Analysis
 Project Overview

This project analyzes store transaction data and customer information using SQL queries.
The database consists of two main tables:

basket_details → Contains transaction-level purchase data

customer_details → Contains demographic and tenure information of customers

The objective of this project is to:

Analyze customer purchasing behavior

Identify high-value customers

Study sales trends by date

Understand demographic patterns
Took the dataset from kaggle and queries written in workbench




Perform advanced SQL operations (Views & Subqueries)
1. Count of Distinct Customers

Returns the total number of unique customers who made purchases.

SELECT DISTINCT COUNT(customer_id)
FROM basket_details;
2. Date with Most Purchases

Identifies the date with the highest number of transactions.

3. Date with Least Purchases

Finds the date with the lowest number of transactions.

4. Top 5 Customers by Basket Count

Returns top 5 customers with highest purchase volume.

5. Total Different Products Sold

Counts distinct product types sold.

6. Average Basket Count & Total Sales

Calculates:

Average items purchased

Total company sales

7. Products Purchased by More Than 10 Customers

Identifies popular products based on customer count.




 Customer Details Queries
1. Display All Data

Returns all customer records.

2. Customer Count by Gender

Shows distribution of customers by sex.

3. Top 50 Long-Term Customers

Lists customers with highest tenure.

4. Average Age by Gender

Calculates average customer age grouped by gender.

5. Average Tenure by Age Group

Customers are categorized into age groups:

0–20

21–30

31–40

41–50

51–60

60+

Average tenure is calculated for each group.

6. Customers with Tenure ≥ 80 and Age ≥ 30

Filters loyal, mature customers.

A View (Tenure80) is created to store this filtered data.

Then:

Total count of such customers

Average age of them

is calculated.

7. Tenure Distribution from View

Groups customers by tenure values using the created view.

8. Subquery Example

Finds male customers whose tenure is greater than the minimum tenure of female customers.

Demonstrates use of:

Subquery inside WHERE clause

Aggregation function inside subquery
