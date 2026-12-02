# Cliente Java/JDBC

## Requisitos

- JDK 17
- Maven 3.8+
- MySQL 8 local con la base `cuidado_plantas` creada y los scripts 01, 02, 03 y 05 ejecutados (el 03 crea el usuario `cuidador_local`; el 05 le da permiso para el procedimiento)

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

El programa consulta la vista con `PreparedStatement` e invoca el procedimiento con `CallableStatement`, mostrando el parámetro OUT. Usa `cuidador_local` como `DB_USER`: tiene permiso para consultar la vista e invocar el procedimiento.

La conexión y el comando se deben probar en el equipo local; adjunta captura real de la salida y elimina cualquier contraseña de la imagen antes de subirla.
