-- RetailSmart Analytics | PostgreSQL schema reconstruction
-- Eleven dimensions. Foreign keys are added after all tables exist.

BEGIN;

CREATE TABLE retail."dim_carrier" (
    "carrier_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_carrier_carrier_key_not_null" NOT NULL,
    "carrier_id" character varying(20) CONSTRAINT "dim_carrier_carrier_id_not_null" NOT NULL,
    "carrier_name" character varying(150) CONSTRAINT "dim_carrier_carrier_name_not_null" NOT NULL,
    "carrier_type" character varying(50) CONSTRAINT "dim_carrier_carrier_type_not_null" NOT NULL,
    "headquarters_city" character varying(100),
    "country" character varying(50) DEFAULT 'Canada'::character varying CONSTRAINT "dim_carrier_country_not_null" NOT NULL,
    "has_refrigerated_transport" boolean DEFAULT false CONSTRAINT "dim_carrier_has_refrigerated_transport_not_null" NOT NULL,
    "has_tracking_system" boolean DEFAULT false CONSTRAINT "dim_carrier_has_tracking_system_not_null" NOT NULL,
    "contract_start_date" date,
    "contract_end_date" date,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_carrier_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_category" (
    "category_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_category_category_key_not_null" NOT NULL,
    "category_name" character varying(100) CONSTRAINT "dim_category_category_name_not_null" NOT NULL,
    "category_description" character varying(255)
);

CREATE TABLE retail."dim_customer" (
    "customer_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_customer_customer_key_not_null" NOT NULL,
    "customer_id" character varying(20) CONSTRAINT "dim_customer_customer_id_not_null" NOT NULL,
    "birth_date" date,
    "gender" character varying(30),
    "city" character varying(100),
    "province" character varying(50),
    "postal_prefix" character varying(3),
    "registration_date" date,
    "is_loyalty_member" boolean DEFAULT false CONSTRAINT "dim_customer_is_loyalty_member_not_null" NOT NULL,
    "loyalty_tier" character varying(20),
    "preferred_store_key" integer,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_customer_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_date" (
    "date_key" integer CONSTRAINT "dim_date_date_key_not_null" NOT NULL,
    "full_date" date CONSTRAINT "dim_date_full_date_not_null" NOT NULL,
    "day_of_month" integer CONSTRAINT "dim_date_day_of_month_not_null" NOT NULL,
    "day_of_week" integer CONSTRAINT "dim_date_day_of_week_not_null" NOT NULL,
    "day_name" character varying(10) CONSTRAINT "dim_date_day_name_not_null" NOT NULL,
    "week_of_year" integer CONSTRAINT "dim_date_week_of_year_not_null" NOT NULL,
    "iso_year" integer CONSTRAINT "dim_date_iso_year_not_null" NOT NULL,
    "month_number" integer CONSTRAINT "dim_date_month_number_not_null" NOT NULL,
    "month_name" character varying(15) CONSTRAINT "dim_date_month_name_not_null" NOT NULL,
    "quarter_number" integer CONSTRAINT "dim_date_quarter_number_not_null" NOT NULL,
    "year_number" integer CONSTRAINT "dim_date_year_number_not_null" NOT NULL,
    "is_weekend" boolean CONSTRAINT "dim_date_is_weekend_not_null" NOT NULL,
    "season" character varying(10) CONSTRAINT "dim_date_season_not_null" NOT NULL,
    "is_holiday" boolean,
    "holiday_name" character varying(100)
);

CREATE TABLE retail."dim_inventory_movement_type" (
    "movement_type_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_inventory_movement_type_movement_type_key_not_null" NOT NULL,
    "movement_type_code" character varying(20) CONSTRAINT "dim_inventory_movement_type_movement_type_code_not_null" NOT NULL,
    "movement_type_name" character varying(100) CONSTRAINT "dim_inventory_movement_type_movement_type_name_not_null" NOT NULL,
    "movement_category" character varying(50) CONSTRAINT "dim_inventory_movement_type_movement_category_not_null" NOT NULL,
    "movement_direction" character varying(10) CONSTRAINT "dim_inventory_movement_type_movement_direction_not_null" NOT NULL,
    "quantity_multiplier" integer CONSTRAINT "dim_inventory_movement_type_quantity_multiplier_not_null" NOT NULL,
    "description" character varying(255)
);

CREATE TABLE retail."dim_product" (
    "product_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_product_product_key_not_null" NOT NULL,
    "product_id" character varying(30) CONSTRAINT "dim_product_product_id_not_null" NOT NULL,
    "sku" character varying(50) CONSTRAINT "dim_product_sku_not_null" NOT NULL,
    "product_name" character varying(150) CONSTRAINT "dim_product_product_name_not_null" NOT NULL,
    "category_key" integer CONSTRAINT "dim_product_category_key_not_null" NOT NULL,
    "brand" character varying(100),
    "unit_of_measure" character varying(20) CONSTRAINT "dim_product_unit_of_measure_not_null" NOT NULL,
    "is_perishable" boolean DEFAULT false CONSTRAINT "dim_product_is_perishable_not_null" NOT NULL,
    "shelf_life_days" integer,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_product_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_promotion_reason" (
    "promotion_reason_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_promotion_reason_promotion_reason_key_not_null" NOT NULL,
    "promotion_reason_code" character varying(20) CONSTRAINT "dim_promotion_reason_promotion_reason_code_not_null" NOT NULL,
    "promotion_reason_name" character varying(100) CONSTRAINT "dim_promotion_reason_promotion_reason_name_not_null" NOT NULL,
    "promotion_category" character varying(50) CONSTRAINT "dim_promotion_reason_promotion_category_not_null" NOT NULL,
    "description" character varying(255),
    "is_active" boolean DEFAULT true CONSTRAINT "dim_promotion_reason_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_return_reason" (
    "return_reason_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_return_reason_return_reason_key_not_null" NOT NULL,
    "return_reason_code" character varying(20) CONSTRAINT "dim_return_reason_return_reason_code_not_null" NOT NULL,
    "return_reason_name" character varying(100) CONSTRAINT "dim_return_reason_return_reason_name_not_null" NOT NULL,
    "return_category" character varying(50) CONSTRAINT "dim_return_reason_return_category_not_null" NOT NULL,
    "description" character varying(255),
    "is_active" boolean DEFAULT true CONSTRAINT "dim_return_reason_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_store" (
    "store_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_store_store_key_not_null" NOT NULL,
    "store_id" character varying(20) CONSTRAINT "dim_store_store_id_not_null" NOT NULL,
    "store_name" character varying(100) CONSTRAINT "dim_store_store_name_not_null" NOT NULL,
    "store_type" character varying(50) CONSTRAINT "dim_store_store_type_not_null" NOT NULL,
    "city" character varying(100) CONSTRAINT "dim_store_city_not_null" NOT NULL,
    "province" character varying(50) CONSTRAINT "dim_store_province_not_null" NOT NULL,
    "country" character varying(50) DEFAULT 'Canada'::character varying CONSTRAINT "dim_store_country_not_null" NOT NULL,
    "postal_code" character varying(10),
    "store_size_sqft" integer,
    "opening_date" date,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_store_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_supplier" (
    "supplier_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_supplier_supplier_key_not_null" NOT NULL,
    "supplier_id" character varying(20) CONSTRAINT "dim_supplier_supplier_id_not_null" NOT NULL,
    "supplier_name" character varying(150) CONSTRAINT "dim_supplier_supplier_name_not_null" NOT NULL,
    "supplier_type" character varying(50) CONSTRAINT "dim_supplier_supplier_type_not_null" NOT NULL,
    "city" character varying(100),
    "province" character varying(50),
    "country" character varying(50) CONSTRAINT "dim_supplier_country_not_null" NOT NULL,
    "contact_email" character varying(150),
    "contract_start_date" date,
    "contract_end_date" date,
    "payment_terms_days" integer,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_supplier_is_active_not_null" NOT NULL
);

CREATE TABLE retail."dim_warehouse" (
    "warehouse_key" integer GENERATED ALWAYS AS IDENTITY CONSTRAINT "dim_warehouse_warehouse_key_not_null" NOT NULL,
    "warehouse_id" character varying(20) CONSTRAINT "dim_warehouse_warehouse_id_not_null" NOT NULL,
    "warehouse_name" character varying(100) CONSTRAINT "dim_warehouse_warehouse_name_not_null" NOT NULL,
    "warehouse_type" character varying(50) CONSTRAINT "dim_warehouse_warehouse_type_not_null" NOT NULL,
    "city" character varying(100) CONSTRAINT "dim_warehouse_city_not_null" NOT NULL,
    "province" character varying(50) CONSTRAINT "dim_warehouse_province_not_null" NOT NULL,
    "country" character varying(50) DEFAULT 'Canada'::character varying CONSTRAINT "dim_warehouse_country_not_null" NOT NULL,
    "capacity_sqft" integer,
    "has_cold_storage" boolean DEFAULT false CONSTRAINT "dim_warehouse_has_cold_storage_not_null" NOT NULL,
    "is_active" boolean DEFAULT true CONSTRAINT "dim_warehouse_is_active_not_null" NOT NULL
);

COMMIT;
