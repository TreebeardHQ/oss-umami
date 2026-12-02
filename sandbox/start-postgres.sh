#!/bin/sh
set -eu
v=$(ls /usr/lib/postgresql)
exec /usr/lib/postgresql/$v/bin/postgres -D /var/lib/umami-pg -c listen_addresses=127.0.0.1 -c unix_socket_directories=/tmp
