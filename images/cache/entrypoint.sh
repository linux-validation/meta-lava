#!/bin/sh
cd /root/cache || exit 1
python3 -m http.server 80
