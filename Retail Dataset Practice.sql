use retail;

-- Q1. Display all columns from the customers table.

select * from customers;

-- Q2. Display only CustomerID, Gender, Age, and City from customers.

select customerid, gender, age, city 
from customers;

-- Q3. Display ProductID, ProductName, and CategoryID from products.

select productid, productname, categoryid from products;

-- Q4. Display OrderID, CustomerID, and OrderDate from orders.

select orderid, customerid, orderdate from orders;

-- Q5. Display OrderID, ProductID, Quantity, UnitCost, and UnitPrice from order_details.

select orderid, productid, quantity, unitcost, unitprice from order_details;

-- Q6. Find all customers whose Gender is Female.

select customerid, gender
from customers
where Gender = 'female';

-- Q7. Find all customers whose Age is greater than 40.

select customerid, age
from customers
where age > 40;

-- Q9. Find all products where ProductName contains the word Chicken.

select productname
from products
where productname like '%chicken%';

-- Q10. Display all orders placed after 2023-01-01.

select orderid, orderdate
from orders 
where orderdate > '2023-01-01';

-- LEVEL 2 — Filtering & Data Cleaning

-- Q11. Find all order details where Quantity is greater than 10.

select orderid, quantity
from order_details
where quantity > 10;

-- Q12. Find all order details where DiscountRate is greater than 0.

select orderid, discountrate
from order_details
where discountrate > 0;

-- Q13. Find all returned products where IsReturned = 1.

select productid, isreturned
from order_details
where isreturned = 1;

-- Q14. Find all non-returned products where IsReturned = 0.
select productid, isreturned
from order_details 
where isreturned = 0;

-- Q15. Display all returned orders along with ReturnDate, ReturnTime, and ReturnReason.
select isreturned, returndate, returntime, returnreason
from  order_Details 
where isreturned > 0;

-- Q16. Find records from order_details where ReturnReason is NULL.
select  isreturned, returnreason
from order_details 
where isreturned>0 and ReturnReason is null;	

-- Q17. Find records from order_details where ReturnReason is NOT NULL.

select isreturned, returnreason
from order_details 
where isreturned > 0 and returnreason is not null;

-- Q18. Display products whose ProductName starts with ABC.
select productname
from products 
where productname like 'abc%';

-- Q19. Find customers whose CustomerSegment is either Premium or Standard.
select customerid, customersegment
from customers
where customersegment = 'premium' or 'standard';

-- Q20. Find customers whose Age is between 25 and 40.
select customerid, age
from customers
where age between 25 and 40;

-- Q21. Display ProductID, ProductName, and create ProductName_Clean using TRIM() to remove leading/trailing spaces.
select productid, trim(productname) as ProductName_Clean
from products;

-- Q22. Display customer city in uppercase using UPPER(). Output: CustomerID, City, City_Upper.
select customerid,city,  upper(city) as City_Upper
from customers;

-- Q23. Display customer city in lowercase using LOWER().	
select customerid,  city, lower(city) as city_lower
from customers;

-- Q24. Display CustomerID, SignUpDate, and extract the signup year using YEAR().
select customerid, signupdate, year(signupdate) as year_of_siupdate
from customers;

-- Q25. Display OrderID, OrderDate, and extract the order month using MONTH().
select orderid, orderdate, month(orderdate) as month_of_orderdate
from orders;

-- Q26. Display OrderID, OrderDate, and extract the order year using YEAR().
select orderid, orderdate, year(orderdate) as year_of_orderdate
from orders;

-- Q27. In order_details, calculate Total_Cost = Quantity × UnitCost.
select orderid, quantity, unitcost, Quantity * unitcost as total_cost
from order_details;

-- Q28. Calculate Total_Sales = Quantity × UnitPrice.
select orderid, quantity, unitprice, quantity * unitprice as total_price
from order_details;

-- Q29. Calculate Discount_Amount = Quantity × UnitPrice × DiscountRate.
select orderid, quantity, unitprice, discountrate, quantity*unitprice*discountrate as discount_amount
from order_details;

-- Q30. Calculate Final_Sales = Quantity × UnitPrice × (1 - DiscountRate).
select orderid, quantity, unitprice, discountrate, quantity * unitprice * (1 - discountrate) as Final_Sales
from order_Details; 

-- Q31. Using INNER JOIN, join customers and orders using CustomerID.
--  Display CustomerID, Gender, Age, City, OrderID, OrderDate.
select c.customerid, c.gender, c.age, o.orderid, o.orderdate
from customers as c
join orders as o
on o.customerid = c.customerid;

-- Q32. Using INNER JOIN, join orders and order_details using OrderID. 
-- Display OrderID, OrderDate, ProductID, Quantity, UnitPrice.
select o.orderid, o.orderdate, od.productid, od.quantity, od.unitprice
from orders as o
join order_details as od
on od.orderid = o.orderid;

-- Q33. Using INNER JOIN, join products and order_details using ProductID. 
-- Display ProductID, ProductName, Quantity, UnitPrice, DiscountRate.
select p.productid, p.productname, od.quantity, od.unitprice, od.discountrate
from products as p
join order_details as od
on od.ProductID = p.ProductID;

-- Q34. Using INNER JOIN, join products and categories using CategoryID.
--  Display ProductID, ProductName, CategoryName.
select p.productid, p.productname, c.categoryname
from products as p
join categories as c
on c.CategoryID = p.CategoryID;


-- Q35. Join orders, order_details, and products using INNER JOIN. 
-- Display OrderID, OrderDate, ProductName, Quantity, UnitPrice.
select o.orderid, orderdate, productname, quantity, unitprice
from products as p
join order_details as od
on od.productid = p.productid
join orders as o
on o.orderid = od.orderid;

-- Q36. Join customers, orders, order_details, and products using INNER JOIN.
--  Display CustomerID, City, OrderID, ProductName, Quantity, UnitPrice.
select c.customerid, city, o.orderid, productname, quantity, unitprice
from customers as c
join orders as o
on o.CustomerID = c.CustomerID
join order_details as od
on od.OrderID = o.OrderID
join products as p
on p.ProductID = od.ProductID;

-- Q37. Join order_details, products, and categories. 
-- Display OrderID, ProductName, CategoryName, Quantity, UnitPrice. Only show Quantity > 5.
select orderid, productname, categoryname, quantity, unitprice
from products as p
join order_details as o
on o.ProductID = p.ProductID
join categories as c
on c.CategoryID = p.CategoryID;

-- Q38. Join orders and order_details. 
-- Display OrderID, OrderDate, ProductID, Quantity, UnitPrice, and Total_Sales = Quantity × UnitPrice.
select o.orderid, orderdate, productid, quantity, unitprice, quantity * unitprice as total_sales
from orders as o
join order_details as od
on od.OrderID = o.OrderID;

-- Q39. Join customers and orders.
--  Display CustomerID, City, Region, CustomerSegment, OrderID, OrderDate. Only show Region = Marmara.
select c.customerid, city, region, customersegment, orderid, orderdate
from customers as c
join orders as o
on o.CustomerID = c.CustomerID
where region = 'marmara';

-- Q40. Join order_details, products, and categories. 
-- Display ProductName, CategoryName, Quantity, UnitPrice, Total_Sales. Only show DiscountRate > 0.
select productname, categoryname, quantity, unitprice, quantity * unitprice as total_sales
from order_details as od
join products as p
on p.ProductID = od.ProductID
join categories as c
on c.CategoryID = p.CategoryID
where discountrate > 0;

-- Q41. Use LEFT JOIN between customers and orders. 
-- Display CustomerID, City, CustomerSegment, OrderID, OrderDate. Keep all customers, even if they have no orders.
select c.customerid, city, customersegment, orderid, orderdate
from customers as c
left join orders as o
on o.CustomerID = c.CustomerID;

-- Q42. Using LEFT JOIN, find customers with no matching order. 
-- Display CustomerID, City, CustomerSegment. Hint: WHERE orders.OrderID IS NULL.
select c.customerid, city, customersegment
from customers as c
left join orders as o
on o.customerid = c.customerid
where OrderID is null;

-- Q43. Use LEFT JOIN between products and order_details.
--  Display ProductID, ProductName, Quantity, UnitPrice. Keep all products.
select p.productid, productname, quantity, unitprice
from products as p
left join order_details as od
on od.ProductID = p.ProductID;

-- Q44. Using LEFT JOIN, find products that have never appeared in order_details. Display ProductID, ProductName.
select od.productid, productname
from products as p
left join order_details as od
on od.ProductID = p.ProductID
where od.productid is null;

-- Q45. Use LEFT JOIN between products and 
-- Display ProductID, ProductName, CategoryID, CategoryName. Keep all products.
select p.productid, productname, c.categoryid, categoryname
from products as p
left join categories as c
on c.CategoryID = p.CategoryID;

-- Q46. Use LEFT JOIN between orders and customers. 
-- Display OrderID, OrderDate, CustomerID, City, Region, CustomerSegment. Keep all orders.
select o.orderid, orderdate, c.customerid, city, region, customersegment
from orders as o
left join customers as c
on o.customerid= c.customerid;

-- Q47. Use RIGHT JOIN between orders and customers. 
-- Display CustomerID, City, CustomerSegment, OrderID, OrderDate. Keep all customers.
select c.customerid, city, customersegment, orderid, orderdate
from  orders  as o
right join customers as c
on o.CustomerID = c.CustomerID;

-- Q48. Use RIGHT JOIN between products and categories.
--  Display CategoryID, CategoryName, ProductID, ProductName. Keep all categories.
select c.categoryid, categoryname, p.productid, productname
from products as p
right join categories as c
on c.CategoryID = p.CategoryID;

-- Q49. Using RIGHT JOIN, find categories that
-- Display CategoryID, CategoryName. Hint: WHERE products.ProductID IS NULL.
select c.categoryid, categoryname
from products as p
right join categories as c
on c.CategoryID = p.CategoryID
where productid is null;

/* Q50. Final challenge: combine customers → orders → order_details → products → categories.
 Display CustomerID, City, Region, CustomerSegment, OrderID, OrderDate, ProductName, CategoryName, Quantity,
 UnitPrice, DiscountRate, Final_Sales. Final_Sales = Quantity × UnitPrice × (1 - DiscountRate). 
 Use appropriate joins and data-cleaning functions 
such as TRIM(), UPPER(), LOWER(), COALESCE(). Include only Quantity > 0 and UnitPrice > 0. */
select 
upper(city) as city_upper,
lower(region) as region_lower,
trim(customersegment) as cs_trim,
o.orderid, orderdate, p.productname, 
coalesce((quantity), 0) as no_of_quantity, discountrate, quantity * unitprice * (1 - discountrate) as total_price
from customers as cu
join orders as o
on o.CustomerID = cu.CustomerID
join order_details as od
on od.OrderID = o.OrderID
join products as p
on p.ProductID = od.ProductID
join categories as c
on c.categoryid = p.categoryid
where Quantity > 0 and UnitPrice > 0;

-- Done --













-- Thanks For Practice --






