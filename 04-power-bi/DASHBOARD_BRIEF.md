# Power BI Dashboard Brief: Retail Performance

## Audience

The business owner and branch managers.

## Decisions supported by the dashboard

- Which inventory should be increased or reduced?
- Which branch requires further investigation?
- Which categories generate revenue but have low margins?
- Where is the return rate highest?

## Data model

Begin with one cleaned sales table. In later lessons, separate it into:

- FactSales
- DimDate
- DimProduct
- DimBranch

## DAX measures

```DAX
Total Revenue = SUMX(FactSales, FactSales[quantity] * FactSales[unit_price_usd])
Total Cost = SUMX(FactSales, FactSales[quantity] * FactSales[unit_cost_usd])
Total Profit = [Total Revenue] - [Total Cost]
Profit Margin % = DIVIDE([Total Profit], [Total Revenue])
Transactions = DISTINCTCOUNT(FactSales[transaction_id])
Return Rate % = DIVIDE(CALCULATE([Transactions], FactSales[returned] = TRUE()), [Transactions])
```

## Required pages

1. Executive Overview
2. Branch Performance
3. Product and Category Analysis
4. Data Quality and Metric Definitions

## Design rules

- Each page should answer one main question.
- KPI cards need context and a reporting period.
- Colors should communicate meaning; red should not be decoration.
- When supported by the data, titles should state findings—for example, “Mogadishu generates 52% of revenue.”

