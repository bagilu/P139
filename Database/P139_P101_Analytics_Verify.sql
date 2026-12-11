-- Read-only verification. Run in the shared project after the P101 administrator registers P139.
SELECT project_code, canonical_origin, enabled
FROM p101_analytics."TblP101AnalyticsProjects"
WHERE project_code = 'P139';

