# Comparativa de conectividad

| Tecnología | Ecosistema / uso típico | Controlador | Caso de uso en este proyecto |
|---|---|---|---|
| ODBC | Interfaz estándar disponible en varios lenguajes y sistemas; permite cambiar de motor usando un driver configurado. | Driver ODBC del fabricante del SGBD y DSN/configuración ODBC. | Alternativa para conectar herramientas de análisis o clientes heterogéneos. |
| ADO.NET | Acceso a datos del ecosistema .NET, especialmente C#. | Proveedor administrado, por ejemplo MySqlConnector o proveedor compatible. | Alternativa si el cliente se implementa en C#; no es el cliente elegido aquí. |
| JDBC | API estándar de Java para conexión a bases de datos. | Driver JDBC, en este caso MySQL Connector/J. | Cliente Java que consulta la vista con `PreparedStatement` e invoca el procedimiento con `CallableStatement`. |

La aplicación de esta propuesta utiliza JDBC. En los tres casos las credenciales deben gestionarse fuera del repositorio y las consultas con parámetros deben evitar concatenar entradas del usuario en SQL.
