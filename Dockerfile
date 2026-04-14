FROM debian:bookworm-slim
LABEL maintainer="Jremy"
ENV DEBIAN_FRONTEND=noninteractive

# Installation Apache + PHP
RUN apt-get update && apt-get install -y \
    apache2 \
    php \
    libapache2-mod-php \
    curl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configuration explicite d'Apache
RUN mkdir -p /var/run/apache2 /var/lock/apache2 /var/log/apache2
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf
# On s'assure qu'Apache écoute bien sur toutes les interfaces
RUN sed -i 's/Listen 80/Listen 0.0.0.0:80/' /etc/apache2/ports.conf

# Redirection des logs
RUN ln -sf /dev/stdout /var/log/apache2/access.log && \
    ln -sf /dev/stderr /var/log/apache2/error.log

WORKDIR /var/www/html
RUN rm -f index.html
COPY ./src/ .

EXPOSE 80

CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]



