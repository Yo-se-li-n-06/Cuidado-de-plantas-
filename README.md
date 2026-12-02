# Cuidado de Plantas — Proyecto Integrador de Base de Datos

**Estudiante:** Hernandez Alvarez Yoselin Sarai  
**Asignatura:** Taller de Base de Datos — Grupo 05SS  
**Carrera:** Ingeniería en Sistemas Computacionales  
**Institución:** Instituto Tecnológico de Ensenada  
**Docente:** Ana Karen Prieto Parra

## ¿En qué consiste el proyecto?

El repositorio comenzó como una guía sencilla sobre el cuidado de diferentes plantas: riego, luz solar y cuidados necesarios para mantenerlas saludables. Para el Proyecto Integrador de Taller de Base de Datos, el tema se amplió a un sistema de base de datos relacional (MySQL 8) que organiza especies, plantas, historial de cuidados e inventario de insumos (fertilizantes, sustratos, macetas), con control de acceso, transacciones, rutinas almacenadas y un cliente Java/JDBC.

## Alcance de la base de datos

- Catálogo de **especies** con luz recomendada, frecuencia de riego y humedad.
- Registro de **plantas** por ubicación y estado.
- Historial de **cuidados** (riego, fertilización, poda, trasplante, limpieza, revisión).
- **Inventario de insumos** y su consumo por cuidado (recurso compartido para probar concurrencia).
- **Bitácora de auditoría** alimentada por triggers.
- Roles de acceso, transacciones, función, procedimientos y triggers.
- Cliente Java/JDBC que consulta una vista e invoca un procedimiento almacenado.

## Estructura del repositorio

| Ruta | Contenido |
|---|---|
| `sql/01_DDL_Esquema_y_Alter.sql` | Unidad 1: esquema (7 tablas), constraints, ALTER TABLE e índices |
| `sql/02_DML_Datos_y_Consultas.sql` | Unidad 2: datos, UPDATE/DELETE, consultas, JOINs, subconsultas, UNION y vistas |
| `sql/03_Seguridad_Roles_Usuarios.sql` | Unidad 3: roles, usuarios, GRANT/REVOKE y pruebas de acceso |
| `sql/04_Pruebas_Concurrencia.sql` | Unidad 4: guion de dos sesiones (aislamiento, bloqueos, COMMIT/ROLLBACK/SAVEPOINT) |
| `sql/05_SQL_Procedural.sql` | Unidad 5: funciones, procedimientos y triggers |
| `06_Aplicacion_Huesped/` | Unidad 6: cliente Java/JDBC y cuadro comparativo ODBC/ADO.NET/JDBC |
| `docs/DIAGRAMA_ER.md` | Diagrama entidad-relación |
| `docs/` | PDF de los avances (U6A5 y U6A6) |
| `docs/evidencias/` | Capturas de ejecución (se agregan conforme se realizan las pruebas) |

## Cómo revisar o probar

Requiere **MySQL 8.0.16 o posterior**. Ejecuta los scripts en este orden: `01`, `02`, `03` y `05` (como administrador). El `04` se prueba manualmente en dos ventanas SQL. Para el cliente Java consulta `06_Aplicacion_Huesped/README.md`. No se incluyen credenciales reales en el repositorio: las contraseñas de `03_Seguridad_Roles_Usuarios.sql` son marcadores que debes cambiar localmente.

## Estado del avance

- Scripts 01 a 05 y cliente Java: redactados y completos respecto a los requerimientos de las seis unidades.
- Una versión previa de los scripts 01, 02, 03 y 05 se ejecutó en MariaDB 13.0.2.
- **Pendiente:** ejecutar la versión actual en MySQL 8, realizar las pruebas de concurrencia y de acceso denegado, compilar el cliente JDBC y guardar las capturas en `docs/evidencias/`.

## Seguridad

No publiques contraseñas, archivos `.env`, datos privados ni capturas que muestren credenciales. Las credenciales de Java se configuran con variables de entorno locales.
