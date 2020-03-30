ARG HUB=hub.lavasoftware.org/lava/lava/amd64/
ARG VERSION
FROM ${HUB}lava-server:${VERSION}

EXPOSE 80
EXPOSE 5500
EXPOSE 5555
EXPOSE 5556

# Copy lava settings
COPY settings.conf /etc/lava-server/settings.conf
COPY env.yaml /etc/lava-server/env.yaml
COPY lava-coordinator.conf /etc/lava-coordinator/lava-coordinator.conf

# Add the provisionning script
COPY admin.sh /root/entrypoint.d/
#ENTRYPOINT ["/root/entrypoint.sh"]
