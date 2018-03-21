FROM debian:stretch-backports

LABEL maintener="Rémi Duraffort <remi.duraffort@linaro.org>"

# Install some dependencies
RUN apt update
RUN apt install --no-install-recommends -y python3

# Entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
