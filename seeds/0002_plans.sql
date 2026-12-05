-- Planes de suscripción de la demostración: mensual y anual, en soles (PEN).
-- No es una migración. Se ejecuta una vez, después de las migraciones; falla si ya se cargó.
-- Esta es la única fuente de los precios: la API los lee de billing."Plan".
-- Mensual S/ 16.90 y anual S/ 149.90 (alrededor de un 26 % menos que doce mensualidades).
-- Los códigos son fijos para que no cambien al recrear la base. No los cambies.
-- Los "StoreProductId" deben coincidir con los de Vibra.storekit.

BEGIN;

INSERT INTO billing."Plan" ("PlanCode", "Interval", "PriceCents", "Currency", "StoreProductId")
VALUES
    ('6f1c2a9e-3b47-4d0a-9c5e-1a2b3c4d5e6f', 'Monthly', 1690, 'PEN', 'vibra.plan.monthly'),
    ('b8d4e7f1-5a26-4c93-8e0d-7f6a5b4c3d2e', 'Annual', 14990, 'PEN', 'vibra.plan.annual');

COMMIT;
