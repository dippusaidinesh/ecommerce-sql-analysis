# ecommerce-sql-analysis
This project analyzes an e-commerce dataset using SQL, focusing on date and time (timestamp) functions to extract meaningful business insights.

# Objectives
1. Analyze order trends (year, month, day)
2. Identify peak order times
3. Evaluate delivery performance
4. Calculate delays and shipping duration
5. Perform weekly and quarterly analysis
 
# Database Structure

#Customers Table
customer_id
customer_name
city
signup_date
# Orders Table
order_id
customer_id
product_name
category
order_date
ship_date
delivery_date
quantity
price
discount
payment_method
order_status
warehouse_location
delivery_time_days

# Key SQL Concepts Used
Date Functions: YEAR(), MONTH(), DAY()
Time Functions: HOUR(), MINUTE(), SECOND()
Date Difference: DATEDIFF(), TIMESTAMPDIFF()
Date Formatting: DATE_FORMAT()
Date Arithmetic: DATE_ADD(), DATE_SUB()
Aggregation & Filtering

# Key Analysis Performed
1. Order Trend Analysis
   Extracted year, month, and day from order_date
2. Peak Order Time
   Identified order patterns using hour, minute, second
3. Delivery Performance
   Compared expected vs actual delivery time ,Calculated delays
4. Shipping Efficiency
   Measured shipping duration
5. Business Insights
   Weekly and quarterly trends ,Year-based filtering

# Key Insights
1. Helps identify peak sales periods
2. Detects delivery delays
3. Improves logistics performance tracking
4. Supports business decision-making

# Tools Used
SQL (MySQL)
