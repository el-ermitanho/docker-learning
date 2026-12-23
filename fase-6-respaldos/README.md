# Fase 6 - Respaldos y alertas

- Un volumen no es un respaldo: si se borran los datos, el volumen guarda ese borrado.
- Una copia solo es confiable si ya se probo restaurarla.
- `respaldo.sh` copia cada dia, reintenta al minuto si falla y conserva 7 dias.
- Regla 3-2-1: 3 copias, en 2 medios distintos y 1 fuera del lugar.
- `ApiCaida`: la API no contesta. `ApiConErrores`: contesta, pero con error 500.
- Prometheus detecta, Alertmanager avisa por Telegram.
- Una alarma tambien hay que probarla.
- Limite: si se apaga el PC, tampoco hay quien avise.

Restaurar una copia, desde `fase-3-compose/proyecto-fullstack`:

    docker compose exec -T db psql -q -U postgres < ../../fase-6-respaldos/copias/ARCHIVO.sql

Las alertas estan en `fase-4-seguridad/monitoreo`. Antes de levantarlo hay que crear
`secrets/telegram_token` y `secrets/telegram_chat`.
