#!/bin/sh
# Starts the core. The data folder is the volume /var/lib/spider-vpn.
# The first start opens the panel and the proxy to the network
# (spider-vpn-core -setup-server) and prints the logins.
set -eu

data=/var/lib/spider-vpn
mkdir -p "$data"
if [ ! -f "$data/config.json" ]; then
  spider-vpn-core -data-dir "$data" -setup-server=-
fi
exec spider-vpn-core -plain -data-dir "$data"
