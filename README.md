# Jomato Restaurant Data Analysis

SQL queries and analysis for the Jomato restaurant dataset. This project demonstrates advanced SQL concepts including stored procedures, transactions, views, triggers, and analytical functions.

## 📁 Dataset

**File**: `Jomato.csv`  
The dataset contains restaurant information including:
- Restaurant names and locations
- Cuisine types
- Ratings and reviews
- Table booking availability
- Online ordering options
- Cost estimates

## 🎯 Assignment Objectives

This assignment covers the following SQL concepts:

1. **Stored Procedures** - Display restaurant details with table booking
2. **Transactions** - Update and rollback operations on cuisine data
3. **Window Functions** - Ranking restaurants by area and rating
4. **Control Flow** - While loop implementation
5. **Views** - Creating views for top-rated restaurants
6. **Triggers** - Automatic notifications on data insertion

## 📊 Analysis Queries

The `jomato_analysis.sql` file contains solutions for:

- Creating stored procedures to filter restaurants with table booking
- Implementing transactions with rollback functionality
- Using ROW_NUMBER() to rank top 5 areas by rating
- Demonstrating while loops (1-50 count)
- Creating views for top 5 highest-rated restaurants
- Setting up triggers for insert operations

## 🚀 How to Use

1. **Load the Dataset**:
   ```sql
   -- Import Jomato.csv into your database
   -- Adjust table name and column definitions as needed
   ```

2. **Run the Analysis**:
   ```sql
   -- Execute queries from jomato_analysis.sql
   source jomato_analysis.sql;
   ```

3. **Test Stored Procedures**:
   ```sql
   -- Call the stored procedure
   CALL GetRestaurantsWithBooking();
   ```

## 📝 Requirements

- SQL Server / MySQL / PostgreSQL (adjust syntax as needed)
- Dataset: `Jomato.csv` pre-loaded into database
- Basic understanding of SQL procedures, triggers, and views

## 🔍 Key Features

- ✅ Professional SQL coding standards
- ✅ Comprehensive comments and documentation
- ✅ Modular query structure
- ✅ Error handling in procedures
- ✅ Reusable code components

## 📚 Learning Outcomes

This project demonstrates:
- Advanced SQL query techniques
- Database object creation (procedures, views, triggers)
- Transaction management and ACID properties
- Analytical functions and window operations
- Control flow structures in SQL

---

**Course**: SQL Database Management  
**Institution**: IITI  
**Dataset Source**: Jomato Restaurant Data
