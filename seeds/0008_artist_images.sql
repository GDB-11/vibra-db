-- Datos de demostración: imágenes de The Strokes, The Beatles y Procol Harum.
-- No es una migración. Se ejecuta una vez, después de las semillas de sus álbumes (0001, 0004 y 0005).
-- Los "ImageKey" son fijos para que los archivos de R2 sigan coincidiendo tras recrear la base
-- (decisión 018). No los cambies.
--
-- Imágenes (en "vibra-images"), en los anchos 300, 600 y 800:
--   artists/3b11c523-828c-4b15-b00e-d76dcae9ccd7/{width}.jpg  (The Strokes)
--   artists/e6d26b15-ac59-4dee-a0ef-e92b435bd06a/{width}.jpg  (The Beatles)
--   artists/8a94ccff-ee29-4cdc-865a-3fec68bfe224/{width}.jpg  (Procol Harum)

BEGIN;

DO $$
DECLARE
    updated integer;
BEGIN
    UPDATE catalog."Artist" a
    SET "ImageKey" = v.image_key
    FROM (VALUES
        ('d49ed79a-9ba6-4430-a33f-a88003f5adc4'::uuid, '3b11c523-828c-4b15-b00e-d76dcae9ccd7'::uuid),
        ('92ab5873-ab4f-444d-89d3-4bac4b035adf'::uuid, 'e6d26b15-ac59-4dee-a0ef-e92b435bd06a'::uuid),
        ('fc70dcfc-bf75-4c18-b45e-0c0f7af023f6'::uuid, '8a94ccff-ee29-4cdc-865a-3fec68bfe224'::uuid)
    ) AS v(artist_code, image_key)
    WHERE a."ArtistCode" = v.artist_code;

    GET DIAGNOSTICS updated = ROW_COUNT;

    IF updated <> 3 THEN
        RAISE EXCEPTION 'Se esperaban 3 artistas y hay %. Carga antes las semillas de los álbumes.', updated;
    END IF;
END;
$$;

COMMIT;
