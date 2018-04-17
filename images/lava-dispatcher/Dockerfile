FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

ARG LAVA_DISPATCHER_GIT=https://git.linaro.org/lava/lava-dispatcher.git

# Install some dependencies
RUN apt update
RUN apt install --no-install-recommends -y apt-transport-https dfu-util gnupg git patch tftp

# Install lava-dispatcher from production repository (http one)
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc && rm /tmp/production-repo.key.asc
RUN apt update
RUN apt install --no-install-recommends -y nfs-kernel-server tftpd-hpa unzip u-boot-tools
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
RUN git clone https://framagit.org/ivoire/DummySys /root/DummySys

# Patch pyudev monitor to always return the expected events
COPY patches/0001-pyudev-monitor.patch /tmp/0001-pyudev-monitor.patch
RUN patch -p0 < /tmp/0001-pyudev-monitor.patch
COPY udev-events.yaml /root/udev-events.yaml

# Overwrite some binaries
COPY overwrites/dfu-util /usr/bin/dfu-util
COPY overwrites/mount /bin/mount
COPY overwrites/pyocd-flashtool /usr/bin/pyocd-flashtool
COPY overwrites/umount /bin/umount

# entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
