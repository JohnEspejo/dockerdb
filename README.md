# 🐳 AdventureWorks2022 en Docker con SQL Server

Este repositorio permite levantar **SQL Server 2022** con la base de datos **AdventureWorks2022** en Docker.  
Cada desarrollador puede correr su propio contenedor local y tener la base lista en 6 pasos.

---

## 📌 Paso 1: Instalar herramientas necesarias
1. **Docker Desktop**  
   - Descargar: https://www.docker.com/products/docker-desktop  
   - Verificar instalación:
     ```powershell
     docker --version
     ```

2. **SQL Server Management Studio (SSMS)** o **Azure Data Studio**  
   - SSMS: https://aka.ms/ssmsfullsetup  
   - ADS: https://learn.microsoft.com/es-es/sql/azure-data-studio/download-azure-data-studio

---

## 📌 Paso 2: Descargar AdventureWorks2022 (.bak)
1. Ir al sitio oficial:  
   https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure
2. Descargar **AdventureWorks2022.bak (OLTP)**.
3. Guardar el archivo `.bak` en la carpeta raíz de este repositorio.

---

## 📌 Paso 3: Clonar este repositorio
```powershell
git clone https://github.com/tuusuario/adventureworks-docker.git
cd adventureworks-docker

---

## 📌 Paso 4: Levantar SQL Server en Docker
1. Abrir terminal o PowerShell en la carpeta del proyecto.  
2. Ejecutar:
   ```powershell
   docker-compose up -d
3. Verificar si esta funcionando: 
    ```powershell
   docker ps

---

## 📌 Paso 5: Restaura la Base de datos AdventureWorks2022.bak
1. Comando para entrar en el contenedor
2. Ejecutar:
    ```powershell
   docker exec -it adventureworks-sql /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P TuPasswordSeguro123! -C
NOTA: COPIE Y PEGUE EL COMANDO IGUAL
3. Copie y pegue lo que se encuentra en el archivo init.sql

## 📌 Paso 6: Conectarse a la base de datos
Servidor: localhost,1433

Usuario: sa

Contraseña: TuPasswordSeguro123!



