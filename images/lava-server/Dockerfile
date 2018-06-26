FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

EXPOSE 80
EXPOSE 5500
EXPOSE 5555
EXPOSE 5556

ARG LAVA_GIT=https://git.linaro.org/lava/lava.git

# Install postgresql first
RUN apt-get update && \
    apt-get install --no-install-recommends -y postgresql

# Install some dependencies
RUN apt-get install --no-install-recommends -y ca-certificates gnupg apt-transport-https wget git node-uglify

# Install lava-server from production repository (http one)
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc && rm /tmp/production-repo.key.asc
RUN apt-get update && \
    service postgresql start && \
    apt-get install --no-install-recommends -y gunicorn3 python3-dateutil python3-nose && \
    apt-get install --no-install-recommends -y -t stretch-backports python-django-tables2 python3-django-tables2 && \
    apt-get install --no-install-recommends -y -t stretch-backports lava-server lava-server-doc && \
    service postgresql stop

# Activate the apache2 configuration and module
run a2dissite 000-default
run a2ensite lava-server && a2enmod proxy_http

# Copy lava settings
COPY settings.conf /etc/lava-server/settings.conf
COPY env.yaml /etc/lava-server/env.yaml

# Install lava-coordinator
RUN apt-get install --no-install-recommends -y -t stretch-backports lava-coordinator
COPY lava-coordinator.conf /etc/lava-coordinator/lava-coordinator.conf

# Install lava-server and lava-dispatcher from git
RUN chmod 755 /root && \
    git clone $LAVA_GIT /root/lava && \
    rm -rf /etc/lava-server/dispatcher-config/device-types && \
    rm -rf /usr/lib/python3/dist-packages/lava_common && \
    rm -rf /usr/lib/python3/dist-packages/lava_dispatcher && \
    rm -rf /usr/lib/python3/dist-packages/lava_results_app && \
    rm -rf /usr/lib/python3/dist-packages/lava_scheduler_app && \
    rm -rf /usr/lib/python3/dist-packages/lava_server && \
    rm -rf /usr/lib/python3/dist-packages/linaro_django_xmlrpc && \
    rm -f /usr/sbin/lava-run && \
    rm -f /usr/bin/lava-server && \
    rm -f /usr/bin/lava-slave && \
    ln -s /root/lava/lava_scheduler_app/tests/device-types /etc/lava-server/dispatcher-config/device-types && \
    ln -s /root/lava/lava_dispatcher /usr/lib/python3/dist-packages/lava_dispatcher && \
    ln -s /root/lava/lava_common /usr/lib/python3/dist-packages/lava_common && \
    ln -s /root/lava/lava_results_app /usr/lib/python3/dist-packages/lava_results_app && \
    ln -s /root/lava/lava_scheduler_app /usr/lib/python3/dist-packages/lava_scheduler_app && \
    ln -s /root/lava/lava_server /usr/lib/python3/dist-packages/lava_server && \
    ln -s /root/lava/linaro_django_xmlrpc /usr/lib/python3/dist-packages/linaro_django_xmlrpc && \
    ln -s /root/lava/lava/dispatcher/lava-run /usr/sbin/lava-run && \
    ln -s /root/lava/lava_server/manage.py /usr/bin/lava-server && \
    ln -s /root/lava/lava/dispatcher/lava-slave /usr/bin/lava-slave && \
    service postgresql start && lava-server manage migrate && service postgresql stop

# Create minified files
COPY minify.sh /root/
RUN /root/minify.sh /root/lava/lava_results_app && \
    /root/minify.sh /root/lava/lava_server && \
    /root/minify.sh /root/lava/lava_scheduler_app

# Add the entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
