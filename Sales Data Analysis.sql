create database SalesAnalysis;
use SalesAnalysis;
CREATE TABLE Sales (
    OrderID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE,
    CustomerID VARCHAR(20),
    CustomerName VARCHAR(100),
    Region VARCHAR(50),
    City VARCHAR(50),
    Category VARCHAR(50),
    Product VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    SalesAmount DECIMAL(12,2),
    CostAmount DECIMAL(12,2),
    Profit DECIMAL(12,2)
);
select* from Sales;
#Calculate total sales
select
	sum(SalesAmount) as total_sales
    from Sales;
#Calculate total profit
select
	sum(Profit) as Total_Profit
    from Sales;
#Find top 5 selling products
select
	Product,
    sum(Quantity) as total_Quantity,
    sum(SalesAmount) as Total_Sales
from sales
group by Product
order by Total_Sales desc
limit 5;
#Category-wise profit
select
	Category,
    sum(Profit) as Total_Profit
from sales
group by Category
order by Total_Profit desc;
#Monthly sales analysis
select
	month(OrderDate) as Month_Number,
    monthname(OrderDate) as Month_Name,
    sum(SalesAmount) as Monthly_Sales
from sales
group by
	month(OrderDate),
    MonthName(OrderDate)
order by Month_Number;
#Find top 10 customers
select
	 CustomerID,
     CustomerName,
     sum(SalesAmount) as Total_Purchase
from Sales 
group by customerID,CustomerName
order by Total_Purchase desc
limit 10;
#Calculate average order values
select
	sum(SalesAmount)/
    count(distinct orderID) as Average_Order_Value
from Sales;
#Find product with low sales quantity
select
	Product,
    sum(Quantity) as Total_Quantity
from Sales 
group by Product
having sum(Quantity)<100
order by Total_Quantity;
#Calculate Profit margin
select
	Category,
    sum(Profit) as Total_Profit,
    sum(SalesAmount) as Total_Sales,
    round(
		sum(Profit)/nullif(sum(SalesAmount),0)*100,
        2
	)as Profit_Margin
from Sales 
group by Category;	