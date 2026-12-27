#!/usr/bin/env node
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const baseline = readFileSync(path.join(ROOT, 'database/ddl/baseline/postgres/0001_customerservice_baseline.sql'), 'utf8');
const up = readFileSync(path.join(ROOT, 'database/migrations/postgres/0002_customerservice_reference_indexes.up.sql'), 'utf8');
const down = readFileSync(path.join(ROOT, 'database/migrations/postgres/0002_customerservice_reference_indexes.down.sql'), 'utf8');
const expected = ["idx_communication_cs_ticket_message_tenant_scope","idx_communication_cs_ticket_attachment_tenant_scope","idx_communication_cs_channel_account_credential_tenant_scope","idx_communication_cs_channel_account_runtime_tenant_scope","idx_communication_cs_channel_conversation_account_id","idx_communication_cs_channel_conversation_ticket_id","idx_communication_cs_channel_message_ticket_message_id","idx_communication_cs_auto_reply_rule_account_id","idx_communication_cs_delivery_block_rule_account_id","idx_communication_cs_plugin_goofish_order_account_id","idx_communication_cs_plugin_goofish_order_conversation_id","idx_communication_cs_plugin_goofish_fulfillment_card_account_id"];
for (const name of expected) {
  assert.ok(name.length <= 63, `index name too long: ${name}`);
  assert.ok(baseline.includes(`CREATE INDEX IF NOT EXISTS ${name}`), `baseline missing ${name}`);
  assert.ok(up.includes(`CREATE INDEX CONCURRENTLY IF NOT EXISTS ${name}`), `up missing ${name}`);
  assert.ok(down.includes(`DROP INDEX CONCURRENTLY IF EXISTS ${name}`), `down missing ${name}`);
}
process.stdout.write('customerservice-reference-indexes.contract.test.mjs passed (' + expected.length + ' indexes)\n');
