# Fase 7 - Kubernetes

- Se declara lo que se quiere y Kubernetes compara sin parar con lo que hay.
- Pod: lo que se ejecuta. Deployment: mantiene las copias. Service: direccion fija.
- StatefulSet: para lo que guarda datos; cada copia tiene su propio disco.
- `livenessProbe` falla: reinicia. `readinessProbe` falla: deja de enviar visitas.
- Sin base de datos, la API queda en 0/1 pero no se reinicia: reiniciarla no ayudaria.
- Una version mala no tumba el servicio: las copias viejas siguen hasta que la nueva funcione.
- Un Secret evita escribir la contrasena en el repo, pero no la cifra por defecto.

Desplegar, desde `fase-7-kubernetes/02-notas`:

    P=../../fase-3-compose/proyecto-fullstack
    kubectl create namespace notas
    kubectl config set-context --current --namespace=notas
    kubectl create secret generic notas-db --from-file=db_password=$P/secrets/db_password.txt
    kubectl create configmap tablas --from-file=init.sql=$P/db/init.sql
    kubectl apply -f db.yaml -f api.yaml
