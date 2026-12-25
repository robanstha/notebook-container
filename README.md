# Notebook container

Dockerized JupyterLab server with a small scientific Python stack. The container listens on port 9999 and mounts the parent of this repository at `/projects`, so notebooks can open sibling project directories.

## Quick start

```bash
cp .env.example .env
docker compose up --build
```

Then open the URL printed in the logs. If `JUPYTER_TOKEN` is empty, Jupyter generates a token at startup:

```bash
docker compose logs notebook
```

You can also use the Makefile. Run `make` or `make help` to list every target:

```bash
make help
make up
make logs
make token
make down
```

## Configuration

Copy `.env.example` to `.env` and adjust values as needed.

| Variable | Default | Purpose |
| --- | --- | --- |
| `JUPYTER_TOKEN` | empty | Fixed login token. Empty lets Jupyter generate one. |
| `HOST_PORT` | `9999` | Port published on the host. Bound to `127.0.0.1`. |
| `JUPYTER_PORT` | `9999` | Port Jupyter listens on inside the container. |
| `JUPYTER_CMD` | `lab` | `lab` for JupyterLab or `notebook` for the classic UI. |
| `JUPYTER_DISABLE_AUTH` | `false` | Set `true` only on a trusted local machine to skip token login. |
| `NB_UID` / `NB_GID` | `1000` | Container user IDs. Match your host user on Linux if writes fail. |

To mount a different directory, change the `volumes` entry in `docker-compose.yml`.

## Useful commands

```bash
docker compose build
docker compose up
docker compose exec notebook bash
docker compose down
```

The service uses `restart: unless-stopped`, so Docker starts it again after a reboot unless you stopped it yourself. Remove that line from `docker-compose.yml` if you want manual starts only.

## Security notes

- The published port is bound to localhost.
- Token authentication is enabled by default.
- The notebook process runs as a non-root user.
- The parent-directory mount gives the container access to sibling folders. Narrow the volume if that is more access than you want.

## Image contents

The image is based on `python:3.14-slim` and includes JupyterLab, Notebook, IPython, pandas, NumPy, seaborn, requests, git, vim, and tree. Python packages are listed in `requirements.txt`. LDAP development libraries are installed so packages such as `python-ldap` can be added later.
