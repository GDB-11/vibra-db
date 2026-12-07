-- Datos de demostración: The Strokes, "Is This It".
-- Generado por vibra-cdn-worker/scripts/nuevo-album.py. No es una migración: se ejecuta una vez.
-- Los códigos, "FileKey" y "CoverKey" son fijos para que los archivos de R2 sigan coincidiendo
-- (decisión 018). No los cambies.
--
-- Objetos en "vibra-music":
--   tracks/7c6ab9dc-b23e-486e-84b7-41719452ac30.flac  (Is This It)
--   tracks/1173adf1-8dc9-48a7-acb9-4bcde7b941f9.flac  (The Modern Age)
--   tracks/85b8648f-7c40-4e45-ac4f-d1dfb3a79c3a.flac  (Soma)
--   tracks/d39909d9-bcc1-4a74-bf1e-10cac0f105ad.flac  (Barely Legal)
--   tracks/eb1bf24a-02b0-4069-b434-3176caeb9b00.flac  (Someday)
--   tracks/8a575e6b-3845-4090-8a6f-41edb92db585.flac  (Alone, Together)
--   tracks/40b5faa2-fcd9-4fbe-b941-70db4694db58.flac  (Last Nite)
--   tracks/f8de2327-3121-44f8-a60b-8514eb0acb6e.flac  (Hard To Explain)
--   tracks/91862076-a4db-4764-a193-98bd8b4b5b3d.flac  (New York City Cops)
--   tracks/25d300a7-fcb1-426d-ba2c-6257e35d7f34.flac  (Trying Your Luck)
--   tracks/8cbfab4c-16cb-432a-9fb1-30352ad31c00.flac  (Take It Or Leave It)
-- Portadas (en "vibra-images"): covers/d75fe286-260a-402d-86b8-b8b3604f23ab/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name")
SELECT 'c3cd229f-d49c-490c-80e2-3cad21e8fa6f', 'The Strokes'
WHERE NOT EXISTS (SELECT 1 FROM catalog."Artist" WHERE "Name" = 'The Strokes');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT 'f5dd9199-7fe8-46c1-a6a5-24643032f785', "ArtistId", 'Is This It', DATE '2001-07-30',
       'd75fe286-260a-402d-86b8-b8b3604f23ab', 2490, 'PEN', 'vibra.album.is_this_it'
FROM catalog."Artist"
WHERE "Name" = 'The Strokes';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, t.disc, t.number, t.duration_ms,
       'Ready', 340, 'PEN',
       'vibra.track.is_this_it.' || t.disc || '_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('17dae370-28b0-4a77-8033-6063b8bca8a4'::uuid, 1, 1, 'Is This It', 147700),
    ('a7226970-6dac-4977-aa6d-15e8cd85a4c1'::uuid, 1, 2, 'The Modern Age', 207950),
    ('eb9713f0-61d5-4613-b91e-ad3f2a747b8d'::uuid, 1, 3, 'Soma', 154100),
    ('140466f3-1cf5-4661-b0d0-f3ce8a2da104'::uuid, 1, 4, 'Barely Legal', 234380),
    ('b1d745ea-ec92-4e03-9180-ccb580e527cc'::uuid, 1, 5, 'Someday', 184210),
    ('f45ed340-2060-4279-adbb-cb4539232a3b'::uuid, 1, 6, 'Alone, Together', 188100),
    ('6c977722-44cd-4ebf-a3ed-e36b71973f66'::uuid, 1, 7, 'Last Nite', 195240),
    ('5aa57bb3-cbea-4205-aa6f-d72bcb24dfa6'::uuid, 1, 8, 'Hard To Explain', 224300),
    ('ee1bbffd-180b-48da-a82b-e7540fd5ee4c'::uuid, 1, 9, 'New York City Cops', 211800),
    ('0ddcfb48-c6bc-4d9f-921a-7fb4d985952d'::uuid, 1, 10, 'Trying Your Luck', 204280),
    ('a396ea43-3075-42d4-82ca-8d9ccf2ed6b4'::uuid, 1, 11, 'Take It Or Leave It', 194261)
) AS t(code, disc, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = 'f5dd9199-7fe8-46c1-a6a5-24643032f785';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = 'f5dd9199-7fe8-46c1-a6a5-24643032f785';

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Full', f.file_key, f.size_bytes, f.duration_ms, f.rate, f.depth, f.channels
FROM (VALUES
    ('17dae370-28b0-4a77-8033-6063b8bca8a4'::uuid, '7c6ab9dc-b23e-486e-84b7-41719452ac30'::uuid, 58335926::bigint, 147700, 96000, 24, 2),
    ('a7226970-6dac-4977-aa6d-15e8cd85a4c1'::uuid, '1173adf1-8dc9-48a7-acb9-4bcde7b941f9'::uuid, 76562653::bigint, 207950, 96000, 24, 2),
    ('eb9713f0-61d5-4613-b91e-ad3f2a747b8d'::uuid, '85b8648f-7c40-4e45-ac4f-d1dfb3a79c3a'::uuid, 58322925::bigint, 154100, 96000, 24, 2),
    ('140466f3-1cf5-4661-b0d0-f3ce8a2da104'::uuid, 'd39909d9-bcc1-4a74-bf1e-10cac0f105ad'::uuid, 89622402::bigint, 234380, 96000, 24, 2),
    ('b1d745ea-ec92-4e03-9180-ccb580e527cc'::uuid, 'eb1bf24a-02b0-4069-b434-3176caeb9b00'::uuid, 75760877::bigint, 184210, 96000, 24, 2),
    ('f45ed340-2060-4279-adbb-cb4539232a3b'::uuid, '8a575e6b-3845-4090-8a6f-41edb92db585'::uuid, 73519077::bigint, 188100, 96000, 24, 2),
    ('6c977722-44cd-4ebf-a3ed-e36b71973f66'::uuid, '40b5faa2-fcd9-4fbe-b941-70db4694db58'::uuid, 77132079::bigint, 195240, 96000, 24, 2),
    ('5aa57bb3-cbea-4205-aa6f-d72bcb24dfa6'::uuid, 'f8de2327-3121-44f8-a60b-8514eb0acb6e'::uuid, 85755561::bigint, 224300, 96000, 24, 2),
    ('ee1bbffd-180b-48da-a82b-e7540fd5ee4c'::uuid, '91862076-a4db-4764-a193-98bd8b4b5b3d'::uuid, 82999709::bigint, 211800, 96000, 24, 2),
    ('0ddcfb48-c6bc-4d9f-921a-7fb4d985952d'::uuid, '25d300a7-fcb1-426d-ba2c-6257e35d7f34'::uuid, 76293252::bigint, 204280, 96000, 24, 2),
    ('a396ea43-3075-42d4-82ca-8d9ccf2ed6b4'::uuid, '8cbfab4c-16cb-432a-9fb1-30352ad31c00'::uuid, 79308310::bigint, 194261, 96000, 24, 2)
) AS f(track_code, file_key, size_bytes, duration_ms, rate, depth, channels)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
