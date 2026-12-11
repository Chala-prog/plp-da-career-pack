## Design at a glance

| Area | What the design documents show |
|---|---|
| **Data model** | 4 tables (`users`, `notes`, `tags`, `note_tags`); one-to-many (users to notes) and many-to-many (notes to tags via a junction table); foreign keys with `ON DELETE CASCADE`; composite index `(user_id, created_at DESC)` for "my newest notes"; example SQL queries |
| **API** | 8 documented endpoints (sign up, log in, list, search/filter/paginate, get, create, update, delete); `Authorization: Bearer` token; pages of 20; error codes 400/401/403/404/429; limit of 100 requests per minute |
| **Load estimate** | 1M users, 20% daily active = 200,000 DAU; about 10 writes/s (50 peak) and 40 reads/s (200 peak); 500 MB/day, about 180 GB/year; read-heavy (4:1) |
| **Architecture** | CDN, two load balancers (active/standby), 3+ stateless app servers, Redis cache (5-minute TTL), PostgreSQL primary with read replicas, queue and worker, nightly backups |
| **Trade-offs and failure** | Freshness vs speed, simplicity vs scale (no sharding at 180 GB/year), cost vs reliability; single-point-of-failure analysis with a mitigation for each component |
| **Client** | Plain JavaScript: GET, POST and DELETE with `fetch` and async/await; loading, success, error and empty states |

