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

echo "Starting lava-slave"
exec /usr/bin/lava-slave --log-file - --level DEBUG $@
