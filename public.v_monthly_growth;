-- DROP VIEW public.v_monthly_growth;

CREATE OR REPLACE VIEW public.v_monthly_growth
 AS
 WITH ayliq_satis AS (
         SELECT date_trunc('month'::text, online_retail.invoice_date)::date AS monthly_order,
            sum(online_retail.total_sales) AS total_income
           FROM online_retail
          WHERE online_retail.invoice_date IS NOT NULL AND online_retail.price > 0::numeric AND online_retail.quantity > 0 AND online_retail.invoice !~~ 'C%'::text
          GROUP BY (date_trunc('month'::text, online_retail.invoice_date))
        )
 SELECT monthly_order,
    total_income,
    sum(total_income) OVER (ORDER BY monthly_order) AS running_total_sales,
    round((total_income - lag(total_income) OVER (ORDER BY monthly_order)) * 100.0 / NULLIF(lag(total_income) OVER (ORDER BY monthly_order), 0::numeric), 2) AS mom_growth
   FROM ayliq_satis
  ORDER BY monthly_order;

ALTER TABLE public.v_monthly_growth
    OWNER TO postgres;

