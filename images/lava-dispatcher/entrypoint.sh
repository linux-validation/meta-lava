#!/bin/sh

echo "Upgrading to latest version"
cd /root/lava
git pull --rebase
cd -
cd /root/DummySys
git pull --rebase
cd -
echo "done"
echo

echo "Starting tftpd"
/etc/init.d/tftpd-hpa start

echo "Starting command"
exec "$@"
