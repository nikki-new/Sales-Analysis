# Sales-Analysis
This end-to-end sales analytics project cleans raw sales data to evaluate revenue, regional and product performance, monthly trends, and A/B test impact.

Data cleaning (Python): Stripped "INR" and extra characters from Unit_Price to convert it to numeric, imputed missing Discount_Pct values with 0 and Customer_Age with the median, parsed Order_Date into datetime, and removed duplicate Order_ID records

Key metrics: Computed Gross_Sales, Discount_Amount, and Net_Sales to track performance across products, regions, sales channels, and months

SQL analysis: Evaluated regional revenue and order counts, ranked top products per region with DENSE_RANK(), compared sales channels, checked discount versus margin impact, identified the lowest-selling products, and tracked peak and low sales months

A/B testing: Ran a Two-Proportion Z-test comparing Control_Standard and Treatment_LaunchBundle, finding a statistically significant lift in conversion from 13.36% to 17.15% (p = 0.00004)

Dashboarding: Visualized the cleaned metrics and insights in Power BI (Sales Analysis.pbix)
