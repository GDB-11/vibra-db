-- Vistas previas de 30 s (AAC) de las pistas de demostración.
-- Generado por vibra-cdn-worker/scripts/vistas-previas.py. No es una migración: se ejecuta una vez,
-- después de las semillas de los álbumes. Las "FileKey" son fijas para que los archivos de R2
-- sigan coincidiendo (decisión 018). No las cambies.
--
-- Objetos en "vibra-music":
--   previews/ef610cef-50be-4ec8-9f8b-a0ce7beaf624.m4a  (A Whiter Shade Of Pale)
--   previews/7bce4858-cd9c-47df-b79f-33f396fd7171.m4a  (Magical Mystery Tour)
--   previews/2e0287a5-07ac-40c0-8a44-658790b858c6.m4a  (The Fool On The Hill)
--   previews/3aa55aa8-677a-4b33-ae87-10a461f1eeab.m4a  (Flying)
--   previews/6ab9ec13-be16-486d-9502-24a79263f32d.m4a  (Blue Jay Way)
--   previews/fb44d34c-3ddd-4af9-be9c-9a72c3ec0049.m4a  (Your Mother Should Know)
--   previews/d4d75e03-1564-477c-8028-f072e09dfca3.m4a  (I Am The Walrus)
--   previews/2e51515c-35fb-4169-a2f1-dccbefb320e6.m4a  (Hello Goodbye)
--   previews/f7c4f020-508c-4f0b-931f-794b116fd74d.m4a  (Strawberry Fields Forever)
--   previews/09dca7b7-fee4-482c-b84a-da9ea64d42f0.m4a  (Penny Lane)
--   previews/a69e17c2-1b65-4e8f-9b24-635f74343426.m4a  (Baby You're A Rich Man)
--   previews/1beb4b56-ef44-495d-8b1c-543390fe42f8.m4a  (All You Need Is Love)
--   previews/cf582205-8eb3-4f4c-ae7c-d4d390719753.m4a  (Is This It)
--   previews/1ca29fec-ac7e-4b33-bd7e-0dd1081d9495.m4a  (The Modern Age)
--   previews/89d28887-fade-4eda-8ea9-2f269e94d589.m4a  (Soma)
--   previews/91b765a9-5197-44d4-b84f-5005cf98f276.m4a  (Barely Legal)
--   previews/699435e1-2c08-40fb-ac82-3b5c0d90e041.m4a  (Someday)
--   previews/d380e0a5-7ab7-4365-9b6b-847e9295dac1.m4a  (Alone, Together)
--   previews/982570e1-4266-4c25-a233-935d9af0de14.m4a  (Last Nite)
--   previews/cf2e6f1b-6c04-4ff5-9a75-b51b4098e46d.m4a  (Hard To Explain)
--   previews/f4d608f5-0110-4b72-87be-80a3f7009514.m4a  (New York City Cops)
--   previews/5902f893-7239-4e85-aeb5-22d0843d2b43.m4a  (Trying Your Luck)
--   previews/8639a342-cee7-4f9a-aef3-759a784c28d9.m4a  (Take It Or Leave It)

BEGIN;

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Preview', f.file_key, f.size_bytes, f.duration_ms, f.rate, NULL, f.channels
FROM (VALUES
    ('ac6f4e27-a2b9-4172-82b5-07a0aba023dc'::uuid, 'ef610cef-50be-4ec8-9f8b-a0ce7beaf624'::uuid, 486616::bigint, 30000, 44100, 2),
    ('4c0659ac-960d-449d-bf0a-0a0419724d2a'::uuid, '7bce4858-cd9c-47df-b79f-33f396fd7171'::uuid, 486750::bigint, 30000, 44100, 2),
    ('5a72ea70-6555-4730-a285-806fcdfce59a'::uuid, '2e0287a5-07ac-40c0-8a44-658790b858c6'::uuid, 486767::bigint, 30000, 44100, 2),
    ('47acf2e8-e5b6-4abb-abbd-410182b4a1ca'::uuid, '3aa55aa8-677a-4b33-ae87-10a461f1eeab'::uuid, 486596::bigint, 30000, 44100, 2),
    ('c2323081-92d5-4d7d-93e9-b3d55ecd8639'::uuid, '6ab9ec13-be16-486d-9502-24a79263f32d'::uuid, 486497::bigint, 30000, 44100, 2),
    ('14d44776-9993-4b90-8703-837ecff378f1'::uuid, 'fb44d34c-3ddd-4af9-be9c-9a72c3ec0049'::uuid, 486891::bigint, 30000, 44100, 2),
    ('46f8ce12-784e-45bf-adf1-2e7c34507b1f'::uuid, 'd4d75e03-1564-477c-8028-f072e09dfca3'::uuid, 486922::bigint, 30000, 44100, 2),
    ('20891663-f688-4241-a260-e4cbde2a1126'::uuid, '2e51515c-35fb-4169-a2f1-dccbefb320e6'::uuid, 486566::bigint, 30000, 44100, 2),
    ('f9ffd54a-dee0-4586-8d91-a6029ae12fe9'::uuid, 'f7c4f020-508c-4f0b-931f-794b116fd74d'::uuid, 486755::bigint, 30000, 44100, 2),
    ('e2111c58-ca90-4fd3-be7d-308ec390918e'::uuid, '09dca7b7-fee4-482c-b84a-da9ea64d42f0'::uuid, 487602::bigint, 30000, 44100, 2),
    ('ccca7e4a-85c4-4af8-a291-3009fd5515c1'::uuid, 'a69e17c2-1b65-4e8f-9b24-635f74343426'::uuid, 486494::bigint, 30000, 44100, 2),
    ('dc75fc80-22ad-4971-baf0-198f369e0b1d'::uuid, '1beb4b56-ef44-495d-8b1c-543390fe42f8'::uuid, 486348::bigint, 30000, 44100, 2),
    ('17dae370-28b0-4a77-8033-6063b8bca8a4'::uuid, 'cf582205-8eb3-4f4c-ae7c-d4d390719753'::uuid, 488017::bigint, 30000, 44100, 2),
    ('a7226970-6dac-4977-aa6d-15e8cd85a4c1'::uuid, '1ca29fec-ac7e-4b33-bd7e-0dd1081d9495'::uuid, 486605::bigint, 30000, 44100, 2),
    ('eb9713f0-61d5-4613-b91e-ad3f2a747b8d'::uuid, '89d28887-fade-4eda-8ea9-2f269e94d589'::uuid, 486600::bigint, 30000, 44100, 2),
    ('140466f3-1cf5-4661-b0d0-f3ce8a2da104'::uuid, '91b765a9-5197-44d4-b84f-5005cf98f276'::uuid, 486798::bigint, 30000, 44100, 2),
    ('b1d745ea-ec92-4e03-9180-ccb580e527cc'::uuid, '699435e1-2c08-40fb-ac82-3b5c0d90e041'::uuid, 486538::bigint, 30000, 44100, 2),
    ('f45ed340-2060-4279-adbb-cb4539232a3b'::uuid, 'd380e0a5-7ab7-4365-9b6b-847e9295dac1'::uuid, 486592::bigint, 30000, 44100, 2),
    ('6c977722-44cd-4ebf-a3ed-e36b71973f66'::uuid, '982570e1-4266-4c25-a233-935d9af0de14'::uuid, 486507::bigint, 30000, 44100, 2),
    ('5aa57bb3-cbea-4205-aa6f-d72bcb24dfa6'::uuid, 'cf2e6f1b-6c04-4ff5-9a75-b51b4098e46d'::uuid, 486619::bigint, 30000, 44100, 2),
    ('ee1bbffd-180b-48da-a82b-e7540fd5ee4c'::uuid, 'f4d608f5-0110-4b72-87be-80a3f7009514'::uuid, 486579::bigint, 30000, 44100, 2),
    ('0ddcfb48-c6bc-4d9f-921a-7fb4d985952d'::uuid, '5902f893-7239-4e85-aeb5-22d0843d2b43'::uuid, 486631::bigint, 30000, 44100, 2),
    ('a396ea43-3075-42d4-82ca-8d9ccf2ed6b4'::uuid, '8639a342-cee7-4f9a-aef3-759a784c28d9'::uuid, 486492::bigint, 30000, 44100, 2)
) AS f(track_code, file_key, size_bytes, duration_ms, rate, channels)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
