FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

EXPOSE 80
EXPOSE 5500
EXPOSE 5555
EXPOSE 5556

# Install postgresql first
RUN apt update
RUN apt install --no-install-recommends -y postgresql

# Install some dependencies
RUN apt install --no-install-recommends -y gnupg apt-transport-https git node-uglify

# Install lava-server from production repository (http one)
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc && rm /tmp/production-repo.key.asc
RUN apt update
RUN service postgresql start && apt install --no-install-recommends -y -t stretch-backports lava-server lava-server-doc && service postgresql stop
# Activate the apache2 configuration and module
run a2dissite 000-default
run a2ensite lava-server && a2enmod proxy_http
# Copy lava settings
COPY settings.conf /etc/lava-server/settings.conf

# Install lava-server and lava-dispatcher from git
RUN chmod 755 /root && \
    git clone https://git.linaro.org/lava/lava-server.git /root/lava-server && \
    rm -rf /usr/lib/python2.7/dist-packages/lava_results_app && \
    rm -rf /usr/lib/python3/dist-packages/lava_results_app && \
    rm -rf /usr/lib/python2.7/dist-packages/lava_scheduler_app && \
    rm -rf /usr/lib/python3/dist-packages/lava_scheduler_app && \
    rm -rf /usr/lib/python2.7/dist-packages/lava_server && \
    rm -rf /usr/lib/python3/dist-packages/lava_server && \
    rm -f /usr/bin/lava-server && \
    ln -s /root/lava-server/lava_results_app /usr/lib/python2.7/dist-packages/lava_results_app && \
    ln -s /root/lava-server/lava_results_app /usr/lib/python3/dist-packages/lava_results_app && \
    ln -s /root/lava-server/lava_scheduler_app /usr/lib/python2.7/dist-packages/lava_scheduler_app && \
    ln -s /root/lava-server/lava_scheduler_app /usr/lib/python3/dist-packages/lava_scheduler_app && \
    ln -s /root/lava-server/lava_server /usr/lib/python2.7/dist-packages/lava_server && \
    ln -s /root/lava-server/lava_server /usr/lib/python3/dist-packages/lava_server && \
    ln -s /root/lava-server/lava_server/manage.py /usr/bin/lava-server && \
    service postgresql start && lava-server manage migrate && service postgresql stop && \
    git clone https://git.linaro.org/lava/lava-dispatcher.git /root/lava-dispatcher && \
    rm -rf /usr/lib/python2.7/dist-packages/lava_dispatcher && \
    rm -rf /usr/lib/python3/dist-packages/lava_dispatcher && \
    rm -rf /usr/bin/lava-slave /usr/sbin/lava-run && \
    ln -s /root/lava-dispatcher/lava_dispatcher /usr/lib/python2.7/dist-packages/lava_dispatcher && \
    ln -s /root/lava-dispatcher/lava_dispatcher /usr/lib/python3/dist-packages/lava_dispatcher && \
    ln -s /root/lava-dispatcher/lava/dispatcher/lava-slave /usr/bin/lava-slave && \
    ln -s /root/lava-dispatcher/lava/dispatcher/lava-run /usr/sbin/lava-run

# Create minified files
COPY minify.sh /root/
RUN /root/minify.sh /root/lava-server/lava_results_app && \
    /root/minify.sh /root/lava-server/lava_server && \
    /root/minify.sh /root/lava-server/lava_scheduler_app

# Add the entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
