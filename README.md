# AdventureWorks 2022 en Docker

Este proyecto permite levantar una instancia de SQL Server con la base AdventureWorks 2022 restaurada automáticamente.

---

## 🚀 Requisitos
- Tener **Docker Desktop** instalado:  
  👉 [Descargar Docker](https://www.docker.com/products/docker-desktop)  
- Tener instalado **SQL Server Management Studio (SSMS)** o **Azure Data Studio**:
  👉 [Descargar SSMS](https://learn.microsoft.com/es-es/sql/ssms/download-sql-server-management-studio-ssms)

---

## ⚡ Pasos para levantar la base

1. **Abrir una terminal** en la carpeta `adventureworks-docker`

2. **Ejecutar el contenedor**
   ```powershell
   docker-compose up -d --build

🌐 Link oficial OLTP AdventureWorks 2022
👉 Descargar AdventureWorks2022.bak (OLTP)

