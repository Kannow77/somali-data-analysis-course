# Power BI Dashboard Brief: Dukaan Performance

## Audience

Mulkiilaha iyo branch managers.

## Go'aamada dashboard-ku taageerayo

- Stock-gee la kordhinayaa ama la dhimayaa?
- Laantee u baahan investigation?
- Category-gee revenue leh laakiin margin hooseeya?
- Return rate-ku xaggee ayuu ka sarreeyaa?

## Data model

Bilow hal cleaned sales table. Markuu course-ku horumaro u kala saar:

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
4. Data Quality / Definitions

## Design rules

- Hal page hal su'aal weyn ha ka jawaabo.
- KPI cards ha lahaadaan context iyo period.
- Colors-ku macne ha yeeshaan; red ha noqon decoration.
- Titles-ku ha sheegaan finding, sida “Mogadishu drives 52% of revenue,” marka data-gu taageero.

