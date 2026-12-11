#!/usr/bin/env bash
# Prepares the local PostgreSQL server for Notebook 03.
# Runs automatically at every start of the Codespace and can
# also be run manually: bash .devcontainer/postgres.sh
# All steps are idempotent (existing data remain untouched).

set -euo pipefail

DB_NAME="arm_verkehr_zuerich"
DB_USER="$(whoami)"

# 1. Install PostgreSQL if it is missing
if ! command -v pg_lsclusters >/dev/null 2>&1; then
    echo "Installing PostgreSQL ..."
    sudo apt-get update -qq
    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
        postgresql postgresql-contrib
fi

# 2. Create a database cluster if none exists
if [ -z "$(pg_lsclusters -h)" ]; then
    PG_VERSION="$(ls /usr/lib/postgresql | sort -V | tail -n 1)"
    sudo pg_createcluster "$PG_VERSION" main
fi

# 3. Start all clusters (an already running cluster is fine)
pg_lsclusters -h | while read -r version cluster _; do
    sudo pg_ctlcluster "$version" "$cluster" start 2>/dev/null || true
done

# 4. Wait until the server accepts connections
for _ in $(seq 1 30); do
    sudo -u postgres pg_isready -q && break
    sleep 1
done
sudo -u postgres pg_isready

# 5. Create the database user and the database if missing
if ! sudo -u postgres psql -tAc \
    "SELECT 1 FROM pg_roles WHERE rolname = '${DB_USER}'" | grep -q 1; then
    sudo -u postgres createuser --login "$DB_USER"
fi

if ! sudo -u postgres psql -tAc \
    "SELECT 1 FROM pg_database WHERE datname = '${DB_NAME}'" | grep -q 1; then
    sudo -u postgres createdb --owner="$DB_USER" "$DB_NAME"
fi

echo "PostgreSQL is running. Database '${DB_NAME}' is ready."
