-- sdkwork:migration
-- id: 0002_customerservice_reference_indexes
-- engine: postgres
-- module: customerservice
-- purpose: Add leading supporting indexes for reference/foreign-key columns
--   and tenant-leading indexes for tenant-scoped tables without one
--   (DATABASE_SPEC.md sections 10.1 and 10.2, DB180).
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (concurrent builds; does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 60min
--
-- Run each statement outside a transaction (CREATE INDEX CONCURRENTLY is
-- rejected inside one). An interrupted build may leave an invalid index; drop
-- that exact invalid index and rerun.

SET lock_timeout = '5s';
SET statement_timeout = '60min';

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_ticket_message_tenant_scope
    ON communication_cs_ticket_message (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_ticket_attachment_tenant_scope
    ON communication_cs_ticket_attachment (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_channel_account_credential_tenant_scope
    ON communication_cs_channel_account_credential (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_channel_account_runtime_tenant_scope
    ON communication_cs_channel_account_runtime (tenant_id, id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_channel_conversation_account_id
    ON communication_cs_channel_conversation (account_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_channel_conversation_ticket_id
    ON communication_cs_channel_conversation (ticket_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_channel_message_ticket_message_id
    ON communication_cs_channel_message (ticket_message_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_auto_reply_rule_account_id
    ON communication_cs_auto_reply_rule (account_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_delivery_block_rule_account_id
    ON communication_cs_delivery_block_rule (account_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_plugin_goofish_order_account_id
    ON communication_cs_plugin_goofish_order (account_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_plugin_goofish_order_conversation_id
    ON communication_cs_plugin_goofish_order (conversation_id);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_communication_cs_plugin_goofish_fulfillment_card_account_id
    ON communication_cs_plugin_goofish_fulfillment_card (account_id);
