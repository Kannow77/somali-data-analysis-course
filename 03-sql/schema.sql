DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    transaction_id TEXT PRIMARY KEY,
    sale_date DATE NOT NULL,
    branch TEXT NOT NULL,
    city TEXT NOT NULL,
    product TEXT NOT NULL,
    category TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_usd DECIMAL(10,2) NOT NULL CHECK (unit_price_usd >= 0),
    unit_cost_usd DECIMAL(10,2) NOT NULL CHECK (unit_cost_usd >= 0),
    payment_method TEXT NOT NULL,
    returned BOOLEAN NOT NULL
);

