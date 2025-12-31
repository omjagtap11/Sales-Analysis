use sales_dataset;
select * from final_sales;

-- 1]  total numbres of records
select  count(*) as total_records from final_sales;

-- 2] total sales
select round(sum(Sales),2) as total_sale from final_sales; 

 -- 3] Total profit  
 select round(sum(Profit),2) as total_profit from final_sales;
 
 -- 4] Monthly sales trends.
 select Month_Name,round(sum(Sales),2) as Monthly_sales from final_sales
 group by Month_Name
 order by Monthly_sales desc;
 
 -- 5] Yearly Sales
 select Year,round(sum(Sales),2) as yearly_sales from final_sales
 group by Year;
 
 -- 6] Region wise  total sales and profit
 select Region,round(sum(Sales),2) as total_sales,
 round(sum(Profit),2) as total_profit from
 final_sales
 group by Region
 order by total_sales desc;
 
 -- 7] Category wise total sales and profit
 select Category,round(sum(Sales),2) as total_sales,
 round(sum(Profit),2) as total_profit from
 final_sales
 group by Category
 order by total_sales desc;
 
--  8] Top 10 Product by sales
select Product_Name,round(sum(Sales),2) as Total_Sales from final_sales
group by Product_Name
order by Total_Sales desc
limit 10;

-- Bottom top 10 Product by Profit (Loss makers)
select Product_Name,round(sum(Profit),2) as Total_Profit from final_sales
group by Product_Name
order by Total_Profit Asc
limit 10;

-- 9] Total Profit Loss
select round(sum(Profit),2) as total_loss from final_sales
where Profit<0;

-- 10] Total loss by category
SELECT
    category,
    round(sum(profit),2) AS loss_amount
FROM final_sales
WHERE profit < 0 
GROUP BY category;

-- 10] Total loss by Region
SELECT
    Region,
    round(sum(profit),2) AS loss_amount
FROM final_sales
WHERE profit < 0 
GROUP BY Region;

-- 11] Profit Margin by category
select Category,round(sum(Profit)/sum(Sales),3) as profit_margin
from final_sales
group by Category;

-- 12]Rank Products by Sales
select Product_Name,
sum(Sales) as total_sales,
rank() over(order by sum(Sales) desc) as rank_sales
from final_sales
group by Product_Name
order by rank_sales asc



