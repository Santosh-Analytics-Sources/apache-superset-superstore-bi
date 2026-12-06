-- ============================================================================
-- 04_superstore_geo_virtual_dataset.sql
-- Exact SQL saved in Apache Superset SQL Lab as Virtual Dataset:
--   Database: Company DB
--   Schema:   sales_schema
--   Dataset:  Superstore_Geo
--
-- Purpose:
--   Enriches sales_schema."Orders" (all 59 US states/DC & Canadian provinces)
--   with physical coordinate & footprint columns required by Apache Superset's
--   deck.gl 3D visualizations (deck.gl Arc, deck.gl 3D Hexagon, deck.gl Grid,
--   deck.gl Polygon, and deck.gl Multiple Layers):
--     1. state_lat, state_lon        -> State/Province geographic centroid
--     2. hub_lat, hub_lon            -> Regional fulfillment hub coordinates
--                                       (West=LA, Central=Chicago, East=NYC, South=Atlanta)
--     3. state_square_json           -> Closed GeoJSON-ring square footprint around
--                                       each centroid for uncapped 3D Polygon towers
-- ============================================================================

WITH state_coords(state_name, state_lat, state_lon) AS (
    VALUES
        -- 48 Contiguous US States + District of Columbia (49)
        ('Alabama', 32.8067, -86.7911),
        ('Arizona', 33.7298, -111.4312),
        ('Arkansas', 34.9697, -92.3731),
        ('California', 36.1162, -119.6816),
        ('Colorado', 39.0598, -105.3111),
        ('Connecticut', 41.5978, -72.7554),
        ('Delaware', 39.3185, -75.5071),
        ('District of Columbia', 38.9072, -77.0369),
        ('Florida', 27.7663, -81.6868),
        ('Georgia', 33.0406, -83.6431),
        ('Idaho', 44.2405, -114.4788),
        ('Illinois', 40.3495, -88.9861),
        ('Indiana', 39.8494, -86.2583),
        ('Iowa', 42.0115, -93.2105),
        ('Kansas', 38.5266, -96.7265),
        ('Kentucky', 37.6681, -84.6701),
        ('Louisiana', 31.1695, -91.8678),
        ('Maine', 44.6939, -69.3819),
        ('Maryland', 39.0639, -76.8021),
        ('Massachusetts', 42.2302, -71.5301),
        ('Michigan', 43.3266, -84.5361),
        ('Minnesota', 45.6945, -93.9002),
        ('Mississippi', 32.7416, -89.6787),
        ('Missouri', 38.4561, -92.2884),
        ('Montana', 46.9219, -110.4544),
        ('Nebraska', 41.1254, -98.2681),
        ('Nevada', 38.3135, -117.0554),
        ('New Hampshire', 43.4525, -71.5639),
        ('New Jersey', 40.2989, -74.5210),
        ('New Mexico', 34.8405, -106.2485),
        ('New York', 42.1657, -74.9481),
        ('North Carolina', 35.6301, -79.8064),
        ('North Dakota', 47.5289, -99.7840),
        ('Ohio', 40.3888, -82.7649),
        ('Oklahoma', 35.5653, -96.9289),
        ('Oregon', 44.5720, -122.0709),
        ('Pennsylvania', 40.5908, -77.2098),
        ('Rhode Island', 41.6809, -71.5118),
        ('South Carolina', 33.8569, -80.9450),
        ('South Dakota', 44.2998, -99.4388),
        ('Tennessee', 35.7478, -86.6923),
        ('Texas', 31.0545, -97.5635),
        ('Utah', 40.1500, -111.8624),
        ('Vermont', 44.0459, -72.7107),
        ('Virginia', 37.7693, -78.1690),
        ('Washington', 47.4009, -121.4905),
        ('West Virginia', 38.4912, -80.9545),
        ('Wisconsin', 44.2685, -89.6165),
        ('Wyoming', 42.7560, -107.3025),
        -- 10 Canadian Provinces (10)
        ('Alberta', 53.9333, -116.5765),
        ('British Columbia', 53.7267, -127.6476),
        ('Manitoba', 53.7609, -98.8139),
        ('New Brunswick', 46.5653, -66.4619),
        ('Newfoundland and Labrador', 53.1355, -57.6604),
        ('Nova Scotia', 44.6820, -63.7443),
        ('Ontario', 50.0000, -85.0000),
        ('Prince Edward Island', 46.5107, -63.4168),
        ('Quebec', 52.9399, -73.5491),
        ('Saskatchewan', 52.9399, -106.4509)
)
SELECT
    o.*,
    sc.state_lat,
    sc.state_lon,
    CASE o."Region"
        WHEN 'West'    THEN 34.0522
        WHEN 'Central' THEN 41.8781
        WHEN 'East'    THEN 40.7128
        WHEN 'South'   THEN 33.7490
        ELSE 41.8781
    END AS hub_lat,
    CASE o."Region"
        WHEN 'West'    THEN -118.2437
        WHEN 'Central' THEN -87.6298
        WHEN 'East'    THEN -74.0060
        WHEN 'South'   THEN -84.3880
        ELSE -87.6298
    END AS hub_lon,
    CONCAT(
        '[[', sc.state_lon - 0.45, ',', sc.state_lat - 0.35, '],',
        '[',  sc.state_lon + 0.45, ',', sc.state_lat - 0.35, '],',
        '[',  sc.state_lon + 0.45, ',', sc.state_lat + 0.35, '],',
        '[',  sc.state_lon - 0.45, ',', sc.state_lat + 0.35, '],',
        '[',  sc.state_lon - 0.45, ',', sc.state_lat - 0.35, ']]'
    ) AS state_square_json
FROM sales_schema."Orders" o
JOIN state_coords sc
    ON o."State/Province" = sc.state_name;
