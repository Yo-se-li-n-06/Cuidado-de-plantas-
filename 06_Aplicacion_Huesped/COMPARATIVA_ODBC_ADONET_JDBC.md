# Cuadro comparativo: ODBC, ADO.NET y JDBC (Unidad 6.1)

| Aspecto | ODBC | ADO.NET | JDBC |
|---|---|---|---|
| **Qué es** | Interfaz estándar (API en C) para acceder a bases de datos desde cualquier lenguaje que pueda llamarla. | Conjunto de clases de acceso a datos del framework .NET. | API estándar de Java (paquete `java.sql`) para acceder a bases de datos relacionales. |
| **Funcionamiento** | La aplicación llama al *Driver Manager*, que carga el driver del fabricante según el DSN o cadena de conexión; el driver traduce las llamadas al protocolo del SGBD. | La aplicación usa `Connection`, `Command`, `DataReader` y `DataAdapter` del proveedor de datos elegido, que se comunica con el SGBD. | La aplicación usa `DriverManager` o `DataSource` para obtener una `Connection`; el driver JDBC traduce `Statement`, `PreparedStatement` y `CallableStatement` al protocolo del SGBD. |
| **Plataforma / lenguajes** | Windows, Linux y macOS; C, C++, Python, PHP, Excel, Power BI y muchos más. | .NET (C#, VB.NET, F#); hoy multiplataforma con .NET moderno. | Cualquier sistema con JVM; Java, Kotlin, Scala. |
| **Tipo de controlador** | Driver ODBC del fabricante, instalado y configurado en el sistema (DSN). | Proveedor administrado (por ejemplo, MySqlConnector, SqlClient); ADO.NET también puede usar OLE DB u ODBC como puente. | Cuatro tipos: 1 (puente JDBC-ODBC, obsoleto), 2 (API nativa), 3 (middleware) y 4 (Java puro). MySQL Connector/J es **tipo 4**. |
| **Ventajas** | Muy portable entre motores; lo soportan herramientas de análisis y hojas de cálculo. | Integración nativa con C#; manejo de datos desconectados (`DataSet`). | Portable (Java + driver); no requiere instalar nada fuera del `.jar`; amplio soporte para procedimientos almacenados. |
| **Limitaciones** | Requiere instalar y configurar el driver en cada equipo; capa adicional que puede ser más lenta. | Ligado al ecosistema .NET. | Ligado a Java; hay que incluir el driver correcto en cada proyecto. |
| **Caso de uso típico** | Conectar Excel, Power BI o aplicaciones heterogéneas a un SGBD. | Aplicaciones de escritorio o web hechas en C#/.NET. | Aplicaciones Java: escritorio, servidores web, Android (con restricciones). |
| **Uso en este proyecto** | Alternativa para conectar herramientas de reportes. | No se usa (el cliente no es C#). | **Es el elegido**: el cliente Java consulta la vista con `PreparedStatement` e invoca `sp_registrar_cuidado` con `CallableStatement`. |

En los tres casos las credenciales deben gestionarse fuera del repositorio y las consultas con parámetros evitan concatenar datos del usuario en el SQL (prevención de inyección SQL).
