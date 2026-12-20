-- Datos de demostración: The Strokes, "Room On Fire".
-- No es una migración: se ejecuta una vez. Las pistas quedan 'Pending' y sin audio: se suben con la
-- ingesta (POST /v1/ingest-jobs), que crea los archivos y publica cada pista.
-- Imágenes (en "vibra-images"), en los anchos 300, 600 y 800:
--   covers/86a3dfca-5b28-4271-bb29-150a37761b13/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name")
SELECT '3f67dcdc-af57-4145-8399-4c0e1602604a', 'The Strokes'
WHERE NOT EXISTS (SELECT 1 FROM catalog."Artist" WHERE "Name" = 'The Strokes');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT 'd95f740a-5953-4583-8655-205746696cce', "ArtistId", 'Room On Fire', DATE '2003-10-28',
       '86a3dfca-5b28-4271-bb29-150a37761b13', 2490, 'PEN', 'vibra.album.room_on_fire'
FROM catalog."Artist"
WHERE "Name" = 'The Strokes';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, t.disc, t.number, t.duration_ms,
       'Pending', 340, 'PEN',
       'vibra.track.room_on_fire.' || t.disc || '_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('6921a900-93e4-4f71-9384-38b4d70a0377'::uuid, 1, 1, 'What Ever Happened?', 174480),
    ('6f4df838-0c52-4f1b-8ddd-59631ac52bbf'::uuid, 1, 2, 'Reptilia', 221600),
    ('7c1b0f3a-1a69-4455-93a8-d72435eb8231'::uuid, 1, 3, 'Automatic Stop', 206960),
    ('b62c74d5-667a-4512-b99a-f442a46d80ed'::uuid, 1, 4, '12:51', 153293),
    ('99b5458a-1421-4778-be56-30ea4a73b139'::uuid, 1, 5, 'You Talk Way Too Much', 184800),
    ('034d3c34-ffc3-446d-aefd-66141f08dd20'::uuid, 1, 6, 'Between Love & Hate', 195853),
    ('2ed14f18-9e79-4f97-8159-bd4c386e3d2a'::uuid, 1, 7, 'Meet Me In The Bathroom', 177200),
    ('2edb43a9-fffe-498e-88a4-24c98f57bf23'::uuid, 1, 8, 'Under Control', 186733),
    ('657fedc8-47ee-4790-afa5-bf8e6fd43547'::uuid, 1, 9, 'The Way It Is', 142280),
    ('419dcd57-cc95-4f21-9df5-54a628ac5c19'::uuid, 1, 10, 'The End Has No End', 187533),
    ('566e9ce5-f6b7-4e75-b556-3300f620b354'::uuid, 1, 11, 'I Can''t Win', 154507)
) AS t(code, disc, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = 'd95f740a-5953-4583-8655-205746696cce';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = 'd95f740a-5953-4583-8655-205746696cce';

COMMIT;
