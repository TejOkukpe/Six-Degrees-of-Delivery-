#!/bin/bash
# Runs once, when the postgres container initializes an empty data volume.
# Restores the Olist dump (custom format) into $POSTGRES_DB.
set -e
echo "Restoring /tmp/olist.dump into $POSTGRES_DB ..."
pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" --no-owner --no-privileges /tmp/olist.dump
echo "Restore complete."
