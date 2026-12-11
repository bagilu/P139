-- P139 P101 Central Analytics Registration
-- Run only by an authorized P101 platform administrator in the shared Supabase project.
-- This is a controlled P101 platform operation, not a P139 migration.
-- Confirm the production origin before running. The verified shared origin is https://bagilu.github.io.

INSERT INTO p101_analytics."TblP101AnalyticsProjects"
    (project_code, canonical_origin, enabled)
VALUES
    ('P139', 'https://bagilu.github.io', true)
ON CONFLICT (project_code)
DO UPDATE SET
    canonical_origin = EXCLUDED.canonical_origin,
    enabled = EXCLUDED.enabled;

