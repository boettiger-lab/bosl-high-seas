-- High seas part of a drawn or uploaded area. {{SHAPE}} is the whole area (h0, h8, h10);
-- {{CELLS}} its res-8 cells in the IHO high seas, which every pillar scores.
-- area_km2 = the high seas part; site_km2 = the whole area; high_seas_share = their ratio,
-- both measured on H3 res-8 cells, as an EBSA's high seas share is.
WITH whole AS (SELECT SUM(h3_cell_area(h8::UBIGINT, 'km^2')) AS km2 FROM (SELECT DISTINCT h8 FROM ({{SHAPE}}))),
hs AS (SELECT SUM(h3_cell_area(h8::UBIGINT, 'km^2')) AS km2 FROM (SELECT DISTINCT h8 FROM ({{CELLS}})))
SELECT '__area' AS id, COALESCE(hs.km2, 0) AS area_km2, whole.km2 AS site_km2,
       COALESCE(hs.km2, 0) / whole.km2 AS high_seas_share
FROM whole, hs
