FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

EXPOSE 80
EXPOSE 5500
EXPOSE 5555
EXPOSE 5556

# Install postgresql first
RUN apt update
RUN apt install --no-install-recommends -y postgresql

# Install lava-server from production repository (http one)
RUN apt install --no-install-recommends -y gnupg apt-transport-https
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc
RUN apt update
RUN service postgresql start && apt install --no-install-recommends -y -t stretch-backports lava-server && service postgresql stop
# Activate the apache2 configuration and module
run a2dissite 000-default
run a2ensite lava-server && a2enmod proxy_http
# Copy lava settings
COPY settings.conf /etc/lava-server/settings.conf

# TODO: add some steps to install from git

# Add the entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
