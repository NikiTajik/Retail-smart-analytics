# Semantic model relationships

The model includes 20 PostgreSQL source tables, a dedicated measure table, and auto-generated date tables. There are 55 relationship definitions, including 38 non-auto-date relationships. These definitions are extracted as authored; relationship behavior has not been independently tested.

| From column | To column | Status |
| --- | --- | --- |
| 'retail dim_customer'.preferred_store_key | 'retail dim_store'.store_key | Inactive |
| 'retail dim_product'.category_key | 'retail dim_category'.category_key | Active |
| 'retail fact_inbound_shipment'.carrier_key | 'retail dim_carrier'.carrier_key | Active |
| 'retail fact_inbound_shipment'.ship_date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_inbound_shipment'.supplier_key | 'retail dim_supplier'.supplier_key | Active |
| 'retail fact_inbound_shipment'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail fact_inventory_movement'.date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_inventory_movement'.movement_type_key | 'retail dim_inventory_movement_type'.movement_type_key | Active |
| 'retail fact_inventory_movement'.product_key | 'retail dim_product'.product_key | Active |
| 'retail fact_inventory_movement'.store_key | 'retail dim_store'.store_key | Active |
| 'retail fact_inventory_movement'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail fact_purchase_order'.actual_delivery_date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_purchase_order'.expected_delivery_date_key | 'retail dim_date'.date_key | Inactive |
| 'retail fact_purchase_order'.order_date_key | 'retail dim_date'.date_key | Inactive |
| 'retail fact_purchase_order'.product_key | 'retail dim_product'.product_key | Active |
| 'retail fact_purchase_order'.supplier_key | 'retail dim_supplier'.supplier_key | Active |
| 'retail fact_purchase_order'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail fact_inventory_snapshot'.date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_inventory_snapshot'.product_key | 'retail dim_product'.product_key | Active |
| 'retail fact_inventory_snapshot'.store_key | 'retail dim_store'.store_key | Active |
| 'retail fact_inventory_snapshot'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail fact_returns'.date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_returns'.return_reason_key | 'retail dim_return_reason'.return_reason_key | Active |
| 'retail fact_returns'.sales_key | 'retail fact_sales'.sales_key | Inactive |
| 'retail fact_sales'.customer_key | 'retail dim_customer'.customer_key | Active |
| 'retail fact_sales'.date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_sales'.product_key | 'retail dim_product'.product_key | Active |
| 'retail fact_sales'.store_key | 'retail dim_store'.store_key | Active |
| 'retail fact_store_replenishment'.actual_delivery_date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_store_replenishment'.expected_delivery_date_key | 'retail dim_date'.date_key | Inactive |
| 'retail fact_store_replenishment'.request_date_key | 'retail dim_date'.date_key | Inactive |
| 'retail fact_store_replenishment'.product_key | 'retail dim_product'.product_key | Active |
| 'retail fact_store_replenishment'.store_key | 'retail dim_store'.store_key | Active |
| 'retail fact_store_replenishment'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail fact_warehouse_operations'.date_key | 'retail dim_date'.date_key | Active |
| 'retail fact_warehouse_operations'.warehouse_key | 'retail dim_warehouse'.warehouse_key | Active |
| 'retail bridge_supplier_product'.product_key | 'retail dim_product'.product_key | Active |
| 'retail bridge_supplier_product'.supplier_key | 'retail dim_supplier'.supplier_key | Active |
