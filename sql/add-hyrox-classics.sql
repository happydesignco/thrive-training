-- 2026-12-03: restore the original 25 HYROX workouts (page-template-hyrox.php) as category 'classic'.
-- Applied via the Supabase MCP; rows come from scripts/hyrox-classics.json (legacy_id hyrox-01..25).
alter table workouts drop constraint workouts_category_check;
alter table workouts add constraint workouts_category_check
  check (category in ('conditioning', 'metcon', 'accessory', 'classic'));
-- Undo: delete from workouts where legacy_id like 'hyrox-%'; then restore the three-value check.
