#!/bin/bash
<<<<<<< HEAD
# Runs once, when the postgres container initializes an empty data volume.
# Restores the Olist dump (custom format) into $POSTGRES_DB.
set -e
echo "Restoring /tmp/olist.dump into $POSTGRES_DB ..."
pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" --no-owner --no-privileges /tmp/olist.dump
echo "Restore complete."
=======
set -e
pg_restore -U "$POSTGRES_USER" -d "$POSTGRES_DB" --no-owner /tmp/olist.dump
>>>>>>> 6420eaa7eb7a4b96b7d4918a1d91914ac3be076b
