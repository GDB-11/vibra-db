-- Crea la base de datos de Vibra. No es una migración: se ejecuta una sola vez,
-- conectado a otra base (por ejemplo, "postgres") y fuera de una transacción.
-- Falla si la base ya existe.
-- Las comillas dobles son obligatorias: sin ellas el nombre sería "vibradb".

CREATE DATABASE "VibraDB" ENCODING 'UTF8';

-- Todo el tiempo se maneja en UTC (decisión 017).
ALTER DATABASE "VibraDB" SET timezone TO 'UTC';
