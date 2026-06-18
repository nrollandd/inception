# User Documentation

## What does this stack provide?

This project runs a complete WordPress website, made of three services:

- **NGINX** – serves the website over HTTPS (the only thing you access directly).
- **WordPress** – the website itself (pages, articles, admin panel).
- **MariaDB** – stores all the website's data behind the scenes.

## Starting and stopping the project

From the root of the repository:

```bash
make        # builds the images and starts all the containers
make down   # stops the containers (data is kept)
make clean  # stops everything and removes images/volumes
make fclean # also deletes the persisted website/database data
make re     # fclean + make, fresh restart from scratch
```

## Accessing the website and the admin panel

Make sure your domain points to your local machine. On the host machine:

```bash
echo "127.0.0.1 login.42.fr" | sudo tee -a /etc/hosts
```

(replace `login` with your own 42 login)

Then open in your browser:

- Website: `https://login.42.fr`
- Admin panel: `https://login.42.fr/wp-admin`

Since the SSL certificate is self-signed, your browser will show a security warning.
This is expected — click "Advanced" then "Proceed" to continue.

## Credentials

All passwords are stored as plain text files in the `secrets/` folder at the project
root (never committed to Git):

- `secrets/db_root_password.txt` – MariaDB root password
- `secrets/db_password.txt` – MariaDB WordPress user password
- `secrets/credentials.txt` – WordPress admin/user password

The usernames (database name, WordPress admin login, etc.) are set in `srcs/.env`.

## Checking that everything is running correctly

```bash
docker ps
```

You should see three containers, all with status `Up`:

```
nginx       Up   0.0.0.0:443->443/tcp
wordpress   Up   9000/tcp
mariadb     Up   3306/tcp
```

To check the logs of a specific service:

```bash
docker logs nginx
docker logs wordpress
docker logs mariadb
```

To quickly test that the website responds:

```bash
curl -k https://login.42.fr
```

You should receive an HTML page in response (the WordPress homepage).