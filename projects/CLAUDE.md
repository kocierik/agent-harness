# Projects

| Path | What | Live at |
|---|---|---|
| `apps/echo` | API, workers, mobile app, pendant firmware | echo.man.ovh |
| `apps/streaming` | Node app + ffmpeg worker | streaming.man.ovh |
| `apps/shorts-reposter-saas` | Next.js app, worker, Postgres | shorts.man.ovh |
| `apps/finance` | Python dashboard | finance.man.ovh |
| `apps/game` | Node game server | game.man.ovh |
| `apps/webfactory` | TypeScript CLI (not in git) | - |
| `sites/erik` | Personal site, Next.js static export | erik.man.ovh |
| `sites/coco` | Photo album and site (not in git) | coco.man.ovh |
| `talks` | Slides | - |

Elsewhere: `~/homelab` (infrastructure), `~/agent-harness` (Claude Code setup), `/opt/caddy` (reverse proxy), `~/archive` (inactive files).

## Rules
- This machine is production: the apps above run here with Docker Compose. Do not stop or recreate containers unless asked.
- `/opt/caddy` is managed by Ansible: edit `~/homelab/infrastructure/ansible/files/`, not the host files.
- shorts production: `docker compose -p shorts --env-file .env.production -f docker-compose.prod.yml`.
- Before moving a project, update the paths in `~/homelab` (backup script, Caddy compose file).
