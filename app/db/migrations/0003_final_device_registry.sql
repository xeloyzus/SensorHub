-- Apply the final AM103 placements once, preserving device IDs and readings.
INSERT INTO devices (eui, building_id, type, label, room)
SELECT s.eui, b.id, 'am103', s.label, s.room
FROM (VALUES
    ('24e124725f514441', 'kjolv-egelands-hus', 'AM103-KEH-A101', 'A101'),
    ('24e124725f519422', 'kjolv-egelands-hus', 'AM103-KEH-E101', 'E101'),
    ('24e124725f514020', 'kjolv-egelands-hus', 'AM103-KEH-C160', 'C160'),
    ('24e124725f517900', 'sis', 'AM103-SiS-Styrkesal', 'Styrkesal'),
    ('24e124725f517844', 'sis', 'AM103-SiS-Functional-Fitness', 'Functional Fitness'),
    ('24e124725f512512', 'kjolv-egelands-hus', 'AM103-KEH-Biblioteket', 'Biblioteket'),
    ('24e124725f517383', 'arne-rettedals-hus', 'AM103-ARH-Q120', 'Q120'),
    ('24e124725f518499', 'arne-rettedals-hus', 'AM103-ARH-G101', 'G101'),
    ('24e124725f512668', 'kjolv-egelands-hus', 'AM103-KEH-A202', 'A202'),
    ('24e124725f518129', 'kjolv-egelands-hus', 'AM103-KEH-E164', 'E164'),
    ('24e124725f516684', 'kjolv-egelands-hus', 'AM103-KEH-E162', 'E162'),
    ('24e124725f515337', 'sis', 'AM103-SiS-Gruppetimesal', 'Gruppetimesal')
) AS s(eui, building_slug, label, room)
JOIN buildings b ON b.slug = s.building_slug
ON CONFLICT (eui) DO UPDATE SET
    building_id = EXCLUDED.building_id,
    label = EXCLUDED.label,
    room = EXCLUDED.room;
