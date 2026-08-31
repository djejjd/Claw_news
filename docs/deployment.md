# Deployment

Default deployment runs the JSON-only news service:

```bash
cp .env.example .env
# configure LLM_* and optional delivery settings
# default deployment uses the versioned feeds.example.yaml
docker compose up -d --build
```

The service binds to `127.0.0.1:8000` by default. Put any remote access behind authenticated TLS reverse proxy or private networking.

To enable PostgreSQL publication, set `PUBLICATION_ENABLED=1`, configure `PUBLICATION_DATABASE_URL` and `POSTGRES_PASSWORD`, then run:

```bash
docker compose -f docker-compose.yml -f docker-compose.publication.yml up -d --build
```

HTTP proxy variables are optional. Set `HTTP_PROXY` and `HTTPS_PROXY` only when your own network requires them.

## Private feed overrides

For private RSS sources, create `feeds.yaml` locally from `feeds.example.yaml` and use the untracked override:

```bash
cp docker-compose.local.example.yml docker-compose.override.yml
docker compose up -d --build
```

Do not commit `feeds.yaml` or `docker-compose.override.yml`. `HF_PROXY` is optional and defaults to empty; set it only when your own network requires an outbound proxy.
