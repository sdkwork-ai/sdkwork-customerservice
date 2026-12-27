-- sdkwork:migration
-- id: 0002_customerservice_reference_indexes
-- engine: postgres
-- module: customerservice
-- purpose: Revert the reference/tenant supporting indexes.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min

SET lock_timeout = '5s';
SET statement_timeout = '60min';

DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_ticket_message_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_ticket_attachment_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_channel_account_credential_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_channel_account_runtime_tenant_scope;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_channel_conversation_account_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_channel_conversation_ticket_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_channel_message_ticket_message_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_auto_reply_rule_account_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_delivery_block_rule_account_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_plugin_goofish_order_account_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_plugin_goofish_order_conversation_id;
DROP INDEX CONCURRENTLY IF EXISTS idx_communication_cs_plugin_goofish_fulfillment_card_account_id;
