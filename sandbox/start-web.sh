#!/bin/sh
set -eu
# check-db applies the Prisma migrations (which also create the built-in admin user).
node scripts/check-db.js
export HOSTNAME=0.0.0.0 PORT=3000
exec node_modules/.bin/next start -H 0.0.0.0 -p 3000
