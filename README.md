# dev-stack

A centralized local Docker stack for multiple apps in `apps/`, with one Traefik entrypoint and shared infrastructure services.

This repository contains orchestration only (Docker Compose, reverse-proxy config, PHP image, helper scripts). Application source code is mounted from sibling directories outside this repo.

## Features

- Single Traefik gateway for local domains (`*.loc`) over HTTPS.
- Shared infrastructure: PostgreSQL, Redis, RabbitMQ, Elasticsearch, ClickHouse, Mailhog, Adminer, PgAdmin.
- Shared PHP 8.4 base image for backend projects.
- Per-project startup flows via `Makefile`.

## Requirements

- Docker Engine + Docker Compose plugin.
- `mkcert` installed locally (for trusted local TLS certificates).
- Permission to edit `/etc/hosts`.

## Required Sibling Repositories

This stack expects these directories relative to the repository root:

- `../takeres/takeres-backend`
- `../takeres/takeres-frontend`
- `../webgenerator/webgenerator-backend`
- `../csgoskins/csgoskins-backend`
- `../pdf2doc/pdf2doc-backend`
- `../crypto/crypto-backend`
- `../webdo`
- `../ehh`
- `../ehh-frontend`

Frontend containers also read env files from:

- `../ehh/.env`
- `../takeres/takeres-frontend/.env`

## Configuration

1. Copy environment defaults:

```bash
cp .env.example .env
```

2. Adjust values in `.env` as needed.

Important variables from `.env.example`:

- `POSTGRES_PORT` (default `55432`)
- `POSTGRES_USER`, `POSTGRES_PASSWORD`
- `RABBITMQ_PORT` (default `5672`), `RABBITMQ_MGMT_PORT` (default `15672`)
- `RABBITMQ_DEFAULT_USER`, `RABBITMQ_DEFAULT_PASS`
- `PGADMIN_DEFAULT_EMAIL`, `PGADMIN_DEFAULT_PASSWORD`
- `MAILHOG_PORT` (default `8025`)
- `USER_ID`, `GROUP_ID`, `XDEBUG_MODE`

Optional:

- `MAILHOG_SMTP_PORT` (defaults to `1025` in Compose)
- `CODEX_HOST_DIR` (optional override for webgenerator Codex config mount)

## Local Domains

Add these domains to `/etc/hosts` (pointing to `127.0.0.1`):

- `ehh.loc`, `api.ehh.loc`, `client.ehh.loc`, `admin.ehh.loc`
- `takeres.loc`, `api.takeres.loc`, `client.takeres.loc`, `admin.takeres.loc`
- `webdo.loc`, `jm.loc`
- `webgenerator.loc`
- `csgoskins.loc`
- `pdf2doc.loc`
- `crypto.loc`
- `adminer.loc`, `pgadmin.loc`, `mailhog.loc`, `rabbitmq.loc`, `elastic.loc`, `clickhouse.loc`

The certificate domain source is `traefik/domains.txt`.

## TLS Setup (Local HTTPS)

Generate local certificates before first run:

```bash
mkcert -install
make certs
```

This creates:

- `traefik/certs/localhost.crt`
- `traefik/certs/localhost.key`

## Start the Stack

Validate configuration:

```bash
docker compose config
```

Start everything:

```bash
make dev
```

Equivalent direct command:

```bash
docker compose --env-file .env -f docker-compose.yml up -d
```

## Targeted Startup (Lower RAM Usage)

- `make dev-ehh`
- `make dev-webdo`
- `make dev-takeres`
- `make dev-webgenerator`
- `make dev-csgoskins`
- `make dev-pdf2doc`
- `make dev-crypto`
- `make dev-tools`

## Runtime Access

Primary routed endpoints:

- `https://ehh.loc` (frontend public app)
- `https://api.ehh.loc` (backend API)
- `https://webdo.loc` and `https://jm.loc`
- `https://takeres.loc` (frontend public app)
- `https://api.takeres.loc` (backend API)
- `https://webgenerator.loc`
- `https://csgoskins.loc`
- `https://pdf2doc.loc`
- `https://crypto.loc`
- `https://client.ehh.loc`, `https://admin.ehh.loc`
- `https://client.takeres.loc`, `https://admin.takeres.loc`
- `https://adminer.loc`, `https://pgadmin.loc`, `https://mailhog.loc`, `https://rabbitmq.loc`, `https://elastic.loc`, `https://clickhouse.loc`

Host-exposed ports:

- PostgreSQL: `localhost:${POSTGRES_PORT:-55432}`
- RabbitMQ AMQP: `localhost:${RABBITMQ_PORT:-5672}`
- RabbitMQ Management: `localhost:${RABBITMQ_MGMT_PORT:-15672}`
- Mailhog SMTP: `localhost:${MAILHOG_SMTP_PORT:-1025}`
- Mailhog UI: `localhost:${MAILHOG_PORT:-8025}`

## Database Bootstrap

`postgres/initdb/01_databases.sql` initializes DB roles/databases on first PostgreSQL startup (new `postgres_data` volume).

Current bootstrap pairs:

- `ehh/ehh`
- `webdo/webdo`
- `takeres/takeres`
- `webgenerator/webgenerator`
- `csgoskins/csgoskins`
- `pdf2doc/pdf2doc`
- `crypto/crypto`

## Useful Commands

- `make dev-status` - list running containers
- `make dev-logs S=<service>` - stream logs for one service
- `make dev-up S="traefik postgres webgenerator-nginx"` - start selected services
- `make dev-stop S=<service>` - stop selected services
- `make dev-down` - stop and remove stack
- `make dev-takeres-stop-extras` - stop Elasticsearch/Redis/ClickHouse extras for takeres

## Notes

- Traefik routing is driven by `traefik/dynamic.yml` (file provider).
- Static Traefik configuration lives in `traefik/traefik.yml` with HTTP->HTTPS redirection.
- Shared PHP image build context is `php/`.
- TLS certs are generated locally via `scripts/gen-certs.sh` and should not be committed.
