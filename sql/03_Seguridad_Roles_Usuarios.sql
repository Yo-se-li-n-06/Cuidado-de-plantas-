-- =====================================================================
-- Unidad 3: Control de acceso (principio de mínimo privilegio)
-- Ejecutar como administrador de MySQL 8 (root), DESPUÉS de los scripts 01 y 02.
-- Las contraseñas de abajo son MARCADORES para práctica local:
-- cámbialas antes de ejecutar y NO subas tus contraseñas reales a GitHub.
-- =====================================================================
USE cuidado_plantas;

-- 3.1 / 3.4 Roles
CREATE ROLE IF NOT EXISTS 'rol_admin_bd';
CREATE ROLE IF NOT EXISTS 'rol_cuidador';
CREATE ROLE IF NOT EXISTS 'rol_lector';

-- Administrador: control total sobre la base del proyecto
GRANT ALL PRIVILEGES ON cuidado_plantas.* TO 'rol_admin_bd';

-- Cuidador: consulta catálogos/plantas, registra cuidados y usa insumos
GRANT SELECT ON cuidado_plantas.especies TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.tipos_cuidado TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.plantas TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.insumos TO 'rol_cuidador';
GRANT SELECT, INSERT ON cuidado_plantas.registro_cuidado TO 'rol_cuidador';
GRANT SELECT, INSERT ON cuidado_plantas.uso_insumo TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.vw_ultimos_cuidados TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.vw_resumen_cuidado_mensual TO 'rol_cuidador';
-- Permisos a nivel de COLUMNA (solo esas columnas se pueden modificar)
GRANT UPDATE (ubicacion, estado, notas_generales) ON cuidado_plantas.plantas TO 'rol_cuidador';
GRANT UPDATE (stock_actual) ON cuidado_plantas.insumos TO 'rol_cuidador';

-- Lector: solo consulta; no ve usuarios ni la bitácora de auditoría
GRANT SELECT ON cuidado_plantas.especies TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.tipos_cuidado TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.plantas TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.insumos TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.registro_cuidado TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.vw_ultimos_cuidados TO 'rol_lector';
GRANT SELECT ON cuidado_plantas.vw_resumen_cuidado_mensual TO 'rol_lector';

-- 3.2 Creación de usuarios y asignación de roles
CREATE USER IF NOT EXISTS 'admin_local'@'localhost'    IDENTIFIED BY 'CAMBIAR_CLAVE_ADMIN_1';
CREATE USER IF NOT EXISTS 'cuidador_local'@'localhost' IDENTIFIED BY 'CAMBIAR_CLAVE_CUIDADOR_1';
CREATE USER IF NOT EXISTS 'lector_local'@'localhost'   IDENTIFIED BY 'CAMBIAR_CLAVE_LECTOR_1';

GRANT 'rol_admin_bd' TO 'admin_local'@'localhost';
GRANT 'rol_cuidador' TO 'cuidador_local'@'localhost';
GRANT 'rol_lector'   TO 'lector_local'@'localhost';

SET DEFAULT ROLE 'rol_admin_bd' TO 'admin_local'@'localhost';
SET DEFAULT ROLE 'rol_cuidador' TO 'cuidador_local'@'localhost';
SET DEFAULT ROLE 'rol_lector'   TO 'lector_local'@'localhost';

-- 3.3 REVOKE: se otorga un permiso de más y se retira
GRANT DELETE ON cuidado_plantas.registro_cuidado TO 'rol_cuidador';
REVOKE DELETE ON cuidado_plantas.registro_cuidado FROM 'rol_cuidador';

SHOW GRANTS FOR 'rol_cuidador';
SHOW GRANTS FOR 'cuidador_local'@'localhost' USING 'rol_cuidador';

-- ---------------------------------------------------------------------
-- PRUEBAS DE ACCESO (conéctate con cada usuario en otra ventana y captura el resultado)
-- ---------------------------------------------------------------------
-- Como cuidador_local (debe FUNCIONAR):
--   SELECT * FROM cuidado_plantas.plantas;
--   UPDATE cuidado_plantas.plantas SET ubicacion='Patio' WHERE id_planta=2;
-- Como cuidador_local (debe ser DENEGADO, error 1142 / 1143):
--   DELETE FROM cuidado_plantas.especies WHERE id_especie=1;
--   UPDATE cuidado_plantas.plantas SET nombre='X' WHERE id_planta=2;   -- columna sin permiso
--   SELECT * FROM cuidado_plantas.bitacora_auditoria;
-- Como lector_local (debe ser DENEGADO):
--   INSERT INTO cuidado_plantas.plantas (id_especie,nombre,ubicacion) VALUES (1,'X','Y');
--   UPDATE cuidado_plantas.insumos SET stock_actual=0 WHERE id_insumo=1;
-- Guarda capturas ocultando cualquier contraseña.
