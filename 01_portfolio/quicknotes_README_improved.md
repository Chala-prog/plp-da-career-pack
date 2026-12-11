# QuickNotes: System Design & API Integration

> **In one line:** The data model, REST API and architecture for a notes service built to serve **1,000,000 daily users**, plus a working JavaScript client that creates, lists and deletes notes through a REST API.

<!-- ![QuickNotes screenshot](docs/screenshot.png)  (uncomment after adding the screenshot) -->
<!-- Take a screenshot of the running app (list of notes + form) and save it as docs/screenshot.png -->

## What this project shows
| Skill | Evidence |
|---|---|
| **Relational data modelling** | PostgreSQL schema with 4 tables (`users`, `notes`, `tags`, `note_tags`), 1:N and N:M relations, foreign keys with `ON DELETE CASCADE`, soft-delete flag |
| **SQL performance** | Partial index on active notes `(user_id, created_at DESC) WHERE is_deleted = FALSE` for fast pagination; GIN full-text index for search; junction-table index |
| **API design** | 6 REST endpoints (auth, list, create, read, update, soft-delete), JWT bearer tokens, 120 requests/minute rate limit, JSON schemas |
| **Capacity planning** | 1M DAU x 20 reads + 4 writes per user per day = about 231 average / 462 peak read QPS, 46 / 92 write QPS, 8 GB/day (about 2.9 TB/year) |
| **Architecture and risk** | CDN, load balancer, stateless API fleet, Redis cache, primary + read replicas, search index; single-point-of-failure table with mitigations |
| **Front-end integration** | Vanilla JavaScript client: reusable `request()` helper, GET / POST / DELETE, loading, error, success and empty states |

## Live demo / how to run
The client is plain HTML, CSS and JavaScript: no build step.
```bash
git clone https://github.com/Chala-prog/quicknotes-system-design.git
cd quicknotes-system-design
python -m http.server 8000      # then open http://localhost:8000 in your browser
# (or double-click index.html, or use the VS Code "Live Server" extension)
```
**Note:** the client calls the practice API `https://jsonplaceholder.typicode.com/posts`. It accepts POST and DELETE requests but does not save them, so a created note disappears when you reload. That is expected.

## Repository structure
```text
index.html          UI container
style.css           styling and status indicators
api.js              fetch wrapper, rendering and state handling (GET, POST, DELETE)
docs/
  api-design.md     endpoint table, request/response examples, error codes
  data-model.md     PostgreSQL DDL, indexes, entity relationships
  architecture.md   capacity estimates, architecture diagram, request flows, trade-offs, SPOF analysis
```

## Key design decisions
- **PostgreSQL over a NoSQL store:** notes, tags and users are relational; strict integrity and JOINs for tags matter more than multi-region writes.
- **Cache with eviction on write:** Redis caches note lists (15-minute TTL) and is evicted when a note changes, so users never see stale edits.
- **Read replicas:** reads are about five times more frequent than writes, so they scale out across replicas.

## What I learned
1. **REST API integration and client state:** wrapping `fetch` in a reusable helper and showing clear loading, error, success and empty states.
2. **Relational modelling:** normalised 1:N and N:M schemas, foreign keys, partial and full-text indexes.
3. **Scaling to 1M daily users:** caching, load balancing, read replication and asynchronous search indexing.

## Limitations and next steps
- Back end is documented but not implemented; the client uses a practice API.
- Next: implement the schema in PostgreSQL, add `PUT` (edit) to the client, and load-test the list endpoint.

## Author
Chala Wakshuma - [GitHub](https://github.com/Chala-prog) - [LinkedIn](https://www.linkedin.com/in/chala-wakshuma-a3b681184)
