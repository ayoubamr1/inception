This project has been created as part of the 42 curriculum by ayameur.

Inception
Description

Inception is a system administration project from the 42 curriculum focused on learning Docker and containerized infrastructure.

The objective is to build a small, secure, and modular infrastructure composed of multiple Docker containers. Each service runs in its own isolated container while communicating through a Docker network. The infrastructure is orchestrated using Docker Compose and built from custom Dockerfiles instead of pre-built images whenever required.

The mandatory stack consists of:

NGINX acting as the HTTPS web server and reverse proxy.
WordPress running on PHP-FPM.
MariaDB providing the database backend.

The project emphasizes container isolation, networking, persistent storage, secrets management, and reproducible deployments.

Architecture
                HTTPS (443)
                     │
                     ▼
              ┌─────────────┐
              │    NGINX    │
              └──────┬──────┘
                     │
              FastCGI│
                     ▼
            ┌────────────────┐
            │ WordPress/PHP  │
            └──────┬─────────┘
                   │
             Docker Network
                   │
                   ▼
            ┌───────────────┐
            │   MariaDB     │
            └───────────────┘

          Persistent Docker Volumes


Project Design
Docker

Docker packages each service together with its dependencies into isolated containers.

Advantages include:

Consistent behavior across machines
Easy deployment
Service isolation
Lightweight compared to virtual machines
Easy rebuilding and maintenance


Sources Included

The project contains:

Dockerfiles for every service
docker-compose.yml
Makefile
NGINX configuration
WordPress configuration
MariaDB initialization scripts
Docker volumes for persistent data
Environment variable.

-Docker Network vs Host Network
Docker Network
Containers communicate privately
Internal DNS resolution
Better isolation
Recommended for production
Host Network
Shares host networking
Less isolation
Possible port conflicts

The project uses a dedicated Docker bridge network.

-Docker Volumes vs Bind Mounts
Docker Volumes
Managed by Docker
Portable
Better for production
Easier backups
Bind Mounts
Maps host directories directly
Useful during development
Host filesystem dependent

This project uses Docker volumes to persist MariaDB and WordPress data.

-Resources
Docker Documentation
Docker Compose Documentation
Docker deep dive


