-- Datos de demostración: The Beatles, "Magical Mystery Tour".
-- Generado por vibra-cdn-worker/scripts/nuevo-album.py. No es una migración: se ejecuta una vez.
-- Los códigos, "FileKey" y "CoverKey" son fijos para que los archivos de R2 sigan coincidiendo
-- (decisión 018). No los cambies.
--
-- Objetos en "vibra-music":
--   tracks/16f51975-65ff-42e2-a6be-11384968131e.flac  (Magical Mystery Tour)
--   tracks/f4d766f9-15c5-4beb-9d3c-f5a125e46b12.flac  (The Fool On The Hill)
--   tracks/108d49ce-dd14-4cb9-a29c-e51ce37f5ba9.flac  (Flying)
--   tracks/75840654-76cd-4f6e-a467-1f525e6a29a1.flac  (Blue Jay Way)
--   tracks/2aac4da4-364c-42a5-a32c-104ebe347d9d.flac  (Your Mother Should Know)
--   tracks/af90ed4d-4bf6-46d4-aafb-912e41ac0938.flac  (I Am The Walrus)
--   tracks/7972bb5f-6ae8-4e75-902a-d0efe4aca3a7.flac  (Hello Goodbye)
--   tracks/ae92e207-c4f2-4c4e-9ece-29fd36337ecd.flac  (Strawberry Fields Forever)
--   tracks/3ba63faa-fd0e-4c25-8e82-e5c992a6d6f2.flac  (Penny Lane)
--   tracks/719d1fe5-4881-4f08-8e42-ce0b937be730.flac  (Baby You're A Rich Man)
--   tracks/1e2fd38f-de23-4678-b880-02c34f9f7459.flac  (All You Need Is Love)
-- Portadas (en "vibra-images"): covers/1825411f-46b1-46c1-9875-b323a8847eeb/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name")
SELECT '92ab5873-ab4f-444d-89d3-4bac4b035adf', 'The Beatles'
WHERE NOT EXISTS (SELECT 1 FROM catalog."Artist" WHERE "Name" = 'The Beatles');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT '65d44bd3-e985-4a59-b52c-bb5fd1fa04f9', "ArtistId", 'Magical Mystery Tour', DATE '1967-11-27',
       '1825411f-46b1-46c1-9875-b323a8847eeb', 2490, 'PEN', 'vibra.album.magical_mystery_tour'
FROM catalog."Artist"
WHERE "Name" = 'The Beatles';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, t.disc, t.number, t.duration_ms,
       'Ready', 340, 'PEN',
       'vibra.track.magical_mystery_tour.' || t.disc || '_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('4c0659ac-960d-449d-bf0a-0a0419724d2a'::uuid, 1, 1, 'Magical Mystery Tour', 171179),
    ('5a72ea70-6555-4730-a285-806fcdfce59a'::uuid, 1, 2, 'The Fool On The Hill', 180314),
    ('47acf2e8-e5b6-4abb-abbd-410182b4a1ca'::uuid, 1, 3, 'Flying', 137808),
    ('c2323081-92d5-4d7d-93e9-b3d55ecd8639'::uuid, 1, 4, 'Blue Jay Way', 235451),
    ('14d44776-9993-4b90-8703-837ecff378f1'::uuid, 1, 5, 'Your Mother Should Know', 149387),
    ('46f8ce12-784e-45bf-adf1-2e7c34507b1f'::uuid, 1, 6, 'I Am The Walrus', 276103),
    ('20891663-f688-4241-a260-e4cbde2a1126'::uuid, 1, 7, 'Hello Goodbye', 206959),
    ('f9ffd54a-dee0-4586-8d91-a6029ae12fe9'::uuid, 1, 8, 'Strawberry Fields Forever', 244435),
    ('e2111c58-ca90-4fd3-be7d-308ec390918e'::uuid, 1, 9, 'Penny Lane', 179193),
    ('ccca7e4a-85c4-4af8-a291-3009fd5515c1'::uuid, 1, 10, 'Baby You''re A Rich Man', 179594),
    ('dc75fc80-22ad-4971-baf0-198f369e0b1d'::uuid, 1, 11, 'All You Need Is Love', 223294)
) AS t(code, disc, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = '65d44bd3-e985-4a59-b52c-bb5fd1fa04f9';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = '65d44bd3-e985-4a59-b52c-bb5fd1fa04f9';

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Full', f.file_key, f.size_bytes, f.duration_ms, f.rate, f.depth, f.channels
FROM (VALUES
    ('4c0659ac-960d-449d-bf0a-0a0419724d2a'::uuid, '16f51975-65ff-42e2-a6be-11384968131e'::uuid, 34836653::bigint, 171179, 44100, 24, 2),
    ('5a72ea70-6555-4730-a285-806fcdfce59a'::uuid, 'f4d766f9-15c5-4beb-9d3c-f5a125e46b12'::uuid, 34410186::bigint, 180314, 44100, 24, 2),
    ('47acf2e8-e5b6-4abb-abbd-410182b4a1ca'::uuid, '108d49ce-dd14-4cb9-a29c-e51ce37f5ba9'::uuid, 25025685::bigint, 137808, 44100, 24, 2),
    ('c2323081-92d5-4d7d-93e9-b3d55ecd8639'::uuid, '75840654-76cd-4f6e-a467-1f525e6a29a1'::uuid, 45902505::bigint, 235451, 44100, 24, 2),
    ('14d44776-9993-4b90-8703-837ecff378f1'::uuid, '2aac4da4-364c-42a5-a32c-104ebe347d9d'::uuid, 29005739::bigint, 149387, 44100, 24, 2),
    ('46f8ce12-784e-45bf-adf1-2e7c34507b1f'::uuid, 'af90ed4d-4bf6-46d4-aafb-912e41ac0938'::uuid, 54974647::bigint, 276103, 44100, 24, 2),
    ('20891663-f688-4241-a260-e4cbde2a1126'::uuid, '7972bb5f-6ae8-4e75-902a-d0efe4aca3a7'::uuid, 40729103::bigint, 206959, 44100, 24, 2),
    ('f9ffd54a-dee0-4586-8d91-a6029ae12fe9'::uuid, 'ae92e207-c4f2-4c4e-9ece-29fd36337ecd'::uuid, 45486466::bigint, 244435, 44100, 24, 2),
    ('e2111c58-ca90-4fd3-be7d-308ec390918e'::uuid, '3ba63faa-fd0e-4c25-8e82-e5c992a6d6f2'::uuid, 32706520::bigint, 179193, 44100, 24, 2),
    ('ccca7e4a-85c4-4af8-a291-3009fd5515c1'::uuid, '719d1fe5-4881-4f08-8e42-ce0b937be730'::uuid, 34960585::bigint, 179594, 44100, 24, 2),
    ('dc75fc80-22ad-4971-baf0-198f369e0b1d'::uuid, '1e2fd38f-de23-4678-b880-02c34f9f7459'::uuid, 42023603::bigint, 223294, 44100, 24, 2)
) AS f(track_code, file_key, size_bytes, duration_ms, rate, depth, channels)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
