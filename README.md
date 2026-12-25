# Meal Manager

Applicazione per pianificare l'alimentazione rispetto a obiettivi di macronutrienti.
Backend Go, frontend React, PostgreSQL, tutto orchestrato con Docker Compose.

## Struttura

```
api/          backend Go (api/openapi.yaml è il contratto API)
web/          frontend React + Vite (pnpm)
docker-compose.yml
Makefile
```

## Requisiti

* Docker con Docker Compose v2
* `make`
* Per lavorare fuori dai container: Go 1.23, Node 22 LTS, pnpm

## Avvio

```sh
make dev
```

Crea `.env` da `.env.example` (se manca) e avvia tutti i servizi:

| Servizio | URL / porta |
| -- | -- |
| web (Vite, proxy `/api` → `api:8080`) | http://localhost:5173 |
| api | http://localhost:8080 (`/api/health`) |
| db (PostgreSQL 16) | `localhost:5432` |

Per fermare i servizi: `docker compose down`.

## Variabili d'ambiente

Vedi `.env.example`. Per l'import da USDA serve `USDA_API_KEY`
(gratuita: https://fdc.nal.usda.gov/api-key-signup). `SESSION_SECRET` va valorizzato
con una stringa casuale.

## Comandi make

| Target | Scopo |
| -- | -- |
| `dev` | avvia db, api e web |
| `migrate` | applica le migrazioni (stub, SBR-118) |
| `generate` | sqlc + client TS da `openapi.yaml` (stub, SBR-118/119) |
| `lint` | lint backend e frontend (stub) |
| `test` | test backend e frontend (stub) |
