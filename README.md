# AdventureWorks 2022 en Docker

Este proyecto permite levantar una instancia de SQL Server con la base AdventureWorks 2022 restaurada automáticamente.

---

## 🚀 Requisitos
- Tener **Docker Desktop** instalado:  
  👉 [Descargar Docker](https://www.docker.com/products/docker-desktop)  
- Tener instalado **SQL Server Management Studio (SSMS)** o **Azure Data Studio**:  
  👉 [Descargar SSMS](https://learn.microsoft.com/es-es/sql/ssms/download-sql-server-management-studio-ssms)

---

## 📂 Preparar archivos

1. **Descargar el backup oficial (.bak)**
   - Link oficial OLTP:  
     👉 [AdventureWorks2022.bak](https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak)

2. **Colocar el archivo `.bak`** en la carpeta `adventureworks-docker` junto a:
adventureworks-docker/
├─ docker-compose.yml
├─ Dockerfile
├─ entrypoint.sh
├─ restore.sql
└─ AdventureWorks2022.bak <-- aquí

---

## ⚡ Pasos para levantar la base

1. **Abrir una terminal** en la carpeta `adventureworks-docker`

2. **Ejecutar el contenedor**
```powershell
docker-compose up -d --build

---

Abrir SSMS o Azure Data Studio y conectarse:

Servidor: localhost,1433

Usuario: sa

Contraseña: TuPasswordSeguro123!