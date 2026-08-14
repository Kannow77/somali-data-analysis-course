# Lesson 4: Rows, Columns, and Data Types

In `retail_sales.csv`, each row represents one transaction line. The columns describe the date, branch, product, quantity, prices, and payment method.

## Common data types

- Text or categorical: branch, city, product, category, payment method
- Numeric: quantity, unit price, unit cost
- Date and time: sale date
- Boolean: returned
- Identifier: transaction ID

An identifier should not be averaged even when it looks numeric. A category should not be added together as if it were revenue.

## Derived metrics

- Revenue = quantity × unit price
- Cost = quantity × unit cost
- Profit = revenue − cost
- Margin % = profit ÷ revenue

## Exercise

Open the dataset. Explain what each row represents, assign a data type to every column, and propose three data-quality checks.

