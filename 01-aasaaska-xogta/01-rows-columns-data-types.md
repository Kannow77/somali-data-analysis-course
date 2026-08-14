# Cashar 4: Rows, columns iyo data types

Dataset-ka `dukaan_sales.csv`, row kastaa wuxuu matalaa hal transaction line. Columns-ku waxay sharxayaan taariikhda, laanta, product-ka, quantity, prices iyo payment method.

## Data types

- Text/categorical: branch, city, product, category, payment_method
- Numeric: quantity, unit_price, unit_cost
- Date/time: sale_date
- Boolean: returned
- Identifier: transaction_id

Identifier lama isku celceliyo, inkastoo uu tiro u ekaan karo. Category-na lama isku darin sida revenue.

## Derived metrics

- Revenue = quantity × unit_price
- Cost = quantity × unit_cost
- Profit = revenue − cost
- Margin % = profit ÷ revenue

## Exercise

Fur dataset-ka, qor waxa row kastaa matalo, data type-ka column kasta iyo saddex quality check oo aad samayn lahayd.

