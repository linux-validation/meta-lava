#!/bin/sh

echo "Upgrading to latest version"
cd /root/lava-dispatcher
git pull
cd -
cd /root/DummySys
git pull
cd -
echo "done"
echo

echo "Starting tftpd"
/etc/init.d/tftpd-hpa start

echo "Starting command"
exec "$@"
