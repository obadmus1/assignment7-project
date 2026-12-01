
FROM fedora:latest

# Install Apache HTTP Server
USER root
RUN dnf install -y httpd shadow-utils && dnf clean all

# Ensure required users exist
RUN id sync >/dev/null 2>&1 || useradd -r -M sync
RUN id nobody >/dev/null 2>&1 || useradd -r -M nobody
RUN id collin >/dev/null 2>&1 || useradd -m collin

# Create /structure as root with permissions 777
RUN mkdir -p /structure && chmod 777 /structure

# Create sync-work as the sync user
USER sync
RUN mkdir /structure/sync-work

# Create nobody-work as the nobody user
USER nobody
RUN mkdir /structure/nobody-work

# Return to root
USER root

# Create the required web page
RUN mkdir -p /var/www/html && \
    printf 'Containers are easy!\n' > /var/www/html/index.html

# Expose HTTP port
EXPOSE 80

# Start Apache when the container runs
ENTRYPOINT ["/usr/sbin/httpd", "-DFOREGROUND"]
