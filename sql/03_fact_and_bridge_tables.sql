-- RetailSmart Analytics | PostgreSQL schema reconstruction
-- Eight fact tables and one supplier-product bridge.

BEGIN;

CREATE TABLE retail."bridge_supplier_product" (
    "supplier_key" integer CONSTRAINT "bridge_supplier_product_supplier_key_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "bridge_supplier_product_product_key_not_null" NOT NULL,
    "minimum_order_quantity" integer CONSTRAINT "bridge_supplier_product_minimum_order_quantity_not_null" NOT NULL,
    "unit_purchase_price" numeric(12,2) CONSTRAINT "bridge_supplier_product_unit_purchase_price_not_null" NOT NULL,
    "volume_discount_pct" numeric(5,2) CONSTRAINT "bridge_supplier_product_volume_discount_pct_not_null" NOT NULL,
    "discounted_purchase_price" numeric(12,2) CONSTRAINT "bridge_supplier_product_discounted_purchase_price_not_null" NOT NULL,
    "lead_time_days" integer CONSTRAINT "bridge_supplier_product_lead_time_days_not_null" NOT NULL,
    "contract_status" character varying(30) CONSTRAINT "bridge_supplier_product_contract_status_not_null" NOT NULL
);

CREATE TABLE retail."fact_inbound_shipment" (
    "shipment_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_inbound_shipment_shipment_key_not_null" NOT NULL,
    "shipment_id" character varying(50) CONSTRAINT "fact_inbound_shipment_shipment_id_not_null" NOT NULL,
    "supplier_key" integer CONSTRAINT "fact_inbound_shipment_supplier_key_not_null" NOT NULL,
    "warehouse_key" integer CONSTRAINT "fact_inbound_shipment_warehouse_key_not_null" NOT NULL,
    "ship_date_key" integer CONSTRAINT "fact_inbound_shipment_ship_date_key_not_null" NOT NULL,
    "planned_departure" timestamp without time zone CONSTRAINT "fact_inbound_shipment_planned_departure_not_null" NOT NULL,
    "actual_departure" timestamp without time zone,
    "planned_arrival" timestamp without time zone CONSTRAINT "fact_inbound_shipment_planned_arrival_not_null" NOT NULL,
    "actual_arrival" timestamp without time zone,
    "pallet_count" integer CONSTRAINT "fact_inbound_shipment_pallet_count_not_null" NOT NULL,
    "planned_shipping_cost" numeric(14,2) CONSTRAINT "fact_inbound_shipment_planned_shipping_cost_not_null" NOT NULL,
    "actual_shipping_cost" numeric(14,2),
    "delay_penalty" numeric(12,2) DEFAULT 0,
    "shipping_cost_variance" numeric(14,2) GENERATED ALWAYS AS ((actual_shipping_cost - planned_shipping_cost)) STORED,
    "delivery_delay_minutes" numeric(12,2) GENERATED ALWAYS AS ((EXTRACT(epoch FROM (actual_arrival - planned_arrival)) / (60)::numeric)) STORED,
    "shipment_status" character varying(20) CONSTRAINT "fact_inbound_shipment_shipment_status_not_null" NOT NULL,
    "carrier_key" integer,
    "purchase_order_id" character varying(30)
);

CREATE TABLE retail."fact_inventory_movement" (
    "inventory_movement_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_inventory_movement_inventory_movement_key_not_null" NOT NULL,
    "movement_id" character varying(50) CONSTRAINT "fact_inventory_movement_movement_id_not_null" NOT NULL,
    "date_key" integer CONSTRAINT "fact_inventory_movement_date_key_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "fact_inventory_movement_product_key_not_null" NOT NULL,
    "store_key" integer,
    "warehouse_key" integer,
    "movement_type_key" integer CONSTRAINT "fact_inventory_movement_movement_type_key_not_null" NOT NULL,
    "movement_timestamp" timestamp without time zone CONSTRAINT "fact_inventory_movement_movement_timestamp_not_null" NOT NULL,
    "quantity_change" integer CONSTRAINT "fact_inventory_movement_quantity_change_not_null" NOT NULL,
    "unit_cost" numeric(12,2) CONSTRAINT "fact_inventory_movement_unit_cost_not_null" NOT NULL,
    "movement_value" numeric(16,2) GENERATED ALWAYS AS (((quantity_change)::numeric * unit_cost)) STORED,
    "reference_id" character varying(50),
    "notes" character varying(255)
);

CREATE TABLE retail."fact_inventory_snapshot" (
    "inventory_snapshot_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_inventory_snapshot_inventory_snapshot_key_not_null" NOT NULL,
    "date_key" integer CONSTRAINT "fact_inventory_snapshot_date_key_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "fact_inventory_snapshot_product_key_not_null" NOT NULL,
    "store_key" integer,
    "warehouse_key" integer,
    "on_hand_quantity" integer CONSTRAINT "fact_inventory_snapshot_on_hand_quantity_not_null" NOT NULL,
    "reserved_quantity" integer DEFAULT 0 CONSTRAINT "fact_inventory_snapshot_reserved_quantity_not_null" NOT NULL,
    "in_transit_quantity" integer DEFAULT 0 CONSTRAINT "fact_inventory_snapshot_in_transit_quantity_not_null" NOT NULL,
    "reorder_point" integer CONSTRAINT "fact_inventory_snapshot_reorder_point_not_null" NOT NULL,
    "safety_stock_quantity" integer CONSTRAINT "fact_inventory_snapshot_safety_stock_quantity_not_null" NOT NULL,
    "unit_cost" numeric(12,2) CONSTRAINT "fact_inventory_snapshot_unit_cost_not_null" NOT NULL,
    "inventory_value" numeric(16,2) GENERATED ALWAYS AS (((on_hand_quantity)::numeric * unit_cost)) STORED,
    "available_quantity" integer GENERATED ALWAYS AS ((on_hand_quantity - reserved_quantity)) STORED
);

CREATE TABLE retail."fact_purchase_order" (
    "purchase_order_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_purchase_order_purchase_order_key_not_null" NOT NULL,
    "purchase_order_id" character varying(50) CONSTRAINT "fact_purchase_order_purchase_order_id_not_null" NOT NULL,
    "line_number" integer CONSTRAINT "fact_purchase_order_line_number_not_null" NOT NULL,
    "supplier_key" integer CONSTRAINT "fact_purchase_order_supplier_key_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "fact_purchase_order_product_key_not_null" NOT NULL,
    "warehouse_key" integer CONSTRAINT "fact_purchase_order_warehouse_key_not_null" NOT NULL,
    "order_date_key" integer CONSTRAINT "fact_purchase_order_order_date_key_not_null" NOT NULL,
    "expected_delivery_date_key" integer CONSTRAINT "fact_purchase_order_expected_delivery_date_key_not_null" NOT NULL,
    "actual_delivery_date_key" integer,
    "ordered_quantity" integer CONSTRAINT "fact_purchase_order_ordered_quantity_not_null" NOT NULL,
    "received_quantity" integer DEFAULT 0 CONSTRAINT "fact_purchase_order_received_quantity_not_null" NOT NULL,
    "unit_purchase_cost" numeric(12,2) CONSTRAINT "fact_purchase_order_unit_purchase_cost_not_null" NOT NULL,
    "order_status" character varying(20) CONSTRAINT "fact_purchase_order_order_status_not_null" NOT NULL,
    "total_order_cost" numeric(16,2) GENERATED ALWAYS AS (((ordered_quantity)::numeric * unit_purchase_cost)) STORED,
    "outstanding_quantity" integer GENERATED ALWAYS AS ((ordered_quantity - received_quantity)) STORED
);

CREATE TABLE retail."fact_returns" (
    "return_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_returns_return_key_not_null" NOT NULL,
    "return_id" character varying(50) CONSTRAINT "fact_returns_return_id_not_null" NOT NULL,
    "line_number" integer CONSTRAINT "fact_returns_line_number_not_null" NOT NULL,
    "sales_key" bigint CONSTRAINT "fact_returns_sales_key_not_null" NOT NULL,
    "date_key" integer CONSTRAINT "fact_returns_date_key_not_null" NOT NULL,
    "return_reason_key" integer CONSTRAINT "fact_returns_return_reason_key_not_null" NOT NULL,
    "return_quantity" integer CONSTRAINT "fact_returns_return_quantity_not_null" NOT NULL,
    "refund_amount" numeric(14,2) CONSTRAINT "fact_returns_refund_amount_not_null" NOT NULL,
    "restocking_cost" numeric(12,2) DEFAULT 0 CONSTRAINT "fact_returns_restocking_cost_not_null" NOT NULL,
    "is_resellable" boolean CONSTRAINT "fact_returns_is_resellable_not_null" NOT NULL
);

CREATE TABLE retail."fact_sales" (
    "sales_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_sales_sales_key_not_null" NOT NULL,
    "transaction_id" character varying(50) CONSTRAINT "fact_sales_transaction_id_not_null" NOT NULL,
    "line_number" integer CONSTRAINT "fact_sales_line_number_not_null" NOT NULL,
    "date_key" integer CONSTRAINT "fact_sales_date_key_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "fact_sales_product_key_not_null" NOT NULL,
    "store_key" integer CONSTRAINT "fact_sales_store_key_not_null" NOT NULL,
    "customer_key" integer,
    "quantity" integer CONSTRAINT "fact_sales_quantity_not_null" NOT NULL,
    "unit_price" numeric(12,2) CONSTRAINT "fact_sales_unit_price_not_null" NOT NULL,
    "unit_cost" numeric(12,2) CONSTRAINT "fact_sales_unit_cost_not_null" NOT NULL,
    "discount_amount" numeric(12,2) DEFAULT 0 CONSTRAINT "fact_sales_discount_amount_not_null" NOT NULL,
    "gross_sales" numeric(14,2) GENERATED ALWAYS AS (((quantity)::numeric * unit_price)) STORED,
    "net_sales" numeric(14,2) GENERATED ALWAYS AS ((((quantity)::numeric * unit_price) - discount_amount)) STORED,
    "total_cost" numeric(14,2) GENERATED ALWAYS AS (((quantity)::numeric * unit_cost)) STORED,
    "gross_profit" numeric(14,2) GENERATED ALWAYS AS ((((quantity)::numeric * (unit_price - unit_cost)) - discount_amount)) STORED
);

CREATE TABLE retail."fact_store_replenishment" (
    "replenishment_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_store_replenishment_replenishment_key_not_null" NOT NULL,
    "replenishment_id" character varying(50) CONSTRAINT "fact_store_replenishment_replenishment_id_not_null" NOT NULL,
    "line_number" integer CONSTRAINT "fact_store_replenishment_line_number_not_null" NOT NULL,
    "product_key" integer CONSTRAINT "fact_store_replenishment_product_key_not_null" NOT NULL,
    "warehouse_key" integer CONSTRAINT "fact_store_replenishment_warehouse_key_not_null" NOT NULL,
    "store_key" integer CONSTRAINT "fact_store_replenishment_store_key_not_null" NOT NULL,
    "request_date_key" integer CONSTRAINT "fact_store_replenishment_request_date_key_not_null" NOT NULL,
    "expected_delivery_date_key" integer CONSTRAINT "fact_store_replenishment_expected_delivery_date_key_not_null" NOT NULL,
    "actual_delivery_date_key" integer,
    "requested_quantity" integer CONSTRAINT "fact_store_replenishment_requested_quantity_not_null" NOT NULL,
    "shipped_quantity" integer DEFAULT 0 CONSTRAINT "fact_store_replenishment_shipped_quantity_not_null" NOT NULL,
    "received_quantity" integer DEFAULT 0 CONSTRAINT "fact_store_replenishment_received_quantity_not_null" NOT NULL,
    "transportation_cost" numeric(14,2) DEFAULT 0,
    "replenishment_status" character varying(20) CONSTRAINT "fact_store_replenishment_replenishment_status_not_null" NOT NULL,
    "outstanding_quantity" integer GENERATED ALWAYS AS ((requested_quantity - received_quantity)) STORED
);

CREATE TABLE retail."fact_warehouse_operations" (
    "operation_key" bigint GENERATED ALWAYS AS IDENTITY CONSTRAINT "fact_warehouse_operations_operation_key_not_null" NOT NULL,
    "shipment_key" bigint CONSTRAINT "fact_warehouse_operations_shipment_key_not_null" NOT NULL,
    "warehouse_key" integer CONSTRAINT "fact_warehouse_operations_warehouse_key_not_null" NOT NULL,
    "date_key" integer CONSTRAINT "fact_warehouse_operations_date_key_not_null" NOT NULL,
    "truck_arrival_time" timestamp without time zone CONSTRAINT "fact_warehouse_operations_truck_arrival_time_not_null" NOT NULL,
    "unloading_start_time" timestamp without time zone,
    "unloading_end_time" timestamp without time zone,
    "putaway_end_time" timestamp without time zone,
    "pallet_count" integer CONSTRAINT "fact_warehouse_operations_pallet_count_not_null" NOT NULL,
    "employee_count" integer CONSTRAINT "fact_warehouse_operations_employee_count_not_null" NOT NULL,
    "forklift_count" integer CONSTRAINT "fact_warehouse_operations_forklift_count_not_null" NOT NULL,
    "planned_processing_minutes" integer CONSTRAINT "fact_warehouse_operations_planned_processing_minutes_not_null" NOT NULL,
    "labor_cost" numeric(14,2) CONSTRAINT "fact_warehouse_operations_labor_cost_not_null" NOT NULL,
    "equipment_cost" numeric(14,2) DEFAULT 0,
    "waiting_minutes" numeric(12,2) GENERATED ALWAYS AS ((EXTRACT(epoch FROM (unloading_start_time - truck_arrival_time)) / (60)::numeric)) STORED,
    "unloading_minutes" numeric(12,2) GENERATED ALWAYS AS ((EXTRACT(epoch FROM (unloading_end_time - unloading_start_time)) / (60)::numeric)) STORED,
    "putaway_minutes" numeric(12,2) GENERATED ALWAYS AS ((EXTRACT(epoch FROM (putaway_end_time - unloading_end_time)) / (60)::numeric)) STORED,
    "total_processing_minutes" numeric(12,2) GENERATED ALWAYS AS ((EXTRACT(epoch FROM (putaway_end_time - truck_arrival_time)) / (60)::numeric)) STORED,
    "total_operation_cost" numeric(14,2) GENERATED ALWAYS AS ((labor_cost + equipment_cost)) STORED
);

COMMIT;
