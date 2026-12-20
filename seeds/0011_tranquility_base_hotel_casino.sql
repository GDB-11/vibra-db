-- Datos de demostración: Arctic Monkeys, "Tranquility Base Hotel + Casino".
-- No es una migración: se ejecuta una vez. Las pistas quedan 'Pending' y sin audio: se suben con la
-- ingesta (POST /v1/ingest-jobs), que crea los archivos y publica cada pista.
-- Imágenes (en "vibra-images"), en los anchos 300, 600 y 800:
--   covers/929e0778-13ce-4ea5-ad88-327efe90ea1b/{width}.jpg
--   artists/51165f8c-f540-4655-bc58-9218ba312029/{width}.jpg

BEGIN;

INSERT INTO catalog."Artist" ("ArtistCode", "Name", "ImageKey")
SELECT '7fd02fb2-3dc5-4226-9b7a-baf52ef07a7a', 'Arctic Monkeys', '51165f8c-f540-4655-bc58-9218ba312029'
WHERE NOT EXISTS (SELECT 1 FROM catalog."Artist" WHERE "Name" = 'Arctic Monkeys');

INSERT INTO catalog."Album"
    ("AlbumCode", "ArtistId", "Title", "ReleaseDate", "CoverKey", "PriceCents", "Currency", "StoreProductId")
SELECT '904c0c57-bd99-4b8a-be85-c19da378ed75', "ArtistId", 'Tranquility Base Hotel + Casino', DATE '2018-05-11',
       '929e0778-13ce-4ea5-ad88-327efe90ea1b', 2490, 'PEN', 'vibra.album.tranquility_base_hotel_casino'
FROM catalog."Artist"
WHERE "Name" = 'Arctic Monkeys';

INSERT INTO catalog."Track"
    ("TrackCode", "AlbumId", "Title", "DiscNumber", "TrackNumber", "DurationMs",
     "Status", "PriceCents", "Currency", "StoreProductId")
SELECT t.code, a."AlbumId", t.title, t.disc, t.number, t.duration_ms,
       'Pending', 340, 'PEN',
       'vibra.track.tranquility_base_hotel_casino.' || t.disc || '_' || lpad(t.number::text, 2, '0')
FROM (VALUES
    ('93784d92-bb8d-4c9e-a3e6-24024e99f9f5'::uuid, 1, 1, 'Star Treatment', 354640),
    ('7c54aa8e-aa5e-422d-980e-f98058fa434b'::uuid, 1, 2, 'One Point Perspective', 208640),
    ('ed8af598-bbf9-470b-9106-833031768721'::uuid, 1, 3, 'American Sports', 158040),
    ('4c99119d-c029-474f-9e71-94f9733738b8'::uuid, 1, 4, 'Tranquility Base Hotel + Casino', 212093),
    ('ef830e85-ce19-414f-9c4d-04a1c87b2ee4'::uuid, 1, 5, 'Golden Trunks', 173627),
    ('323485b3-f6b9-4a81-953b-44bbc8061402'::uuid, 1, 6, 'Four Out of Five', 312347),
    ('9d733fbc-7f1d-45f2-b0aa-acd4fc615747'::uuid, 1, 7, 'The World’s First Ever Monster Truck Front Flip', 180013),
    ('1fadf429-020f-413e-b5da-4c7b507dfcba'::uuid, 1, 8, 'Science Fiction', 185907),
    ('5533f7c7-b715-4943-b322-9acb22758914'::uuid, 1, 9, 'She Looks Like Fun', 182560),
    ('0aa68600-dc4e-40b6-a6dd-a1069c78309a'::uuid, 1, 10, 'Batphone', 271613),
    ('db7a8a10-d644-40b4-a796-36ff46021292'::uuid, 1, 11, 'The Ultracheese', 217720)
) AS t(code, disc, number, title, duration_ms)
CROSS JOIN catalog."Album" a
WHERE a."AlbumCode" = '904c0c57-bd99-4b8a-be85-c19da378ed75';

INSERT INTO catalog."TrackArtist" ("TrackId", "ArtistId", "Position")
SELECT t."TrackId", a."ArtistId", 1
FROM catalog."Track" t
JOIN catalog."Album" a ON a."AlbumId" = t."AlbumId"
WHERE a."AlbumCode" = '904c0c57-bd99-4b8a-be85-c19da378ed75';

COMMIT;
