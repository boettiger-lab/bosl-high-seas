-- High seas part, one EBSA (the selected unit, {{ID}}). This is jurisdiction-all.sql filtered
-- to one unit, so its numbers are identical to the all-units rows for that unit.
SELECT * EXCLUDE (id) FROM (
-- High seas part, all EBSAs. One row per site in ebsa-2023-high-seas: the 73 EBSAs that reach
-- the high seas, each clipped to the IHO high seas polygon.
-- area_km2 = ellipsoidal area of the clipped part; site_km2 = the whole site's equal-area
-- (Mollweide) area; high_seas_share = share of the whole site in the high seas (H3 res-8).
SELECT GLOBAL_ID AS id, area_km2, AREA_MW_KM AS site_km2, high_seas_share
FROM read_parquet('s3://public-high-seas/ebsa-2023-high-seas.parquet')
ORDER BY id
) WHERE id = '{{ID}}'
