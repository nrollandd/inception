FROM debian:bookworm

RUN apt-get update && apt install -y nginx-full openssl

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]