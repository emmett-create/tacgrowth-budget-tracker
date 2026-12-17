-- Run this in Supabase → SQL Editor (same project as the other trackers).
--
-- Adds 'December' to the allowed `month` values, same pattern as
-- ADD_NOVEMBER_MONTH.sql did (Lauren Enslin, Slack 2026-12-17: "would you
-- mind setting the TAC budget to 35,000 for December?").

ALTER TABLE tacgrowth_budget_entries DROP CONSTRAINT IF EXISTS tacgrowth_budget_entries_month_check;
ALTER TABLE tacgrowth_budget_entries ADD CONSTRAINT tacgrowth_budget_entries_month_check
  CHECK (month IN ('September', 'October', 'November', 'December'));
