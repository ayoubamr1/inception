This project deploys a complete WordPress website using Docker containers.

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

Log in using the administrator credentials configured during installation.

