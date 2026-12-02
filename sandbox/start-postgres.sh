#!/bin/sh
set -eu
v=$(pg_lsclusters -h | awk '{print $1}')
exec su postgres -c "/usr/lib/postgresql/$v/bin/postgres -D /var/lib/postgresql/$v/main -c config_file=/etc/postgresql/$v/main/postgresql.conf"
