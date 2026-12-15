-- Datos de demostración: Ratt, "Dancing Undercover".
-- No es una migración: se ejecuta una vez. Las pistas quedan 'Pending' y sin audio: se suben con la
-- ingesta (POST /v1/ingest-jobs), que crea los archivos y publica cada pista.
-- Imágenes (en "vibra-images"), en los anchos 300, 600 y 800:
--   covers/a2e9aeb0-629c-4f5f-a774-dad4475f7ec2/{width}.jpg
--   artists/3d958b29-1fda-4ae9-a4d1-35e5bfe6f94f/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name", "ImageKey")
VALUES ('8b937315-5605-4875-9f79-39cdeccc5dec', 'Ratt', '3d958b29-1fda-4ae9-a4d1-35e5bfe6f94f');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT 'b7a21154-6e3d-451b-ad08-a0a1fdefd2c9', "ArtistId", 'Dancing Undercover', DATE '1986-09-24',
       'a2e9aeb0-629c-4f5f-a774-dad4475f7ec2', 2490, 'PEN', 'vibra.album.dancing_undercover'
FROM catalog."Artist"
WHERE "ArtistCode" = '8b937315-5605-4875-9f79-39cdeccc5dec';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, 1, t.number, t.duration_ms,
       'Pending', 340, 'PEN', 'vibra.track.dancing_undercover.1_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('c96bac4b-534d-4120-bf5b-e5e627dc9917'::uuid, 1, 'Dance', 260307),
    ('0a08fafa-5b73-48a6-a4d5-78f7dba10909'::uuid, 2, 'One Good Lover', 187467),
    ('40fba1c0-e44c-4c8a-b949-d004a3a27c87'::uuid, 3, 'Drive Me Crazy', 221200),
    ('beae21db-79fe-474b-9644-2cab1fcc9146'::uuid, 4, 'Slip Of The Lip', 196133),
    ('48912414-24d4-4d29-8e9c-98068cd64959'::uuid, 5, 'Body Talk', 228667),
    ('7247e2e3-41ec-438c-b0ed-9c49e52c7c77'::uuid, 6, 'Looking For Love', 186933),
    ('721366b4-1d61-42e7-9b9c-ffd4ec60d951'::uuid, 7, '7th Avenue', 190827),
    ('62322b4b-a800-44de-8a69-ca96a56899df'::uuid, 8, 'It Doesn''t Matter', 188773),
    ('16e218e6-92b3-4ea0-9361-00fc08cae970'::uuid, 9, 'Take A Chance', 240867),
    ('970dcbc8-fa21-4962-b58e-a5c7501e8f9b'::uuid, 10, 'Enough Is Enough', 202827)
) AS t(code, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = 'b7a21154-6e3d-451b-ad08-a0a1fdefd2c9';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = 'b7a21154-6e3d-451b-ad08-a0a1fdefd2c9';

COMMIT;
