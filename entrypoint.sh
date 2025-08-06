#!/bin/bash

# Iniciar SQL Server en segundo plano
/opt/mssql/bin/sqlservr &

# Esperar hasta que el puerto esté abierto
echo "Esperando a que SQL Server esté listo..."
until /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P $SA_PASSWORD -C -Q "SELECT 1" &> /dev/null
do
  sleep 5
done

echo "SQL Server está listo. Restaurando base de datos..."

# Restaurar base de datos
/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P $SA_PASSWORD -C -i /var/opt/mssql/backup/restore.sql

echo "Base de datos restaurada correctamente."

wait
