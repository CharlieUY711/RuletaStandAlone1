-- ══════════════════════════════════════════════════════
-- HWA Casino — Migración: Bonos en códigos VIP
-- Ejecutar en Supabase → SQL Editor
-- ══════════════════════════════════════════════════════

-- 1. Agregar columnas de bono a la tabla invites
ALTER TABLE invites
  ADD COLUMN IF NOT EXISTS bonus_type       TEXT    DEFAULT 'none',
  ADD COLUMN IF NOT EXISTS bonus_multiplier INTEGER DEFAULT 0,
  ADD COLUMN IF NOT EXISTS bonus_chips      INTEGER DEFAULT 0,
  ADD COLUMN IF NOT EXISTS bonus_label      TEXT    DEFAULT NULL;

-- bonus_type puede ser:
--   'none'       → sin bono
--   'deposit_x'  → multiplicador del primer depósito (bonus_multiplier = 2, 3, 4...)
--   'free_chips' → chips gratis al registrarse (bonus_chips = cantidad)

-- 2. Ejemplos de códigos con bono (opcional — podés crearlos desde el admin)
-- INSERT INTO invites (code, used, bonus_type, bonus_multiplier, bonus_label)
-- VALUES ('VIP-TEST-GOLD-4X', false, 'deposit_x', 4, '4× tu primer depósito');

-- INSERT INTO invites (code, used, bonus_type, bonus_chips, bonus_label)
-- VALUES ('VIP-FREE-CHIP-500', false, 'free_chips', 500, '500 chips gratis al registrarte');

-- 3. Verificar estructura
SELECT column_name, data_type, column_default
FROM information_schema.columns
WHERE table_name = 'invites'
ORDER BY ordinal_position;
