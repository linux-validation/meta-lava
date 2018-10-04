FROM debian:stretch-backports

LABEL maintainer="Rémi Duraffort <remi.duraffort@linaro.org>"

ENV DEBIAN_FRONTEND noninteractive

# Install some dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends --yes python3 && \
    apt-get clean

# Entry point
COPY entrypoint.sh /root/
ENTRYPOINT ["/root/entrypoint.sh"]
