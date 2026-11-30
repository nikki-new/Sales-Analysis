Create database Sales_anlaysis;

use Sales_anlaysis;

select * from [dbo].[analysis];

-- Region Wise total Sales--
select 
region,
sum(Net_Sales) as total_net_sales,
count(distinct Order_ID) as total_orders
from [dbo].[analysis]
Group by Region
Order by total_net_sales desc;


--Region Wise Top Product--
WITH Product_Rank AS (
    SELECT 
        Product_Name,
        Region,
        SUM(Net_Sales) AS total_net_sales,
        DENSE_RANK() OVER (
            PARTITION BY Region 
            ORDER BY SUM(Net_Sales) DESC
        ) AS rnk
    FROM [dbo].[analysis]
    GROUP BY Product_Name, Region
)
SELECT 
    Region,
    Product_Name,
    total_net_sales
FROM Product_Rank
WHERE rnk = 1
ORDER BY total_net_sales DESC;


-- Which channel generating most revenue and order value--

select
Sales_Channel,
count( distinct Order_ID) as total_orders,
sum (Quantity) as units_sold,
sum(Net_Sales) as total_net_sales
from [dbo].[analysis]
group by Sales_Channel
order by total_net_sales desc;

--Is giving discounts actually increasing sales, or is it just cutting into profit margins--

select
Product_Name,
sum(Gross_Sales) as gross_sales,
sum(Net_Sales) as net_sales,
sum(Gross_Sales - Net_Sales) as total_discount_given
from [dbo].[analysis]
group by Product_Name
Order by total_discount_given desc;


-- Which product is lowest Selling---
select Top 3
Product_Name,
sum(Quantity) as total_units,
sum(Net_Sales) as total_net_sales
from [dbo].[analysis]
group by Product_Name
Order by total_net_sales asc;


--"In which month do sales peak, and when do they drop?"--

select
month(order_date) as sales_month,
count(distinct Order_ID) AS total_orders,
sum(Net_Sales) as total_net_sales
from [dbo].[analysis]
group by month(order_date)
order by total_net_sales desc;
