FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

ARG LAVA_DISPATCHER_GIT=https://git.linaro.org/lava/lava-dispatcher.git

# Install postgresql first
RUN apt update

# Install some dependencies
RUN apt install --no-install-recommends -y gnupg apt-transport-https git

# Install lava-dispatcher from production repository (http one)
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc && rm /tmp/production-repo.key.asc
RUN apt update
RUN apt install --no-install-recommends -y nfs-kernel-server tftpd-hpa u-boot-tools
RUN apt install --no-install-recommends -y -t stretch-backports lava-dispatcher

# Add lava-coordinator configuration
COPY lava-coordinator.conf /etc/lava-coordinator/lava-coordinator.conf

# Install lava-server and lava-dispatcher from git
RUN chmod 755 /root && \
    git clone $LAVA_DISPATCHER_GIT /root/lava-dispatcher && \
    rm -rf /usr/lib/python2.7/dist-packages/lava_dispatcher && \
    rm -rf /usr/lib/python3/dist-packages/lava_dispatcher && \
    rm -rf /usr/bin/lava-slave /usr/sbin/lava-run && \
    ln -s /root/lava-dispatcher/lava_dispatcher /usr/lib/python2.7/dist-packages/lava_dispatcher && \
    ln -s /root/lava-dispatcher/lava_dispatcher /usr/lib/python3/dist-packages/lava_dispatcher && \
    ln -s /root/lava-dispatcher/lava/dispatcher/lava-slave /usr/bin/lava-slave && \
    ln -s /root/lava-dispatcher/lava/dispatcher/lava-run /usr/sbin/lava-run

# Install DummySys
RUN git clone https://github.com/ivoire/DummySys /root/DummySys

# Install tests
COPY tests /root/tests

# Add the entry point
ENTRYPOINT ["/usr/bin/lava-slave", "--log-file", "-", "--level", "DEBUG"]
