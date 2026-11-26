# vibra-db

Todo lo relacionado con la base de datos de Vibra (decisión 002): migraciones DbUp por módulo, semillas, composición local y documentación del esquema.

| Carpeta | Contenido | Estado |
|---|---|---|
| `compose/` | PostgreSQL 18 + Valkey para desarrollo local (Podman) | listo |
| `migrations/<módulo>/` | Migraciones `NNNN_nombre.sql` | pendiente |
| `seeds/` | Datos de desarrollo | pendiente |
| `docs/` | Esquema y diagramas ER | pendiente |

## Convenciones

La fuente son las decisiones 017 (convenciones) y 018 (tablas) de `vibra-docs`.

| Tema | Regla |
|---|---|
| Esquemas | Uno por módulo, en minúsculas: `identity`, `catalog`, `streaming`, `library`, `history`, `billing` |
| Tablas y columnas | Singular, PascalCase y siempre entre comillas dobles: `catalog."Track"` |
| Clave primaria | `"<Tabla>Id" bigint GENERATED ALWAYS AS IDENTITY`; es interna y nunca se expone |
| Código público | `"<Tabla>Code" uuid NOT NULL DEFAULT gen_random_uuid()`, único; solo en filas que expone la API |
| Claves foráneas | Mismo nombre que la clave referenciada, con índice; `ON DELETE RESTRICT` salvo en hijos propios (`CASCADE`). Pueden cruzar esquemas |
| Índices y restricciones | snake_case y siempre con nombre: `pk_track`, `fk_track_album_id`, `ux_track_track_code`, `ix_track_album_id`, `ck_track_status` |
| Tipos | `text`; dinero en centavos `integer` + `char(3)`; enumerados como `text` + `CHECK` |
| Auditoría | Todas las tablas tienen `"CreatedAt"` y `"UpdatedAt"` (`timestamptz NOT NULL DEFAULT now()`). Un disparador `BEFORE UPDATE` actualiza `UpdatedAt`; cada módulo crea la función en su esquema. No se usan en reglas de negocio |
| UTC | Siempre: instantes en `timestamptz` (nunca `timestamp`) y zona horaria `UTC`; las fechas sin hora usan `date` |
| Fechas de negocio | Sin valor por defecto; las asigna la aplicación (`TimeProvider`) |

**Orden de las migraciones** (obligatorio por las claves foráneas entre esquemas): Identity → Catalog → Streaming → Library → History → Billing. Cada módulo tiene su diario `<módulo>_schemaversions`. La primera migración de Catalog ejecuta `CREATE EXTENSION IF NOT EXISTS pg_trgm`; los índices de búsqueda pertenecen a Catalog.

Las semillas usan valores fijos de `<Tabla>Code`, `FileKey` y `CoverKey` para que los archivos subidos a R2 sigan coincidiendo tras recrear la base.

## Base de datos y caché locales

Requisitos: Podman 5+ con `podman compose`.

```bash
cd compose
cp .env.example .env          # edita las contraseñas; .env está ignorado por git
podman compose --env-file .env up -d
podman compose --env-file .env ps
```

| Servicio | Imagen | Puerto (solo `127.0.0.1`) |
|---|---|---|
| `postgres` | `docker.io/library/postgres:18.7` | 5432 |
| `valkey` | `docker.io/valkey/valkey:9.2` | 6379 |

Verificar:

```bash
podman exec vibra-postgres-1 psql -U vibra -d vibra -c "select version()"
podman exec vibra-valkey-1 valkey-cli -a "$VALKEY_PASSWORD" ping
```

Detener y reiniciar:

```bash
podman compose --env-file .env down        # conserva los datos (volúmenes)
podman compose --env-file .env down -v     # borra los datos y empieza de cero
```

Notas:
- El servidor usa la zona horaria `UTC`. Si el contenedor ya existía, vuelve a ejecutar `up -d` para recrearlo.
- PostgreSQL 18 monta el volumen en `/var/lib/postgresql` (no en `/var/lib/postgresql/data`).
- Si el puerto está ocupado, cambia `POSTGRES_PORT` / `VALKEY_PORT` en `.env` y actualiza los secretos de la API.
- Nunca versiones `.env` ni cadenas de conexión.
