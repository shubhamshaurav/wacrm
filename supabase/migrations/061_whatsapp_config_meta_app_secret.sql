-- ============================================================
-- 061_whatsapp_config_meta_app_secret
--
-- Allow each account to store its own Meta App Secret (encrypted
-- at rest with ENCRYPTION_KEY, matching access_token and
-- verify_token). When present on the matched whatsapp_config row,
-- POST /api/whatsapp/webhook verifies x-hub-signature-256 against
-- that account's secret; when NULL, it falls back to the
-- deployment-wide META_APP_SECRET environment variable.
--
-- Idempotent — safe to re-run.
-- ============================================================

ALTER TABLE whatsapp_config
  ADD COLUMN IF NOT EXISTS meta_app_secret TEXT;

COMMENT ON COLUMN whatsapp_config.meta_app_secret IS
  'Optional per-account Meta App Secret (AES-256-GCM encrypted via '
  'ENCRYPTION_KEY). Used by POST /api/whatsapp/webhook to verify '
  'x-hub-signature-256 when an account uses its own Meta App; falls '
  'back to META_APP_SECRET env var when NULL.';
