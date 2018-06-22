FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

ARG LAVA_GIT=https://git.linaro.org/lava/lava.git

# Install some dependencies
RUN apt-get update && \
    apt-get install --no-install-recommends -y apt-transport-https ca-certificates dfu-util gnupg git patch tftp

# Install lava-dispatcher from production repository (http one)
COPY production-repo.list /etc/apt/sources.list.d/
COPY production-repo.key.asc /tmp
RUN apt-key add /tmp/production-repo.key.asc && rm /tmp/production-repo.key.asc
RUN apt-get update && \
    apt-get install --no-install-recommends -y nfs-kernel-server tftpd-hpa unzip u-boot-tools && \
    apt-get install --no-install-recommends -y -t stretch-backports lava-dispatcher

# Add lava-coordinator configuration
COPY lava-coordinator.conf /etc/lava-coordinator/lava-coordinator.conf

# Install lava from git
RUN chmod 755 /root && \
    git clone $LAVA_GIT /root/lava && \
    rm -rf /usr/lib/python3/dist-packages/lava_common && \
    rm -rf /usr/lib/python3/dist-packages/lava_dispatcher && \
    rm -rf /usr/sbin/lava-run && \
    rm -rf /usr/bin/lava-slave && \
    ln -s /root/lava/lava_common /usr/lib/python3/dist-packages/lava_common && \
    ln -s /root/lava/lava_dispatcher /usr/lib/python3/dist-packages/lava_dispatcher && \
    ln -s /root/lava/lava/dispatcher/lava-run /usr/sbin/lava-run && \
    ln -s /root/lava/lava/dispatcher/lava-slave /usr/bin/lava-slave

# Install DummySys
RUN git clone https://framagit.org/ivoire/DummySys /root/DummySys

# Patch pyudev monitor to always return the expected events
COPY patches/0001-pyudev-monitor.patch /tmp/0001-pyudev-monitor.patch
RUN patch -p0 < /tmp/0001-pyudev-monitor.patch && \
    rm /tmp/0001-pyudev-monitor.patch
COPY udev-events.yaml /root/udev-events.yaml

# Overwrite some binaries
COPY overwrites/dfu-util /root/bin/dfu-util
COPY overwrites/mount /root/bin/mount
COPY overwrites/pyocd-flashtool /root/bin/pyocd-flashtool
COPY overwrites/umount /root/bin/umount

# entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
