

/*
This query calculates total sales amounts by product category and customer gender. 
It joins sales, product, and customer data, computes the gross amount per sale, 
and then groups and sums sales by category and gender, 
showing which groups contribute most to total sales.
*/

WITH sales AS (
    SELECT
        sales_id,
        product_sk,
        customer_sk,
        {{ multiply('quantity', 'unit_price') }} AS calculated_gross_amount,
        gross_amount,
        payment_method
    FROM 
        {{ ref('bronze_sales') }}
), 

products AS (
    SELECT
        product_sk,
        category
    FROM 
        {{ ref('bronze_product') }}
),

customers AS (
    SELECT
        customer_sk,
        gender
    FROM 
        {{ ref('bronze_customer') }}
),

joined_data AS (
    SELECT
        s.sales_id,
        s.product_sk,
        s.customer_sk,
        s.calculated_gross_amount,
        s.payment_method,
        p.category,
        c.gender
    FROM
        sales s
    JOIN products p
        ON s.product_sk = p.product_sk
    JOIN customers c
        ON s.customer_sk = c.customer_sk
)

SELECT
    category,
    gender,
    SUM(calculated_gross_amount) AS total_sales
FROM joined_data
GROUP BY 
    category,
    gender
ORDER BY 
    category,
    total_sales DESC
