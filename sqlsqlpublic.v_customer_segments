-- View: public.v_customer_segments

-- DROP VIEW public.v_customer_segments;

CREATE OR REPLACE VIEW public.v_customer_segments
 AS
 WITH customer_spending AS (
         SELECT online_retail.customer_id,
            sum(online_retail.total_sales) AS total_spending,
            min(online_retail.invoice_date) AS first_order,
            max(online_retail.invoice_date) AS last_order,
            EXTRACT(year FROM age(max(online_retail.invoice_date), min(online_retail.invoice_date))) * 12::numeric + EXTRACT(month FROM age(max(online_retail.invoice_date), min(online_retail.invoice_date))) AS lifespan
           FROM online_retail
          WHERE online_retail.customer_id IS NOT NULL AND online_retail.invoice_date IS NOT NULL AND online_retail.price > 0::numeric AND online_retail.quantity > 0 AND online_retail.invoice !~~ 'C%'::text
          GROUP BY online_retail.customer_id
        )
 SELECT count(*) AS total_customers,
    round(sum(total_spending)) AS segment_income,
        CASE
            WHEN lifespan >= 12::numeric AND total_spending > 5000::numeric THEN 'Vip'::text
            WHEN lifespan >= 12::numeric AND total_spending <= 5000::numeric THEN 'Regular'::text
            ELSE 'New'::text
        END AS customer_segment
   FROM customer_spending
  GROUP BY (
        CASE
            WHEN lifespan >= 12::numeric AND total_spending > 5000::numeric THEN 'Vip'::text
            WHEN lifespan >= 12::numeric AND total_spending <= 5000::numeric THEN 'Regular'::text
            ELSE 'New'::text
        END);

ALTER TABLE public.v_customer_segments
    OWNER TO postgres;

