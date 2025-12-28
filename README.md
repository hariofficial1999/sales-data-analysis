# Real Estate Sales Analysis System 🏠📊

This project is a comprehensive data analysis pipeline designed to process, store, and analyze Real Estate sales data. It leverages **SQL** for structured storage, **Python** for robust data cleaning, and **R** for advanced statistical analysis and predictive modeling.

## 🚀 Key Features
- **Data Modeling**: 15-column schema covering transaction details, builder info, and buyer demographics.
- **SQL Storage**: Integrated with SQLite (`sales_database.db`) for efficient data retrieval.
- **Advanced Cleaning**: Python-based preprocessing to handle nulls, standardize text, and derive new metrics like `Price_per_Sqft`.
- **In-depth Analysis**: R-based visualizations to uncover market trends and booking patterns.
- **Predictive Modeling**: Linear Regression analysis to predict property prices based on area and amenities.

---

## 📊 Visualizations & Insights

### 1. Market Overview
Visualizing the distribution of property prices and booking statuses to understand current market demand.

![Price Distribution](price_distribution.png)
*Figure 1: Distribution of property prices across the dataset.*

![Booking Status](booking_status_count.png)
*Figure 2: Analysis of Booked vs. Cancelled/Pending transactions.*

### 2. Performance Analysis
Exploring the relationship between property size and final ticket price.

![Price vs Area](price_vs_area.png)
*Figure 3: Correlation between Area (Sqft) and Ticket Price (Cr).*

### 3. Statistical Exploration (Pre-Plotting)
Before modeling, we analyze variable correlations to ensure model accuracy.

![Correlation Heatmap](correlation_heatmap.png)
*Figure 4: Heatmap showing relationships between all numeric variables.*

![Pair Plot](pair_plot.png)
*Figure 5: Pair-wise comparison of key predictors (Area, Amenity Score, Price).*

### 4. Predictive Results
Evaluating the accuracy of our Linear Regression model.

![Actual vs Predicted](actual_vs_predicted.png)
*Figure 6: Model performance - comparing original prices to predicted values.*

---

## 🛠️ Technology Stack
- **Database**: SQLite3
- **Cleaning/Processing**: Python (Pandas, CSV, SQLite3)
- **Analysis & Modeling**: R (Ggplot2, Corrplot, CaTools)

## 📁 Project Structure
- `Data/`: Contains the raw CSV, cleaned CSV, and SQL Database.
- `setup_db.sql`: SQL schema and sample data.
- `clean_real_estate.py`: Python script for data preprocessing.
- `analyze_real_estate.R`: Primary analysis and visualization script.
- `predict_sales.R`: Predictive modeling script.

---
*Created as part of the Data Analysis Internship Project.*
