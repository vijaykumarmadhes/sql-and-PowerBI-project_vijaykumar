create database test_env

use test_env

select * from [dbo].[Test+Environment+Inventory+Dataset]

select * from [dbo].[Products]

 select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Test+Environment+Inventory+Dataset]
 select distinct [Product_ID] from  [dbo].[Test+Environment+Inventory+Dataset]

 select a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price] 
  from [dbo].[Test+Environment+Inventory+Dataset] as a left join [dbo].[Products] as b on
 a.Product_ID=b.Product_ID

 select * into new_table from(select a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price] 
  from [dbo].[Test+Environment+Inventory+Dataset] as a left join [dbo].[Products] as b on
 a.Product_ID=b.Product_ID) x

 select * from new_table

 create database production_env

 use production_env

 select * from [dbo].[Prod+Env+Inventory+Dataset]

 select distinct [Order_Date_DD_MM_YYYY] from [dbo].[Prod+Env+Inventory+Dataset] 
 where [Order_Date_DD_MM_YYYY] is null or [Order_Date_DD_MM_YYYY]=' '


 update [dbo].[Prod+Env+Inventory+Dataset]
 set product_ID=7 where product_ID=22

 update [dbo].[Prod+Env+Inventory+Dataset]
 set product_ID=11 where product_ID=22

 select distinct product_ID from [dbo].[Prod+Env+Inventory+Dataset] order by product_ID

 select distinct availability from [dbo].[Prod+Env+Inventory+Dataset] 
 where availability is null or availability = ' '

 select distinct [Demand] from [dbo].[Prod+Env+Inventory+Dataset]
 where [Demand] is null or [Demand] = ' '

 

  select * into new_table from(select a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price] 
  from [dbo].[Prod+Env+Inventory+Dataset] as a left join [dbo].[Products] as b on
 a.Product_ID=b.Product_ID) x

 select * from new_table