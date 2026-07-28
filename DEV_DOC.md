Developer Documentation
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
Rebuild images after changing Dockerfiles instead of modifying running containers.