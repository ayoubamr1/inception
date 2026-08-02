<!-- This project deploys a complete WordPress website using Docker containers.

The stack includes:

NGINX (HTTPS web server)
WordPress (PHP-FPM)
MariaDB (database)

Each service runs independently while communicating through a private Docker network.

Starting the Project

Build and start the infrastructure:

make

To verify the containers:

docker ps

Stopping the Project

Stop all services:

make down

Remove containers, networks, and volumes:

make clean.

Accessing the Website

Open:

https://ayameur.42.fr

Your browser may display a warning because the project uses a self-signed TLS certificate.

Accessing the WordPress Administration Panel

Visit:

https://ayameur.42.fr/wp-admin

Log in using the administrator credentials configured during installation. -->



# User Documentation

## Overview

This project deploys a complete WordPress website using Docker containers.

The stack includes:

* NGINX (HTTPS web server)
* WordPress (PHP-FPM)
* MariaDB (database)

Each service runs independently while communicating through a private Docker network.

---

# Starting the Project

Build and start the infrastructure:

```bash
make
```

To verify the containers:

```bash
docker ps
```

---

# Stopping the Project

Stop all services:

```bash
make stop
```

Remove containers, networks, and volumes:

```bash
make clean
```

---

# Accessing the Website

Open:

```
https://ayameur.42.fr
```

or your configured domain.

Your browser may display a warning because the project uses a self-signed TLS certificate.

---

# Accessing the WordPress Administration Panel

Visit:

```
https://ayameur.42.fr/wp-admin
```

Log in using the administrator credentials configured during installation.

---

# Checking Service Status

List running containers:

```bash
docker ps
```

View logs:

```bash
docker compose logs
```

Specific service:

```bash
docker compose logs nginx
```

```bash
docker compose logs wordpress
```

```bash
docker compose logs mariadb
```

---

# Restarting Services

Restart all services:

```bash
docker compose restart
```

Restart a single service:

```bash
docker compose restart nginx
```

---

# Persistent Data

Data is stored in Docker volumes.

This ensures that:

* WordPress files remain available.
* Database contents persist after container recreation.

Removing containers does not delete the stored data unless the volumes are explicitly removed.
