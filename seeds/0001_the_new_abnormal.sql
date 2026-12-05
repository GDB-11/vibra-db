-- Datos de demostración: The Strokes, "The New Abnormal" (2020).
-- No es una migración. Se ejecuta una vez, después de las migraciones; falla si ya se cargó.
-- Los códigos, "FileKey" y "CoverKey" son fijos para que los archivos de R2 sigan
-- coincidiendo tras recrear la base (decisión 018). No los cambies.
--
-- Los metadatos técnicos salen de ffprobe. Precios de demostración en soles (PEN):
-- pista S/ 3.40 y álbum S/ 24.90 (la pista equivale a unos USD 0.99, noviembre de 2026; el álbum
-- cuesta menos que sus 9 pistas por separado, S/ 30.60).
-- Los "StoreProductId" deben coincidir con los de Vibra.storekit.
--
-- Las pistas quedan en 'Ready': antes de reproducirlas, sube a "vibra-music":
--   1. tracks/f9fd4421-9c72-4cb6-9363-91bbcc64500c.flac  (The Adults Are Talking)
--   2. tracks/8c7d9b96-a576-4572-bd5c-24988a2ece40.flac  (Selfless)
--   3. tracks/1742fcce-c60d-4e77-9d4f-c59fcd196cba.flac  (Brooklyn Bridge to Chorus)
--   4. tracks/39598633-e1b9-4139-8f0c-eebbc0481d50.flac  (Bad Decisions)
--   5. tracks/e2e9ec24-1b0d-4e1a-a78e-1c52edf45f6e.flac  (Eternal Summer)
--   6. tracks/d119126a-1c77-4252-8fa6-0efd43f33c48.flac  (At The Door)
--   7. tracks/fb96ca11-b608-4ba8-ae49-32a60d6f3d12.flac  (Why Are Sundays So Depressing)
--   8. tracks/695c4613-322a-410d-be55-35aa624b6747.flac  (Not The Same Anymore)
--   9. tracks/0c963cc4-df6c-4c71-a799-ec35621f0edb.flac  (Ode To The Mets)
-- Portadas (en "vibra-images"): covers/a99bb76d-6261-4bbc-8a62-5c4c01bd0a5d/{width}.jpg
--
-- Las filas "AudioFile" de las vistas previas de 30 s van en una semilla aparte (*_previews.sql).

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name")
VALUES ('d49ed79a-9ba6-4430-a33f-a88003f5adc4', 'The Strokes');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT 'b1a8e2a9-4f8c-4fcf-b905-35cbd1e152dc', "ArtistId", 'The New Abnormal', DATE '2020-04-10',
       'a99bb76d-6261-4bbc-8a62-5c4c01bd0a5d', 2490, 'PEN', 'vibra.album.the_new_abnormal'
FROM catalog."Artist"
WHERE "ArtistCode" = 'd49ed79a-9ba6-4430-a33f-a88003f5adc4';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, 1, t.number, t.duration_ms,
       'Ready', 340, 'PEN', 'vibra.track.the_new_abnormal.' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('031a1b01-5b10-438b-8d97-b31e688820c3'::uuid, 1, 'The Adults Are Talking', 309053),
    ('82ea4b14-161b-43fc-a92f-0cbc2286a11b'::uuid, 2, 'Selfless', 222093),
    ('9f3d0a73-a9e6-4c71-9ec1-4dab71a69925'::uuid, 3, 'Brooklyn Bridge to Chorus', 235947),
    ('4080175a-2465-453a-96b4-356494b961e0'::uuid, 4, 'Bad Decisions', 293360),
    ('568c20fa-9167-47d9-9fe5-1a21e4d84a49'::uuid, 5, 'Eternal Summer', 375320),
    ('ac706610-3100-4fb1-88d5-d2d2b69e8480'::uuid, 6, 'At The Door', 310373),
    ('eb71ed47-e004-4cc0-9971-7d2d45758677'::uuid, 7, 'Why Are Sundays So Depressing', 275667),
    ('4bacdf87-8872-427d-84fa-d7db8b30e1bd'::uuid, 8, 'Not The Same Anymore', 337333),
    ('464b67f0-9796-4549-94f4-8ee4b4d3e41d'::uuid, 9, 'Ode To The Mets', 351787)
) AS t(code, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = 'b1a8e2a9-4f8c-4fcf-b905-35cbd1e152dc';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = 'b1a8e2a9-4f8c-4fcf-b905-35cbd1e152dc';

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Full', f.file_key, f.size_bytes, f.duration_ms, 44100, 16, 2
FROM (VALUES
    ('031a1b01-5b10-438b-8d97-b31e688820c3'::uuid, 'f9fd4421-9c72-4cb6-9363-91bbcc64500c'::uuid, 36973319::bigint, 309053),
    ('82ea4b14-161b-43fc-a92f-0cbc2286a11b'::uuid, '8c7d9b96-a576-4572-bd5c-24988a2ece40'::uuid, 25705884::bigint, 222093),
    ('9f3d0a73-a9e6-4c71-9ec1-4dab71a69925'::uuid, '1742fcce-c60d-4e77-9d4f-c59fcd196cba'::uuid, 31457424::bigint, 235947),
    ('4080175a-2465-453a-96b4-356494b961e0'::uuid, '39598633-e1b9-4139-8f0c-eebbc0481d50'::uuid, 37523668::bigint, 293360),
    ('568c20fa-9167-47d9-9fe5-1a21e4d84a49'::uuid, 'e2e9ec24-1b0d-4e1a-a78e-1c52edf45f6e'::uuid, 46094656::bigint, 375320),
    ('ac706610-3100-4fb1-88d5-d2d2b69e8480'::uuid, 'd119126a-1c77-4252-8fa6-0efd43f33c48'::uuid, 30422535::bigint, 310373),
    ('eb71ed47-e004-4cc0-9971-7d2d45758677'::uuid, 'fb96ca11-b608-4ba8-ae49-32a60d6f3d12'::uuid, 35036683::bigint, 275667),
    ('4bacdf87-8872-427d-84fa-d7db8b30e1bd'::uuid, '695c4613-322a-410d-be55-35aa624b6747'::uuid, 39020502::bigint, 337333),
    ('464b67f0-9796-4549-94f4-8ee4b4d3e41d'::uuid, '0c963cc4-df6c-4c71-a799-ec35621f0edb'::uuid, 38255785::bigint, 351787)
) AS f(track_code, file_key, size_bytes, duration_ms)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
