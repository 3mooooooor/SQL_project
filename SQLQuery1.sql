use Orders_Customers
go 

create view Csut_Categr AS 
select Customer_Name , round(sum(Sales),0) as Total_Sales,
case
    when sum(Sales) > 10000 then 'VIP Customer'
    when sum(Sales) > 5000  then 'Average Customer'
    else 'Normal Customer'
end as Customer_Segmantation
from Superstore
group by Customer_Name


select * from Csut_Categr 


select Customer_Segmantation , count(Customer_Segmantation) as Customer_Count
from Csut_Categr group by Customer_Segmantation order by count(Customer_Segmantation) desc