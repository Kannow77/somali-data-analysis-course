# Dukaan Sales Data Dictionary

| Column | Type | Definition |
|---|---|---|
| transaction_id | Text/ID | Aqoonsiga transaction-ka |
| sale_date | Date | Taariikhda iibka |
| branch | Category | Laanta iibka samaysay |
| city | Category | Magaalada laantu ku taal |
| product | Category | Badeecadda |
| category | Category | Qaybta badeecadda |
| quantity | Whole number | Tirada la iibiyey |
| unit_price_usd | Decimal/currency | Qiimaha halkii unit |
| unit_cost_usd | Decimal/currency | Kharashka halkii unit |
| payment_method | Category | Cash ama Mobile Money |
| returned | Boolean | In transaction-ka la soo celiyey |

## Deliberate quality issue

Row `TX018` waxaa si ula kac ah isugu qaldan `category` iyo `quantity`. Ardaygu waa inuu quality validation ku qabtaa oo saxo ka hor analysis. Tani waxay casharka ka dhigaysaa real-world cleaning exercise.

