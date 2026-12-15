# Esquema de la base de datos

Resumen de `migrations/`. La fuente de las reglas son las decisiones 017 y 018 de `vibra-docs`.

Todas las tablas tienen además `CreatedAt` y `UpdatedAt` (omitidas en los diagramas). Las entidades con prefijo de otro esquema son referencias externas.

## `identity`

```mermaid
erDiagram
    User ||--o{ RefreshToken : "UserId"
    RefreshToken |o--o{ RefreshToken : "ReplacedByRefreshTokenId"
    User {
        bigint UserId PK
        uuid UserCode UK
        text Email
        text NormalizedEmail UK
        text PasswordHash
        text DisplayName
        text SecurityStamp
        text ConcurrencyStamp
        timestamptz LockoutEnd "opcional"
        integer AccessFailedCount
    }
    RefreshToken {
        bigint RefreshTokenId PK
        bigint UserId FK
        text TokenHash UK
        uuid TokenFamily
        timestamptz ExpiresAt
        timestamptz RevokedAt "opcional"
        bigint ReplacedByRefreshTokenId FK "opcional"
    }
```

## `catalog`

```mermaid
erDiagram
    Artist ||--o{ Album : "ArtistId"
    Album ||--o{ Track : "AlbumId"
    Track ||--o{ TrackArtist : "TrackId"
    Artist ||--o{ TrackArtist : "ArtistId"
    Artist {
        bigint ArtistId PK
        uuid ArtistCode UK
        text Name
        uuid ImageKey "opcional"
    }
    Album {
        bigint AlbumId PK
        uuid AlbumCode UK
        bigint ArtistId FK
        text Title
        date ReleaseDate
        uuid CoverKey "opcional"
        integer PriceCents
        char Currency
        text StoreProductId UK "opcional"
    }
    Track {
        bigint TrackId PK
        uuid TrackCode UK
        bigint AlbumId FK
        text Title
        integer DiscNumber
        integer TrackNumber
        integer DurationMs
        text Status
        integer PriceCents
        char Currency
        text StoreProductId UK "opcional"
    }
    TrackArtist {
        bigint TrackArtistId PK
        bigint TrackId FK
        bigint ArtistId FK
        integer Position
    }
```

## `streaming`

```mermaid
erDiagram
    "catalog.Track" ||--o{ AudioFile : "TrackId"
    AudioFile {
        bigint AudioFileId PK
        bigint TrackId FK
        text Kind
        uuid FileKey UK
        bigint SizeBytes
        integer DurationMs
        integer SampleRateHz
        integer BitDepth "opcional"
        integer Channels
    }
    "catalog.Track" ||--o{ IngestJob : "TrackId"
    IngestJob {
        bigint IngestJobId PK
        uuid IngestJobCode UK
        bigint TrackId FK
        uuid UploadKey UK
        text Status "AwaitingUpload, Queued, Processing, Succeeded, Failed"
        text ErrorMessage "solo si Failed"
        integer AttemptCount
        timestamptz StartedAt "opcional"
    }
```

## `library`

```mermaid
erDiagram
    "identity.User" ||--o{ Playlist : "UserId"
    Playlist ||--o{ PlaylistTrack : "PlaylistId"
    "catalog.Track" ||--o{ PlaylistTrack : "TrackId"
    "identity.User" ||--o{ TrackLike : "UserId"
    "catalog.Track" ||--o{ TrackLike : "TrackId"
    "identity.User" ||--o{ ArtistFollow : "UserId"
    "catalog.Artist" ||--o{ ArtistFollow : "ArtistId"
    Playlist {
        bigint PlaylistId PK
        uuid PlaylistCode UK
        bigint UserId FK
        text Name
    }
    PlaylistTrack {
        bigint PlaylistTrackId PK
        bigint PlaylistId FK
        bigint TrackId FK
        integer Position
    }
    TrackLike {
        bigint TrackLikeId PK
        bigint UserId FK
        bigint TrackId FK
    }
    ArtistFollow {
        bigint ArtistFollowId PK
        bigint UserId FK
        bigint ArtistId FK
    }
```

## `history`

```mermaid
erDiagram
    "identity.User" ||--o{ PlayEvent : "UserId"
    "catalog.Track" ||--o{ PlayEvent : "TrackId"
    PlayEvent {
        bigint PlayEventId PK
        bigint UserId FK
        bigint TrackId FK
        timestamptz PlayedAt
        integer PlayedMs
    }
```

## `billing`

```mermaid
erDiagram
    "identity.User" ||--o{ Subscription : "UserId"
    Plan ||--o{ Subscription : "PlanId"
    "identity.User" ||--o{ Payment : "UserId"
    "identity.User" ||--o{ Purchase : "UserId"
    "catalog.Track" |o--o{ Purchase : "TrackId"
    "catalog.Album" |o--o{ Purchase : "AlbumId"
    Payment ||--o{ Purchase : "PaymentId"
    Plan {
        bigint PlanId PK
        uuid PlanCode UK
        text Interval UK
        integer PriceCents
        char Currency
        text StoreProductId UK
    }
    Subscription {
        bigint SubscriptionId PK
        uuid SubscriptionCode UK
        bigint UserId FK
        bigint PlanId FK
        text Status
        timestamptz CurrentPeriodStart
        timestamptz CurrentPeriodEnd
        boolean CancelAtPeriodEnd
    }
    Payment {
        bigint PaymentId PK
        uuid PaymentCode UK
        bigint UserId FK
        integer AmountCents
        char Currency
        text Status
        text Kind
        text IdempotencyKey UK
        text StoreTransactionId "opcional"
    }
    Purchase {
        bigint PurchaseId PK
        uuid PurchaseCode UK
        bigint UserId FK
        text ItemType
        bigint TrackId FK "opcional"
        bigint AlbumId FK "opcional"
        integer PriceCents
        char Currency
        bigint PaymentId FK
        timestamptz PurchasedAt
    }
```

## Notas

| Tema | Detalle |
|---|---|
| Borrado en cascada | `RefreshToken` → `User`, `PlaylistTrack` → `Playlist`, `TrackArtist` → `Track`. El resto usa `ON DELETE RESTRICT` |
| Reemplazo de tokens | `ReplacedByRefreshTokenId` usa `NO ACTION` para no bloquear el borrado en cascada |
| Bloqueo de cuentas | No hay columna `LockoutEnabled`; el almacén de Identity puede considerar el bloqueo siempre activo |
| Unicidad compuesta | `Track` (`AlbumId`, `DiscNumber`, `TrackNumber`), `TrackArtist` (`TrackId`, `ArtistId`), `AudioFile` (`TrackId`, `Kind`), `TrackLike` (`UserId`, `TrackId`), `ArtistFollow` (`UserId`, `ArtistId`) |
| Unicidad parcial | Una `Subscription` `Active` o `PastDue` por usuario; una `Purchase` por usuario y pista o álbum; un `IngestJob` `Queued` o `Processing` por pista |
| Búsqueda | Índices GIN de trigramas y de texto completo (`to_tsvector('simple', …)`) en `Artist.Name`, `Album.Title` y `Track.Title`, sobre `catalog.immutable_unaccent(…)` para no distinguir tildes (`0003`). Las consultas deben usar la misma expresión |
| Pendiente | `StoreTransactionId` sin restricción única hasta verificar StoreKit local |
