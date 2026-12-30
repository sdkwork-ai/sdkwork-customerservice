-- sdkwork:migration
-- id: 0003_customerservice_retire_unused_plugin_tables
-- engine: postgres
-- module: customerservice
-- purpose: Retire two never-written plugin tables:
--   communication_cs_plugin_event_log (plugin diagnostics use structured
--   tracing) and communication_cs_plugin_goofish_fulfillment_card (the Goofish
--   runtime only uses the order overlay table).
-- reversible: false
-- rollback: forward-fix
-- transactional: true
-- lock: exclusive
-- lock_timeout: 2s
-- statement_timeout: 30s

BEGIN;

DROP TABLE IF EXISTS communication_cs_plugin_event_log;
DROP TABLE IF EXISTS communication_cs_plugin_goofish_fulfillment_card;

COMMIT;
