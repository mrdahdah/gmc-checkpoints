# Checkpoint 1 - DQL (SQL queries)

Exact link: https://github.com/mrdahdah/gmc-checkpoints/tree/main/DQL  
Author: Mohamed Reda

Relational model (from the instructions):

```
Customer (#Customer_id, customer_Name, customer_Tel)
Product  (#Product_id, product_name, category, Price)
Orders   (#Customer_id, #Product_id, OrderDate, quantity, total_amount)
```

## Files
| File | Content |
|------|---------|
| [`schema.sql`](schema.sql) | `CREATE TABLE` statements + sample data (MySQL 8) |
| [`queries.sql`](queries.sql) | The queries for requirements 1 to 9 |
| [`tests/test_queries.py`](tests/test_queries.py) | Loads schema + queries in SQLite and checks every result |
| `DQL instructions.docx` | Original statement |

## Requirements and queries
1. All the data of customers - `SELECT * FROM Customer;`
2. `product_name` and `category` of products priced between 5000 and 10000 - `WHERE Price BETWEEN 5000 AND 10000`
3. All products sorted by price, descending - `ORDER BY Price DESC`
4. (a) total number of orders, average / highest / lowest `total_amount` - `COUNT, AVG, MAX, MIN`;
   (b) number of orders per `Product_id` - `GROUP BY Product_id`
5. `Customer_id` with more than 2 orders - `GROUP BY Customer_id HAVING COUNT(*) > 2`
6. Number of orders for each month of 2020 - `WHERE YEAR(OrderDate) = 2020 GROUP BY MONTH(OrderDate)`
7. For each order: `product_name`, `customer_Name`, `OrderDate` - two `JOIN`s
8. Orders made three months ago - calendar month that was three months before today (`DATE_SUB(CURDATE(), INTERVAL 3 MONTH)`)
9. Customers who never ordered - `LEFT JOIN Orders ... WHERE o.Customer_id IS NULL`

## Assumptions
- Orders has a composite key, so "number of orders" is `COUNT(*)` of its rows.
- Requirement 8 is read as "in the month that was three months ago"; the "last three months" variant is given as a comment in `queries.sql`.
- Dialect is MySQL 8. Run: `mysql < schema.sql` then `mysql < queries.sql`.

## Verify
```
python -I DQL/tests/test_queries.py
```
The test runs the same SQL on SQLite (translating only `YEAR`, `MONTH`, `DATE_SUB(CURDATE(), ...)`) and prints PASS/FAIL per query. It was not run on a real MySQL server in this environment.
