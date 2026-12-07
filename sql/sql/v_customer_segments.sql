-- DROP VIEW public.v_price_segments;

CREATE OR REPLACE VIEW public.v_price_segments
 AS
 WITH product_segment AS (
         SELECT online_retail.stock_code AS product_id,
            avg(online_retail.price) AS price,
                CASE
                    WHEN avg(online_retail.price) < 1::numeric THEN ' Below 1'::text
                    WHEN avg(online_retail.price) < 5::numeric THEN ' 1-5'::text
                    WHEN avg(online_retail.price) < 20::numeric THEN ' 5-20'::text
                    ELSE ' Above 20'::text
                END AS price_range
           FROM online_retail
          WHERE online_retail.price > 0::numeric AND online_retail.quantity > 0 AND online_retail.invoice !~~ 'C%'::text
          GROUP BY online_retail.stock_code
        )
 SELECT price_range,
    count(product_id) AS total_products
   FROM product_segment
  GROUP BY price_range
  ORDER BY price_range DESC;

ALTER TABLE public.v_price_segments
    OWNER TO postgres;

