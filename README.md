_This project has been created as part of the 42 curriculum by nrolland._

# Inception

## Description

Inception is a system administration project: build a small infrastructure made of
Docker containers, configured by hand, with no pre-built images. The result is a
WordPress website served over HTTPS, backed by a MariaDB database, running in
isolated containers on a dedicated Docker network.

## Project description

Three custom-built images, one container each:

- **NGINX** – the only entry point, HTTPS only (TLSv1.2/1.3, port 443).
- **WordPress + PHP-FPM** – runs WordPress, talks to NGINX over FastCGI (port 9000).
- **MariaDB** – stores all WordPress data.

All three share a Docker network (`inception`). Two named volumes persist the
WordPress files and the database on the host, under `/home/login/data`.

**VM vs Docker** – A VM emulates a whole computer with its own kernel (heavy, slow
to start). Containers share the host kernel and only package the app (light, fast).

**Secrets vs Env variables** – `.env` is fine for non-sensitive config (domain,
usernames). Passwords go through Docker secrets, mounted as files in
`/run/secrets/`, which is safer than plain environment variables.

**Docker Network vs Host Network** – `network: host` removes isolation by sharing
the host's network stack. A dedicated `bridge` network keeps containers isolated
while letting them reach each other by service name.

**Volumes vs Bind Mounts** – A bind mount points to a fixed host path managed
manually. A named volume is managed by Docker, more portable, and the recommended
way to persist databases and website files used here for both.

## Instructions

```bash
git clone <repo_url> && cd inception

make        # build and start everything
make down   # stop containers
make clean  # stop + remove images/volumes
make fclean # also delete persisted data
make re     # rebuild from scratch
```

Website: `https://login.42.fr` (replace `login` with your own).

See **USER_DOC.md** for usage and **DEV_DOC.md** for development details.

## Resources

- [Docker docs](https://docs.docker.com/) / [Compose docs](https://docs.docker.com/compose/)
- [MariaDB docs](https://mariadb.com/kb/en/documentation/)
- [WP-CLI docs](https://wp-cli.org/)
- [NGINX docs](https://nginx.org/en/docs/)

**AI usage**: AI was used to explain Docker/NGINX/PHP-FPM concepts,
debug Dockerfiles and scripts (typos, paths, MariaDB bind-address issue), and help
structure the Makefile and documentation.