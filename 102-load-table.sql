/*
    Import data
*/

BULK INSERT WPC2025.[dbo].[walmart_ecommerce_product_details]
FROM 'C:\Studio\WPC 2025\Data Sources\walmart-product-with-embeddings-dataset-usa.csv'
WITH (
    FORMAT = 'csv',
    FIELDTERMINATOR = ',',  -- Specify the delimiter (e.g., comma for CSV)
    ROWTERMINATOR = '0x0a',   -- Specify the row terminator (e.g., newline)
    FIRSTROW = 2            -- Skip the header row (if applicable)
);

