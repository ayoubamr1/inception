# Inception

This project has been created as part of the **42 School Inception** by ayameur

## Overview

**Inception** is a system administration project that introduces containerization with Docker. The objective is to build a complete web infrastructure composed of multiple isolated services that communicate through a private Docker network while preserving persistent data using Docker volumes.

This project deploys three main services:

* **Nginx** – Reverse proxy and HTTPS web server.
* **WordPress** – PHP application served through PHP-FPM.
* **MariaDB** – Relational database used by WordPress.

Each service runs inside its own container, is built from a custom Dockerfile based on Debian, and communicates exclusively through Docker networking.

---

# Architecture

```text
                    HTTPS (443)
                          │
                          ▼
                  +----------------+
                  |     NGINX      |
                  | TLS Termination|
                  +-------+--------+
                          │ FastCGI
                          ▼
                  +----------------+
                  |  WORDPRESS     |
                  |   PHP-FPM      |
                  +-------+--------+
                          │
                    MariaDB Client
                          ▼
                  +----------------+
                  |    MariaDB     |
                  +----------------+

               Docker Network: inception

Persistent Storage
------------------
WordPress  → Docker Volume
MariaDB    → Docker Volume
```

---

# Project Structure

```text
.
├── Makefile
├── README.md
├── DEV_DOC.md
├── USER_DOC.md
└── srcs
    ├── compose.yaml
    ├── .env
    └── requirements
        ├── mariadb
        ├── nginx
        └── wordpress
```

Each service contains:

* Dockerfile
* configuration files
* initialization scripts

---

# Technologies

* Docker
* Docker Compose
* Debian Bullseye
* Nginx
* PHP-FPM
* WordPress
* MariaDB
* OpenSSL
* Make

---

# Services

## Nginx

Responsibilities:

* Terminates HTTPS connections.
* Serves the WordPress website.
* Forwards PHP requests to PHP-FPM using FastCGI.
* Uses a self-signed TLS certificate.
* Runs in the foreground (`daemon off;`) so Docker can supervise the process.

---

## WordPress

Responsibilities:

* Executes PHP code through PHP-FPM.
* Connects to MariaDB using credentials from the environment.
* Stores website files inside a persistent Docker volume.
* Exposes FastCGI on port 9000.

---

## MariaDB

Responsibilities:

* Stores all WordPress data.
* Creates the database during initialization.
* Creates the WordPress user.
* Configures the root password.
* Persists database files in a Docker volume.

---

# Docker Network

All services communicate using a private Docker bridge network.

```
nginx
    │
    ▼
wordpress
    │
    ▼
mariadb
```

No service communicates through localhost.

Instead, containers communicate using Docker DNS.

Example:

```
fastcgi_pass wordpress:9000;
```

The hostname `wordpress` is automatically resolved by Docker.

---

# Persistent Storage

The project uses Docker named volumes to preserve data between container recreations.

Persistent data includes:

* MariaDB databases
* WordPress files
* Uploaded media
* Plugins
* Themes

Removing a container does **not** remove these volumes unless they are explicitly deleted.

---

# Environment Variables

Runtime configuration is supplied through the `.env` file.

Typical variables include:

* Database name
* Database user
* Database password
* Root password
* WordPress administrator credentials

Separating configuration from images allows the same image to be reused in different environments.

---

# HTTPS

The website is served exclusively over HTTPS.

The Nginx container generates and installs a self-signed TLS certificate during image creation.

TLS provides:

* encrypted communication
* server authentication
* protection against packet inspection

---

# Build Process

The provided Makefile automates project deployment.

## Build

```bash
make
```

This command:

* creates the required host directories for persistent storage,
* builds all Docker images,
* starts every service.

---

## Start Existing Containers

```bash
make start
```

---

## Stop Containers

```bash
make stop
```

---

## Clean Docker Resources

```bash
make clean
```

---

## Remove Persistent Data

```bash
make dbclean
```

---

# Container Communication

The request flow is:

```
Browser

↓

Nginx

↓

FastCGI

↓

PHP-FPM

↓

MariaDB
```

Nginx never executes PHP itself.

Instead, it forwards PHP requests through FastCGI to the PHP-FPM container.

---

# Security Considerations

The project follows several good practices:

* One process per container.
* HTTPS enabled.
* Services isolated on a private Docker network.
* Database credentials supplied through environment variables.
* Persistent data separated from container filesystems.
* Independent containers for each service.

---

# Docker Volumes vs Bind Mounts

## Docker Volume

* Managed by Docker.
* Recommended for persistent container storage.
* Independent of the container lifecycle.
* Easily portable between containers.

## Bind Mount

* Uses an existing directory on the host.
* Useful during development.
* Gives the host direct access to application files.
* More tightly coupled to the host filesystem.

This project uses Docker named volumes for persistent application data.

---

# Docker Network vs Host Network

## Docker Bridge Network

* Containers are isolated.
* Communication occurs through Docker DNS.
* Better security.
* Services are decoupled.

## Host Network

* Shares the host's network stack.
* Less isolation.
* Suitable only for specific use cases.

This project uses a dedicated Docker bridge network to isolate services.

---

# Virtual Machines vs Docker Containers

## Virtual Machine

* Includes a complete guest operating system.
* Requires more memory and storage.
* Slower startup time.
* Strong hardware isolation.

## Docker Container

* Shares the host kernel.
* Lightweight.
* Starts in seconds.
* Easier to reproduce.
* Better resource utilization.

The Inception project uses containers because they provide isolated services with significantly lower overhead than virtual machines.

---

# Troubleshooting

### Containers stop immediately

Verify that the main process runs in the foreground.

Examples:

* Nginx: `daemon off;`
* PHP-FPM: `-F`

---

### WordPress cannot connect to MariaDB

Check:

* database credentials
* service names
* Docker network connectivity
* MariaDB initialization

---

### HTTPS certificate warning

The project uses a self-signed certificate.

Browsers display a warning because the certificate is not signed by a trusted Certificate Authority.

This behavior is expected during development.

---

# Learning Objectives

This project demonstrates practical experience with:

* Docker image creation
* Docker Compose
* Container networking
* Persistent storage
* Process management
* HTTPS configuration
* FastCGI
* MariaDB initialization
* WordPress deployment
* Linux service management

---

# Resources
* Docker Documentation
* Docker Compose Documentation
* Docker deep dive




http request
the role of the shim and contained
metadata
from : base image is user mode or kernel mode.
intermediate container.
cache.
deference betweem cmd and entrypoint.
types of docker volumes
copy on write in layer.
type of docker volume.
