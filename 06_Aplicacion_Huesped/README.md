# Cliente Java/JDBC

## Requisitos

- JDK 17
- Maven 3.8+
- MySQL local con la base `cuidado_plantas` creada y scripts 01, 02 y 05 ejecutados

## Credenciales seguras (Windows PowerShell)

Abre una terminal nueva, configura variables de entorno en esa terminal (usa el usuario local que creaste en el script de seguridad):

```powershell
$env:DB_URL = 'jdbc:mysql://localhost:3306/cuidado_plantas?serverTimezone=UTC'
$env:DB_USER = 'tu_usuario_local'
$env:DB_PASSWORD = 'tu_contrasena_local'
```

No guardes esos valores en el código, en un archivo que vayas a subir ni en capturas.

## Compilar y ejecutar

Desde esta carpeta:

```powershell
mvn package
mvn exec:java -Dexec.mainClass="mx.itei.cuidadoplantas.ClienteCuidadoPlantas" -Dexec.args="1 1 2 0.25 Prueba"
```

El programa consulta la vista con `PreparedStatement` e invoca el procedimiento con `CallableStatement`, mostrando el parámetro OUT. Para una instalación limpia, primero crea una cuenta MySQL local con permisos para consultar la vista e invocar el procedimiento. No pruebes con una cuenta sin privilegios administrativos si todavía no otorgaste permisos de ejecución de rutina.

La conexión y el comando se deben probar en el equipo local; adjunta captura real de la salida y elimina cualquier contraseña de la imagen antes de subirla.
