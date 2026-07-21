FROM debian:bullseye

RUN apt-get update && apt-get install -y nginx openssl

COPY /tools/config.conf /etc/nginx/conf.d/

RUN openssl req -x509 -nodes \
	-keyout /etc/ssl/private/sigfault0x00.42.fr.key \
	-out /etc/ssl/certs/sigfault0x00.42.fr.crt \
	-subj "/C=MA/ST=BM/L=KH/O=42/OU=student/CN=sigfault0x00.42.fr"

CMD ["nginx", "-g", "daemon off;"]
