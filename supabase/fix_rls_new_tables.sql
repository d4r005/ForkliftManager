-- =====================================================
-- FIX: RLS bloqueando tablas creadas después de migration.sql
-- Fecha: 2026-11-19
-- Las migraciones maintenance_migration.sql y
-- checklist_corrections_migration.sql crearon sus tablas
-- pero no les desactivaron RLS, así que cualquier insert
-- desde la app (rol anon) falla con:
--   "new row violates row-level security policy for table ..."
-- Esto rompía: registrar mantenimientos e INS corregidos.
-- El resto del proyecto usa auth propia, sin Supabase Auth,
-- por lo que RLS se mantiene desactivado (igual que en
-- migration.sql y fix_audit_log_rls.sql).
-- Ejecutar en el SQL Editor de Supabase. Es idempotente.
-- =====================================================

ALTER TABLE maintenance_records DISABLE ROW LEVEL SECURITY;
ALTER TABLE checklist_corrections DISABLE ROW LEVEL SECURITY;
