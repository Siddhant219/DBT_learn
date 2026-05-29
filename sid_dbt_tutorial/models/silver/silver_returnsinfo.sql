/*
This query calculates, for each product category and return reason, 
the total sales quantity, total returns quantity, 
and the percentage of returns out of sales.
*/


WITH product AS (
    SELECT
          product_sk,
          category
    FROM 
        {{ ref("bronze_product") }}
),

sales AS (
    SELECT
        sales_id,
        product_sk,
        quantity
    FROM 
        {{ ref('bronze_sales') }}
),

retrns AS (
    SELECT
        sales_id,
        product_sk,
        returned_qty AS quantity,
        return_reason
    FROM 
        {{ ref('bronze_returns') }}
),

joined_returns_data AS (
    SELECT
        p.category,
        r.return_reason,
        SUM(s.quantity) AS total_sales_quantity,
        SUM(r.quantity) AS total_returns_quantity
    FROM
        sales s
    JOIN product p
        ON s.product_sk = p.product_sk
    JOIN retrns r
        ON s.sales_id = r.sales_id
        AND s.product_sk = r.product_sk
    GROUP BY 
        p.category,
        r.return_reason
)

SELECT
    category,
    return_reason,
    total_sales_quantity,
    total_returns_quantity,
    ROUND(CASE 
        WHEN total_sales_quantity = 0 THEN 0
        ELSE ( {{ multiply('total_returns_quantity', '100.0') }} / total_sales_quantity)
    END , 2)
    AS return_percentage
FROM joined_returns_data
ORDER BY 
    category,
    return_reason