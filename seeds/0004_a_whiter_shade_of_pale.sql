-- Datos de demostración: Procol Harum, "A Whiter Shade Of Pale".
-- Generado por vibra-cdn-worker/scripts/nuevo-album.py. No es una migración: se ejecuta una vez.
-- Los códigos, "FileKey" y "CoverKey" son fijos para que los archivos de R2 sigan coincidiendo
-- (decisión 018). No los cambies.
--
-- Objetos en "vibra-music":
--   tracks/27700dea-f16f-4331-99dd-7f1da1bcfab8.flac  (A Whiter Shade Of Pale)
-- Portadas (en "vibra-images"): covers/93d474f1-397a-476e-8b0c-bab5dbb5da3e/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name")
SELECT 'fc70dcfc-bf75-4c18-b45e-0c0f7af023f6', 'Procol Harum'
WHERE NOT EXISTS (SELECT 1 FROM catalog."Artist" WHERE "Name" = 'Procol Harum');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT '738c8f74-e129-412b-a346-16d15629cc1a', "ArtistId", 'A Whiter Shade Of Pale', DATE '1967-05-12',
       '93d474f1-397a-476e-8b0c-bab5dbb5da3e', 2490, 'PEN', 'vibra.album.a_whiter_shade_of_pale'
FROM catalog."Artist"
WHERE "Name" = 'Procol Harum';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, t.disc, t.number, t.duration_ms,
       'Ready', 340, 'PEN',
       'vibra.track.a_whiter_shade_of_pale.' || t.disc || '_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('ac6f4e27-a2b9-4172-82b5-07a0aba023dc'::uuid, 1, 1, 'A Whiter Shade Of Pale', 247760)
) AS t(code, disc, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = '738c8f74-e129-412b-a346-16d15629cc1a';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = '738c8f74-e129-412b-a346-16d15629cc1a';

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Full', f.file_key, f.size_bytes, f.duration_ms, f.rate, f.depth, f.channels
FROM (VALUES
    ('ac6f4e27-a2b9-4172-82b5-07a0aba023dc'::uuid, '27700dea-f16f-4331-99dd-7f1da1bcfab8'::uuid, 27316369::bigint, 247760, 44100, 16, 2)
) AS f(track_code, file_key, size_bytes, duration_ms, rate, depth, channels)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
