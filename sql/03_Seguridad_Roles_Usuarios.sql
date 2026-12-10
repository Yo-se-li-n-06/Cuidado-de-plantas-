-- Unidad 3: ejecutar como administrador de MySQL.
-- Asegúrate de usar MySQL 8 y privilegios administrativos.
USE cuidado_plantas;

CREATE ROLE IF NOT EXISTS 'rol_admin_bd';
CREATE ROLE IF NOT EXISTS 'rol_cuidador';
CREATE ROLE IF NOT EXISTS 'rol_lector';

GRANT ALL PRIVILEGES ON cuidado_plantas.* TO 'rol_admin_bd';
GRANT SELECT ON cuidado_plantas.especies TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.tipos_cuidado TO 'rol_cuidador';
GRANT SELECT, INSERT ON cuidado_plantas.registro_cuidado TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.plantas TO 'rol_cuidador';
GRANT UPDATE (ubicacion, estado, notas_generales) ON cuidado_plantas.plantas TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.* TO 'rol_lector';

-- Crear cuentas reales solo en MySQL local.
-- Reemplaza USERNAME y la contraseña por valores fuertes y NO subas la contraseña al repositorio.
-- Ejecuta estas sentencias manualmente, no guardes secretos en este archivo:
-- CREATE USER 'admin_local'@'localhost' IDENTIFIED BY 'REEMPLAZAR_LOCALMENTE';
-- GRANT 'rol_admin_bd' TO 'admin_local'@'localhost';
-- SET DEFAULT ROLE 'rol_admin_bd' TO 'admin_local'@'localhost';
-- CREATE USER 'cuidador_local'@'localhost' IDENTIFIED BY 'REEMPLAZAR_LOCALMENTE';
-- GRANT 'rol_cuidador' TO 'cuidador_local'@'localhost';
-- SET DEFAULT ROLE 'rol_cuidador' TO 'cuidador_local'@'localhost';
-- CREATE USER 'lector_local'@'localhost' IDENTIFIED BY 'REEMPLAZAR_LOCALMENTE';
-- GRANT 'rol_lector' TO 'lector_local'@'localhost';
-- SET DEFAULT ROLE 'rol_lector' TO 'lector_local'@'localhost';

-- Prueba positiva como cuidador: debe devolver resultados.
-- SELECT * FROM cuidado_plantas.plantas;
-- Prueba negativa: un cuidador no debe poder borrar especies.
-- DELETE FROM cuidado_plantas.especies WHERE id_especie=1;
-- Guarda una captura del error de privilegios, ocultando usuario/contraseña si aparecen.
