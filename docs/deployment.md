# Deployment

Default deployment runs the JSON-only news service:

```bash
cp .env.example .env
# configure LLM_* and optional delivery settings
docker compose up -d --build
```

The service binds to `127.0.0.1:8000` by default. Put any remote access behind authenticated TLS reverse proxy or private networking.

To enable PostgreSQL publication, set `PUBLICATION_ENABLED=1`, configure `PUBLICATION_DATABASE_URL` and `POSTGRES_PASSWORD`, then run:

```bash
docker compose -f docker-compose.yml -f docker-compose.publication.yml up -d --build
```

HTTP proxy variables are optional. Set `HTTP_PROXY` and `HTTPS_PROXY` only when your own network requires them.
