FROM debian:bookworm

RUN apt-get update && apt install -y nginx-full openssl
RUN mkdir -p /etc/nginx/ssl
RUN openssl \
    req -x509 -nodes -keyout /etc/nginx/ssl/nginx.key -out /etc/nginx/ssl/nginx.crt -subj "/CN=nrolland.42.fr"

COPY conf/nginx.conf /etc/nginx/http.d/default.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]