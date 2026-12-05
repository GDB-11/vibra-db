-- Vistas previas de 30 s (AAC) de las pistas de demostración.
-- Generado por vibra-cdn-worker/scripts/vistas-previas.py. No es una migración: se ejecuta una vez,
-- después de las semillas de los álbumes. Las "FileKey" son fijas para que los archivos de R2
-- sigan coincidiendo (decisión 018). No las cambies.
--
-- Objetos en "vibra-music":
--   previews/e449fb32-d0b7-41d4-96fd-40362f318e42.m4a  (The Adults Are Talking)
--   previews/17461960-20ea-4483-8708-372154bb9770.m4a  (Selfless)
--   previews/b4537f92-e1cd-488d-88e2-21ba20d52b7b.m4a  (Brooklyn Bridge to Chorus)
--   previews/8f2eafa4-5805-4550-8ef8-ffd8ceb1c605.m4a  (Bad Decisions)
--   previews/51114d0a-45df-49e1-b191-8f78ea21ef11.m4a  (Eternal Summer)
--   previews/fc758caa-26d4-4523-b5b8-f02fc13aaeba.m4a  (At The Door)
--   previews/2e142e72-ccca-40ad-aab8-94036cf125cf.m4a  (Why Are Sundays So Depressing)
--   previews/cf9cf678-154a-4439-973d-ac2ef0f954b2.m4a  (Not The Same Anymore)
--   previews/60aec5cd-45d4-4341-aa3d-3f96b0e31fc5.m4a  (Ode To The Mets)

BEGIN;

INSERT INTO streaming."AudioFile"
    ("TrackId", "Kind", "FileKey", "SizeBytes", "DurationMs", "SampleRateHz", "BitDepth", "Channels")
SELECT t."TrackId", 'Preview', f.file_key, f.size_bytes, f.duration_ms, f.rate, NULL, f.channels
FROM (VALUES
    ('031a1b01-5b10-438b-8d97-b31e688820c3'::uuid, 'e449fb32-d0b7-41d4-96fd-40362f318e42'::uuid, 487081::bigint, 30000, 44100, 2),
    ('82ea4b14-161b-43fc-a92f-0cbc2286a11b'::uuid, '17461960-20ea-4483-8708-372154bb9770'::uuid, 486818::bigint, 30000, 44100, 2),
    ('9f3d0a73-a9e6-4c71-9ec1-4dab71a69925'::uuid, 'b4537f92-e1cd-488d-88e2-21ba20d52b7b'::uuid, 487076::bigint, 30000, 44100, 2),
    ('4080175a-2465-453a-96b4-356494b961e0'::uuid, '8f2eafa4-5805-4550-8ef8-ffd8ceb1c605'::uuid, 486604::bigint, 30000, 44100, 2),
    ('568c20fa-9167-47d9-9fe5-1a21e4d84a49'::uuid, '51114d0a-45df-49e1-b191-8f78ea21ef11'::uuid, 486557::bigint, 30000, 44100, 2),
    ('ac706610-3100-4fb1-88d5-d2d2b69e8480'::uuid, 'fc758caa-26d4-4523-b5b8-f02fc13aaeba'::uuid, 487424::bigint, 30000, 44100, 2),
    ('eb71ed47-e004-4cc0-9971-7d2d45758677'::uuid, '2e142e72-ccca-40ad-aab8-94036cf125cf'::uuid, 486923::bigint, 30000, 44100, 2),
    ('4bacdf87-8872-427d-84fa-d7db8b30e1bd'::uuid, 'cf9cf678-154a-4439-973d-ac2ef0f954b2'::uuid, 486797::bigint, 30000, 44100, 2),
    ('464b67f0-9796-4549-94f4-8ee4b4d3e41d'::uuid, '60aec5cd-45d4-4341-aa3d-3f96b0e31fc5'::uuid, 486566::bigint, 30000, 44100, 2)
) AS f(track_code, file_key, size_bytes, duration_ms, rate, channels)
JOIN catalog."Track" t ON t."TrackCode" = f.track_code;

COMMIT;
