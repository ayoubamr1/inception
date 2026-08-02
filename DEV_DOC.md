<!-- Developer Documentation
Project Goal

This project demonstrates how to build a secure multi-container infrastructure using Docker and Docker Compose.

Each service is built from a custom Dockerfile and managed through a Makefile.

Prerequisites

Install:

Docker Engine
Docker Compose
GNU Make

Verify installation:

docker --version
docker compose version
make --version

Repository Setup

Clone the repository:

git clone <repository_url>
cd inception

Configure:

.env

Building the Project

Build images:

make

or

docker compose build
Launching
make up

or

docker compose up -d

Stopping
make down

Removing Everything
make clean

This removes:

containers
networks
images

Useful Docker Commands

List containers:

docker ps

Show all containers:

docker ps -a

View logs:

docker compose logs

Open a shell inside a container:

docker exec -it <container_name> sh

Inspect a network:

docker network inspect <network_name>

Inspect a volume:

docker volume inspect <volume_name>

List volumes:

docker volume ls

Persistent Data

The project uses Docker volumes to store:

MariaDB database files
WordPress application files

Because volumes exist outside the container filesystem, deleting a container does not erase stored data.

Networking

All containers communicate through a dedicated Docker bridge network.

External access is limited to the NGINX container, while MariaDB remains inaccessible from outside the Docker network.

Docker best practices:

One process per container.
Keep images minimal.
Use Docker volumes for persistent storage.
Store secrets separately from configuration.
Avoid embedding credentials inside images.
Rebuild images after changing Dockerfiles instead of modifying running containers. -->

# Developer Documentation

## Project Goal

This project demonstrates how to build a secure multi-container infrastructure using Docker and Docker Compose.

Each service is built from a custom Dockerfile and managed through a Makefile.

---

# Prerequisites

Install:

* Docker Engine
* Docker Compose
* GNU Make

Verify installation:

```bash
docker --version
docker compose version
make --version
```

---

# Repository Setup

Clone the repository:

```bash
git clone <repository_url>
cd inception
```

# Secrets

Create the required secret files before starting the project.

Typical examples:

```
db_root_password.txt
db_password.txt
wp_admin_password.txt
```

These files are mounted securely into the containers through Docker Compose.

---

# Building the Project

Build images:

```bash
make
```

or

```bash
docker compose build
```

---

# Stopping

```bash
make stop
```

---

# Rebuilding

```bash
make
```

---

# Removing Everything

```bash
make clean
```

This removes:

* containers
* networks
* images (if configured)

---

# Useful Docker Commands

List containers:

```bash
docker ps
```

Show all containers:

```bash
docker ps -a
```

View logs:

```bash
docker compose logs
```

Open a shell inside a container:

```bash
docker exec -it <container_name> sh
```

Inspect a network:

```bash
docker network inspect <network_name>
```

Inspect a volume:

```bash
docker volume inspect <volume_name>
```

List volumes:

```bash
docker volume ls
```

---

# Persistent Data

The project uses Docker volumes to store:

* MariaDB database files
* WordPress application files (if configured)

Because volumes exist outside the container filesystem, deleting a container does not erase stored data.

---

# Project Layout

```
srcs/
    requirements/
        mariadb/
        nginx/
        wordpress/

docker-compose.yml
Makefile
README.md
USER_DOC.md
DEV_DOC.md
```

---

# Development Workflow

1. Modify a Dockerfile or configuration.
2. Rebuild affected images.
3. Restart containers.
4. Verify logs.
5. Test the website.

---

# Networking

All containers communicate through a dedicated Docker bridge network.

External access is limited to the NGINX container, while MariaDB remains inaccessible from outside the Docker network.

---

# Notes

Follow Docker best practices:

* One process per container.
* Keep images minimal.
* Use Docker volumes for persistent storage.
* Store secrets separately from configuration.
* Avoid embedding credentials inside images.
* Rebuild images after changing Dockerfiles instead of modifying running containers.
