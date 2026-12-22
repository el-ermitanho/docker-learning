#!/bin/sh
export PGPASSWORD="$(cat /run/secrets/db_password)"
while true; do
  archivo="/copias/notas-$(date +%Y%m%d-%H%M%S).sql"
  if pg_dump --clean --if-exists > "$archivo.tmp"; then
    mv "$archivo.tmp" "$archivo"
    echo "OK $archivo"
  else
    rm -f "$archivo.tmp"
    echo "FALLO la copia"
    sleep 60
    continue
  fi
  find /copias -name 'notas-*.sql' -mtime +7 -delete
  sleep "$CADA_SEGUNDOS"
done
