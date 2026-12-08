#! /bin/bash
# Apply or roll back the SQL migrations in migration/.
# The API also creates its tables on startup; this script is for manual control.
#
# Usage:
#   DB_USER=censos DB_PASSWORD=secret DB_NAME=CENSOS ./artemis.sh create
#   DB_USER=censos DB_PASSWORD=secret DB_NAME=CENSOS ./artemis.sh drop

set -euo pipefail

DB_USER="${DB_USER:-censos}"
DB_NAME="${DB_NAME:-CENSOS}"
: "${DB_PASSWORD:?Set DB_PASSWORD before running this script}"

run() {
	local sql_file="$1"
	local i=1

	for dir in migration/*/; do
		[ -d "$dir" ] || continue
		echo "[+] running migration $i: $dir"
		mariadb --user="$DB_USER" --password="$DB_PASSWORD" "$DB_NAME" < "$dir/$sql_file"
		i=$((i + 1))
	done
}

case "${1:-}" in
	create) run up.sql ;;
	drop) run down.sql ;;
	*) echo "Usage: $0 {create|drop}"; exit 1 ;;
esac
