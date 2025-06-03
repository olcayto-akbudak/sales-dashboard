# 📊 Dynamic Excel Sales Dashboard (SQL-Powered)

This project is a dynamic and interactive Excel dashboard connected to a SQL Server database. It uses a stored procedure to retrieve monthly sales summaries between date ranges and visualize them in Excel with slicers and charts.

## 🔧 Features
- Dynamic SQL Stored Procedure (`GetMonthlySalesReport`)
- Excel Dashboard with slicer support (monthly filtering)
- Total revenue, order count, average order value
- Line chart for monthly trends
- Designed for analysis and decision support

## 📁 Files
- `sample_data.sql`: Inserts 50 sample records into `Sales` table
- `Create_Procedure_GetMonthlySalesReport.sql`: Creates the procedure for monthly sales report
- `Monthly_Sales_Report.sql`: Sample query using the procedure
- `sales_dashboard.xlsx`: Fully interactive dashboard
- `/screenshots/dashboard_preview.png`: Dashboard preview

## ▶️ Usage
1. Run `sample_data.sql` in your SQL Server
2. Run `Create_Procedure_GetMonthlySalesReport.sql` to create the procedure
3. Use `sales_dashboard.xlsx` to connect and visualize data
4. Update the query in Excel to point to your server/database

## 📷 Preview

![Dashboard Preview](screenshots/dashboard_preview.png)

## 🧠 Technologies
- SQL Server (T-SQL)
- Microsoft Excel (Power Query, PivotTable, Slicers)
- GitHub

---
