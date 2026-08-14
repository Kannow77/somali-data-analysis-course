# Retail Sales Data Dictionary

| Column | Type | Definition |
|---|---|---|
| transaction_id | Text/identifier | Unique transaction identifier |
| sale_date | Date | Date of sale |
| branch | Category | Branch that recorded the sale |
| city | Category | City where the branch operates |
| product | Category | Product sold |
| category | Category | Product category |
| quantity | Whole number | Number of units sold |
| unit_price_usd | Decimal/currency | Selling price per unit |
| unit_cost_usd | Decimal/currency | Cost per unit |
| payment_method | Category | Cash or Mobile Money |
| returned | Boolean | Whether the transaction was returned |

## Deliberate data-quality issue

In row `TX018`, the `category` and `quantity` values are deliberately reversed. Learners should identify and correct this issue before analysis. This turns the dataset into a realistic cleaning exercise instead of providing perfectly clean data.

