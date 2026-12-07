-- DROP VIEW public.v_product_performance;

CREATE OR REPLACE VIEW public.v_product_performance
 AS
 WITH yearly_product_sales AS (
         SELECT EXTRACT(year FROM online_retail.invoice_date) AS order_year,
            online_retail.description AS product_name,
            sum(online_retail.total_sales) AS current_sales
           FROM online_retail
          WHERE online_retail.invoice_date IS NOT NULL AND online_retail.price > 0::numeric AND online_retail.quantity > 0 AND online_retail.invoice !~~ 'C%'::text AND (online_retail.stock_code <> ALL (ARRAY['M'::text, 'POST'::text, 'DOT'::text, 'D'::text, 'C2'::text, 'BANK CHARGES'::text, 'AMAZONFEE'::text, 'ADJUST'::text, 'B'::text, 'S'::text, 'PADS'::text]))
          GROUP BY (EXTRACT(year FROM online_retail.invoice_date)), online_retail.description
        )
 SELECT order_year,
    product_name,
    current_sales,
    round(avg(current_sales) OVER (PARTITION BY product_name), 2) AS avg_sales,
        CASE
            WHEN (current_sales - avg(current_sales) OVER (PARTITION BY product_name)) > 0::numeric THEN 'Above avg'::text
            WHEN (current_sales - avg(current_sales) OVER (PARTITION BY product_name)) < 0::numeric THEN 'Below avg'::text
            ELSE 'Avg'::text
        END AS avg_change,
    lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS py_sales,
    current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS diff_py,
        CASE
            WHEN lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) IS NULL THEN 'First year'::text
            WHEN (current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year)) > 0::numeric THEN 'Increase'::text
            WHEN (current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year)) < 0::numeric THEN 'Decrease'::text
            ELSE 'No change'::text
        END AS py_change
   FROM yearly_product_sales
  ORDER BY product_name, order_year;

ALTER TABLE public.v_product_performance
    OWNER TO postgres;

