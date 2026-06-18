# Developer Documentation

## Setting up the environment from scratch

### Prerequisites

- A Linux Virtual Machine (Debian recommended)
- Docker and Docker Compose installed
- `make` installed

### Configuration files

Before running the project, two things must be set up (already done in this repo,
but to recreate from scratch):

1. **`srcs/.env`** – non-sensitive configuration:
   ```
   DOMAIN_NAME=login.42.fr
   MYSQL_DATABASE=wordpress
   MYSQL_USER=login
   WP_ADMIN_USER=login
   WP_ADMIN_EMAIL=login@42.fr
   WP_USER=visitor
   WP_USER_EMAIL=visitor@42.fr
   ```

2. **`secrets/`** – one password per file, never committed to Git:
   - `db_root_password.txt`
   - `db_password.txt`
   - `credentials.txt`

These files are excluded from version control via `.gitignore`.

## Building and launching the project

Everything is driven by the `Makefile` at the project root, which wraps
`docker compose`:

```bash
make        # runs setup.sh (creates data folders) then docker compose up --build
make down   # docker compose down
make clean  # docker compose down -v --rmi all
make fclean # clean + delete persisted data folders
make re     # fclean + make
```

Under the hood, `srcs/docker-compose.yml` builds three images from the Dockerfiles
in `srcs/requirements/<service>/Dockerfile` and starts one container per service.

## Useful commands to manage containers and volumes

```bash
docker ps # List running containers

docker compose -f srcs/docker-compose.yml up --build mariadb # Rebuild a single service

docker exec -it wordpress bash # Open a shell inside a running container

docker compose -f srcs/docker-compose.yml logs -f wordpress # Follow logs of a service

docker volume ls # List volumes
 
docker compose -f srcs/docker-compose.yml down -v --rmi all # Remove all containers, images and volumes for this project
```

## Where data is stored and how it persists

Two named Docker volumes are declared in `docker-compose.yml`:

- `wordpress_data` → mounted at `/var/www/html` in the `wordpress` and `nginx`
  containers, backed on the host by `/home/login/data/wordpress`.
- `mariadb_data` → mounted at `/var/lib/mysql` in the `mariadb` container, backed
  on the host by `/home/login/data/mariadb`.

Because these are named volumes (not anonymous), the data survives container
restarts and recreations. It is only removed when running `make fclean`, which
explicitly deletes the host folders.

## Project structure

```
inception/
├── Makefile
├── setup.sh
├── secrets/
└── srcs/
    ├── .env
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/my.cnf
        │   └── tools/setup_db.sh
        ├── wordpress/
        │   ├── Dockerfile
        │   ├── conf/www.conf
        │   └── tools/setup_wp.sh
        └── nginx/
            ├── Dockerfile
            └── conf/nginx.conf
```

Each service's startup script (`setup_db.sh`, `setup_wp.sh`) handles first-time
initialization (creating the database/user, installing WordPress) and is idempotent:
running it again on an already-initialized volume does nothing destructive.