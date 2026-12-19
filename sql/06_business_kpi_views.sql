-- RetailSmart Analytics | PostgreSQL schema reconstruction
-- 13 views in dependency order, using definitions exported from the live database.

BEGIN;

CREATE VIEW retail."vw_inventory_availability" AS
SELECT m.product_key,
    p.product_name,
    p.category_key,
    m.store_key,
    m.warehouse_key,
        CASE
            WHEN (m.store_key IS NOT NULL) THEN 'Store'::text
            ELSE 'Warehouse'::text
        END AS location_type,
    max(m.date_key) AS last_movement_date_key,
    sum(m.quantity_change) AS on_hand_quantity,
    sum(m.movement_value) AS net_movement_value,
        CASE
            WHEN (sum(m.quantity_change) = 0) THEN 'Out of Stock'::text
            WHEN (sum(m.quantity_change) < 10) THEN 'Low Stock'::text
            ELSE 'In Stock'::text
        END AS stock_status
   FROM (retail.fact_inventory_movement m
     JOIN retail.dim_product p ON ((m.product_key = p.product_key)))
  GROUP BY m.product_key, p.product_name, p.category_key, m.store_key, m.warehouse_key;

CREATE VIEW retail."vw_replenishment_performance" AS
SELECT store_key,
    warehouse_key,
    count(DISTINCT replenishment_id) AS replenishment_requests,
    count(*) AS request_lines,
    sum(requested_quantity) AS requested_units,
    sum(shipped_quantity) AS shipped_units,
    sum(received_quantity) AS received_units,
    sum((requested_quantity - received_quantity)) AS outstanding_units,
    sum(transportation_cost) AS transportation_cost,
    round(((100.0 * (sum(received_quantity))::numeric) / (NULLIF(sum(requested_quantity), 0))::numeric), 2) AS fulfillment_rate_pct,
    count(*) FILTER (WHERE (actual_delivery_date_key <= expected_delivery_date_key)) AS on_time_delivery_lines,
    round(((100.0 * (count(*) FILTER (WHERE (actual_delivery_date_key <= expected_delivery_date_key)))::numeric) / (NULLIF(count(*) FILTER (WHERE ((actual_delivery_date_key IS NOT NULL) AND (expected_delivery_date_key IS NOT NULL))), 0))::numeric), 2) AS on_time_delivery_pct
   FROM retail.fact_store_replenishment
  GROUP BY store_key, warehouse_key;

CREATE VIEW retail."vw_sales_detail" AS
SELECT s.sales_key,
    s.transaction_id,
    s.line_number,
    s.date_key,
    to_date((s.date_key)::text, 'YYYYMMDD'::text) AS sales_date,
    s.product_key,
    p.product_name,
    p.category_key,
    p.brand,
    s.store_key,
    s.customer_key,
    s.quantity,
    s.unit_price,
    s.unit_cost,
    s.gross_sales,
    s.discount_amount,
    s.net_sales,
    s.total_cost AS cogs,
    s.gross_profit,
    round(((100.0 * s.gross_profit) / NULLIF(s.net_sales, (0)::numeric)), 2) AS gross_margin_pct
   FROM (retail.fact_sales s
     JOIN retail.dim_product p ON ((s.product_key = p.product_key)))
  WHERE ((s.transaction_id)::text ~~ 'RS-SL-%'::text);

CREATE VIEW retail."vw_supplier_performance" AS
SELECT supplier_key,
    count(DISTINCT purchase_order_id) AS purchase_orders,
    count(*) AS purchase_order_lines,
    sum(ordered_quantity) AS ordered_units,
    sum(received_quantity) AS received_units,
    sum((ordered_quantity - received_quantity)) AS outstanding_units,
    sum(((ordered_quantity)::numeric * unit_purchase_cost)) AS total_order_value,
    sum(((received_quantity)::numeric * unit_purchase_cost)) AS received_inventory_value,
    round(((100.0 * (sum(received_quantity))::numeric) / (NULLIF(sum(ordered_quantity), 0))::numeric), 2) AS fill_rate_pct,
    count(*) FILTER (WHERE (actual_delivery_date_key IS NOT NULL)) AS delivered_lines,
    count(*) FILTER (WHERE (actual_delivery_date_key <= expected_delivery_date_key)) AS on_time_lines,
    round(((100.0 * (count(*) FILTER (WHERE (actual_delivery_date_key <= expected_delivery_date_key)))::numeric) / (NULLIF(count(*) FILTER (WHERE ((actual_delivery_date_key IS NOT NULL) AND (expected_delivery_date_key IS NOT NULL))), 0))::numeric), 2) AS on_time_delivery_pct
   FROM retail.fact_purchase_order
  GROUP BY supplier_key;

CREATE VIEW retail."vw_transportation_performance" AS
SELECT warehouse_key,
    count(*) AS total_shipments,
    count(*) FILTER (WHERE (lower(TRIM(BOTH FROM (shipment_status)::text)) = 'delivered'::text)) AS delivered_shipments,
    count(*) FILTER (WHERE (lower(TRIM(BOTH FROM (shipment_status)::text)) = 'scheduled'::text)) AS scheduled_shipments,
    count(*) FILTER (WHERE (lower(TRIM(BOTH FROM (shipment_status)::text)) IS DISTINCT FROM 'delivered'::text)) AS not_delivered_shipments,
    round(((100.0 * (count(*) FILTER (WHERE (lower(TRIM(BOTH FROM (shipment_status)::text)) = 'delivered'::text)))::numeric) / (NULLIF(count(*), 0))::numeric), 2) AS delivery_completion_pct
   FROM retail.fact_inbound_shipment
  GROUP BY warehouse_key;

CREATE VIEW retail."vw_warehouse_efficiency" AS
SELECT warehouse_key,
    count(*) AS processed_shipments,
    sum(pallet_count) AS total_pallets,
    round(avg(waiting_minutes), 2) AS avg_waiting_minutes,
    round(avg(unloading_minutes), 2) AS avg_unloading_minutes,
    round(avg(putaway_minutes), 2) AS avg_putaway_minutes,
    round(avg(total_processing_minutes), 2) AS avg_processing_minutes,
    sum(labor_cost) AS total_labor_cost,
    sum(equipment_cost) AS total_equipment_cost,
    sum(total_operation_cost) AS total_operation_cost,
    round((sum(total_operation_cost) / (NULLIF(sum(pallet_count), 0))::numeric), 2) AS cost_per_pallet,
    round(((60.0 * (sum(pallet_count))::numeric) / NULLIF(sum(total_processing_minutes), (0)::numeric)), 2) AS pallets_per_processing_hour
   FROM retail.fact_warehouse_operations
  GROUP BY warehouse_key;

CREATE VIEW retail."vw_customer_performance" AS
WITH reference_date AS (
         SELECT (max(vw_sales_detail.sales_date) + 1) AS as_of_date
           FROM retail.vw_sales_detail
        )
 SELECT s.customer_key,
    c.is_loyalty_member,
    c.loyalty_tier,
    c.city,
    c.province,
    min(s.sales_date) AS first_purchase_date,
    max(s.sales_date) AS last_purchase_date,
    (r.as_of_date - max(s.sales_date)) AS recency_days,
    count(DISTINCT s.transaction_id) AS purchase_frequency,
    sum(s.quantity) AS units_purchased,
    count(DISTINCT s.product_key) AS unique_products,
    sum(s.net_sales) AS monetary_value,
    sum(s.gross_profit) AS gross_profit,
    sum(s.discount_amount) AS total_discounts,
    round((sum(s.net_sales) / (NULLIF(count(DISTINCT s.transaction_id), 0))::numeric), 2) AS average_order_value
   FROM ((retail.vw_sales_detail s
     JOIN retail.dim_customer c ON ((s.customer_key = c.customer_key)))
     CROSS JOIN reference_date r)
  GROUP BY s.customer_key, c.is_loyalty_member, c.loyalty_tier, c.city, c.province, r.as_of_date;

CREATE VIEW retail."vw_customer_returns" AS
SELECT r.return_key,
    r.return_id,
    r.line_number,
    r.sales_key,
    r.date_key,
    to_date((r.date_key)::text, 'YYYYMMDD'::text) AS return_date,
    s.product_key,
    s.store_key,
    s.customer_key,
    r.return_reason_key,
    d.return_reason_name,
    r.return_quantity,
    r.refund_amount,
    r.restocking_cost,
    r.is_resellable,
        CASE
            WHEN r.is_resellable THEN ((r.return_quantity)::numeric * s.unit_cost)
            ELSE (0)::numeric
        END AS recovered_cogs
   FROM ((retail.fact_returns r
     JOIN retail.vw_sales_detail s ON ((r.sales_key = s.sales_key)))
     JOIN retail.dim_return_reason d ON ((r.return_reason_key = d.return_reason_key)))
  WHERE ((r.return_id)::text ~~ 'RS-RET-%'::text);

CREATE VIEW retail."vw_daily_sales" AS
SELECT date_key,
    sales_date,
    count(DISTINCT transaction_id) AS transactions,
    sum(quantity) AS units_sold,
    sum(gross_sales) AS gross_sales,
    sum(discount_amount) AS total_discounts,
    sum(net_sales) AS net_sales,
    sum(cogs) AS cogs,
    sum(gross_profit) AS gross_profit,
    round(((100.0 * sum(gross_profit)) / NULLIF(sum(net_sales), (0)::numeric)), 2) AS gross_margin_pct,
    round((sum(net_sales) / (NULLIF(count(DISTINCT transaction_id), 0))::numeric), 2) AS average_transaction_value
   FROM retail.vw_sales_detail
  GROUP BY date_key, sales_date;

CREATE VIEW retail."vw_product_profitability" AS
SELECT product_key,
    product_name,
    category_key,
    brand,
    count(DISTINCT transaction_id) AS transactions,
    sum(quantity) AS units_sold,
    sum(gross_sales) AS gross_sales,
    sum(discount_amount) AS total_discounts,
    sum(net_sales) AS net_sales,
    sum(cogs) AS cogs,
    sum(gross_profit) AS gross_profit,
    round(((100.0 * sum(gross_profit)) / NULLIF(sum(net_sales), (0)::numeric)), 2) AS gross_margin_pct,
    round((sum(net_sales) / (NULLIF(sum(quantity), 0))::numeric), 2) AS average_net_selling_price
   FROM retail.vw_sales_detail
  GROUP BY product_key, product_name, category_key, brand;

CREATE VIEW retail."vw_store_performance" AS
SELECT d.store_key,
    d.store_name,
    d.store_type,
    d.city,
    d.province,
    d.store_size_sqft,
    count(DISTINCT s.transaction_id) AS transactions,
    count(DISTINCT s.customer_key) AS identified_customers,
    COALESCE(sum(s.quantity), (0)::bigint) AS units_sold,
    COALESCE(sum(s.net_sales), (0)::numeric) AS net_sales,
    COALESCE(sum(s.cogs), (0)::numeric) AS cogs,
    COALESCE(sum(s.gross_profit), (0)::numeric) AS gross_profit,
    round(((100.0 * sum(s.gross_profit)) / NULLIF(sum(s.net_sales), (0)::numeric)), 2) AS gross_margin_pct,
    round((COALESCE(sum(s.net_sales), (0)::numeric) / (NULLIF(d.store_size_sqft, 0))::numeric), 2) AS sales_per_sqft
   FROM (retail.dim_store d
     LEFT JOIN retail.vw_sales_detail s ON ((d.store_key = s.store_key)))
  GROUP BY d.store_key, d.store_name, d.store_type, d.city, d.province, d.store_size_sqft;

CREATE VIEW retail."vw_adjusted_profitability" AS
WITH returns AS (
         SELECT vw_customer_returns.store_key,
            sum(vw_customer_returns.return_quantity) AS returned_units,
            sum(vw_customer_returns.refund_amount) AS total_refunds,
            sum(vw_customer_returns.recovered_cogs) AS recovered_cogs,
            sum(vw_customer_returns.restocking_cost) AS return_processing_cost
           FROM retail.vw_customer_returns
          GROUP BY vw_customer_returns.store_key
        )
 SELECT s.store_key,
    s.store_name,
    s.units_sold,
    COALESCE(r.returned_units, (0)::bigint) AS returned_units,
    s.net_sales AS net_sales_before_returns,
    COALESCE(r.total_refunds, (0)::numeric) AS total_refunds,
    (s.net_sales - COALESCE(r.total_refunds, (0)::numeric)) AS adjusted_net_sales,
    (s.cogs - COALESCE(r.recovered_cogs, (0)::numeric)) AS adjusted_cogs,
    ((s.gross_profit - COALESCE(r.total_refunds, (0)::numeric)) + COALESCE(r.recovered_cogs, (0)::numeric)) AS adjusted_gross_profit,
    COALESCE(r.return_processing_cost, (0)::numeric) AS return_processing_cost,
    (((s.gross_profit - COALESCE(r.total_refunds, (0)::numeric)) + COALESCE(r.recovered_cogs, (0)::numeric)) - COALESCE(r.return_processing_cost, (0)::numeric)) AS profit_after_return_processing,
    round(((100.0 * (COALESCE(r.returned_units, (0)::bigint))::numeric) / (NULLIF(s.units_sold, 0))::numeric), 2) AS return_rate_pct
   FROM (retail.vw_store_performance s
     LEFT JOIN returns r ON ((s.store_key = r.store_key)));

CREATE VIEW retail."vw_executive_kpi" AS
WITH sales AS (
         SELECT count(DISTINCT vw_sales_detail.transaction_id) AS transactions,
            sum(vw_sales_detail.quantity) AS units_sold,
            sum(vw_sales_detail.gross_sales) AS gross_sales,
            sum(vw_sales_detail.discount_amount) AS discounts,
            sum(vw_sales_detail.net_sales) AS net_sales,
            sum(vw_sales_detail.cogs) AS cogs,
            sum(vw_sales_detail.gross_profit) AS gross_profit
           FROM retail.vw_sales_detail
        ), inventory AS (
         SELECT sum(vw_inventory_availability.on_hand_quantity) AS inventory_units,
            sum(vw_inventory_availability.net_movement_value) AS net_inventory_movement_value
           FROM retail.vw_inventory_availability
        ), returns AS (
         SELECT sum(vw_customer_returns.return_quantity) AS returned_units,
            sum(vw_customer_returns.refund_amount) AS refunds,
            sum(vw_customer_returns.recovered_cogs) AS recovered_cogs,
            sum(vw_customer_returns.restocking_cost) AS processing_cost
           FROM retail.vw_customer_returns
        ), transport AS (
         SELECT sum(vw_transportation_performance.total_shipments) AS total_shipments,
            sum(vw_transportation_performance.delivered_shipments) AS delivered_shipments
           FROM retail.vw_transportation_performance
        )
 SELECT s.transactions,
    s.units_sold,
    s.gross_sales,
    s.discounts,
    s.net_sales,
    s.cogs,
    s.gross_profit,
    round(((100.0 * s.gross_profit) / NULLIF(s.net_sales, (0)::numeric)), 2) AS gross_margin_pct,
    i.inventory_units,
    i.net_inventory_movement_value,
    COALESCE(r.returned_units, (0)::bigint) AS returned_units,
    COALESCE(r.refunds, (0)::numeric) AS total_refunds,
    (s.net_sales - COALESCE(r.refunds, (0)::numeric)) AS adjusted_net_sales,
    (s.cogs - COALESCE(r.recovered_cogs, (0)::numeric)) AS adjusted_cogs,
    ((s.gross_profit - COALESCE(r.refunds, (0)::numeric)) + COALESCE(r.recovered_cogs, (0)::numeric)) AS adjusted_gross_profit,
    (((s.gross_profit - COALESCE(r.refunds, (0)::numeric)) + COALESCE(r.recovered_cogs, (0)::numeric)) - COALESCE(r.processing_cost, (0)::numeric)) AS profit_after_return_processing,
    t.total_shipments,
    t.delivered_shipments,
    round(((100.0 * t.delivered_shipments) / NULLIF(t.total_shipments, (0)::numeric)), 2) AS delivery_completion_pct
   FROM (((sales s
     CROSS JOIN inventory i)
     CROSS JOIN returns r)
     CROSS JOIN transport t);

COMMIT;
