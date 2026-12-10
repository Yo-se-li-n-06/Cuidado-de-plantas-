# Cuidado de Plantas — Proyecto Integrador de Base de Datos

**Estudiante:** Hernandez Alvarez Yoselin Sarai  
**Asignatura:** Taller de Base de Datos — Grupo 05SS  
**Carrera:** Ingeniería en Sistemas Computacionales  
**Institución:** Instituto Tecnológico de Ensenada  
**Docente:** Ana Karen Prieto Parra

## ¿En qué consiste el proyecto?

El repositorio comenzó como una guía sencilla sobre el cuidado de diferentes plantas: riego, luz solar y cuidados necesarios para mantenerlas saludables. Para el Proyecto Integrador de Taller de Base de Datos, el tema se amplía a un sistema académico para organizar plantas, especies y su historial de cuidados.

## Alcance de la base de datos

- Catálogo de especies con luz recomendada y frecuencia de riego.
- Registro de plantas por ubicación y estado.
- Historial de riego, fertilización, poda y otras actividades.
- Consultas y reportes de cuidados y especies.
- Roles de acceso, transacciones y objetos SQL.
- Cliente Java/JDBC como propuesta de conectividad.

## Archivos del proyecto

- `docs/DIAGRAMA_ER.md`: diagrama entidad-relación preliminar.
- `docs/U6A5_Avance_1.pdf`: avance previo.
- `docs/U6A6_Avance_2.pdf`: avance actualizado de esta entrega.
- `sql/01_DDL_Esquema_y_Alter.sql`: esquema, restricciones e índices.
- `sql/02_DML_Datos_y_Consultas.sql`: datos de muestra, consultas y vistas.
- `sql/03_Seguridad_Roles_Usuarios.sql`: roles y privilegios.
- `sql/04_Pruebas_Concurrencia.sql`: guion para probar dos sesiones.
- `sql/05_SQL_Procedural.sql`: función, procedimiento y trigger.
- `06_Aplicacion_Huesped/`: cliente Java/JDBC y comparativa ODBC/ADO.NET/JDBC.

## Cómo revisar o probar

Los scripts se deben ejecutar en MySQL 8.0.16 o posterior, en el orden 01, 02, 03 y 05. Las pruebas de concurrencia del archivo 04 se realizan manualmente en dos sesiones distintas. Consulta `06_Aplicacion_Huesped/README.md` para configurar Java/JDBC. No se requieren credenciales en el repositorio.

## Estado del proyecto

El reporte está en `docs/Reporte_Final.pdf` y las capturas en `docs/evidencias/` (instalación de MySQL 8, esquema, datos, vistas, roles, REVOKE, acceso denegado, transacción, rutinas y proyecto Java).

Aún sin evidencia: prueba de dos sesiones, resultados de las rutinas y salida del cliente Java.

## Seguridad

No publiques contraseñas, archivos `.env`, datos privados ni capturas que muestren credenciales. Configura las credenciales de Java mediante variables de entorno locales.
