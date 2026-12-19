-- RetailSmart Analytics | PostgreSQL schema reconstruction
-- 42 unique indexes are created by PK/UNIQUE constraints; only 2 additional indexes belong here.

BEGIN;

CREATE INDEX idx_shipment_carrier ON retail.fact_inbound_shipment USING btree (carrier_key);
CREATE INDEX idx_shipment_po ON retail.fact_inbound_shipment USING btree (purchase_order_id);

COMMIT;
