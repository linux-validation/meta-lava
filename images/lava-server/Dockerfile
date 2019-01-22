ARG HUB=hub.lavasoftware.org/lava/lava/amd64/
ARG VERSION
FROM ${HUB}lava-server:${VERSION}

EXPOSE 80
EXPOSE 5500
EXPOSE 5555
EXPOSE 5556

ENV DEBIAN_FRONTEND noninteractive

# Copy lava settings
COPY settings.conf /etc/lava-server/settings.conf
COPY env.yaml /etc/lava-server/env.yaml

# Install lava-coordinator
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y -t stretch-backports lava-coordinator && \
    apt-get clean
COPY lava-coordinator.conf /etc/lava-coordinator/lava-coordinator.conf

# Add the entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
