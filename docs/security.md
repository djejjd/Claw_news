# Security boundary

Never commit `.env`, `.env.*`, `feeds.yaml`, runtime `data/`, databases, logs, private keys, credentials, webhooks, production paths, or private operational history.

`POST /run/news` is disabled unless `HTTP_TRIGGER_TOKEN` is set. When enabled it requires the matching `X-Trigger-Token` header. Keep the token in private runtime configuration only.

Run `bash scripts/check-public-boundary.sh` before opening a public pull request.
