#!/bin/sh
set -eu
export PATH="$PWD/node_modules/.bin:$PATH"
# check-db applies the Prisma migrations (which also create the built-in admin user).
node scripts/check-db.js
export HOSTNAME=0.0.0.0 PORT=3000
exec next start -H 0.0.0.0 -p 3000
