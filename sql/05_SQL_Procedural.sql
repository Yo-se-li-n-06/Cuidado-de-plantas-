-- =====================================================================
-- Unidad 5: SQL procedural (funciones, procedimientos y triggers)
-- Ejecutar DESPUÉS de los scripts 01, 02 y 03, como administrador.
-- =====================================================================
USE cuidado_plantas;
DELIMITER //

-- ---------------------------------------------------------------------
-- 5.2 FUNCIONES deterministas
-- ---------------------------------------------------------------------
DROP FUNCTION IF EXISTS fn_calcular_proximo_riego//
CREATE FUNCTION fn_calcular_proximo_riego(p_ultimo_riego DATE, p_intervalo_dias INT)
RETURNS DATE
DETERMINISTIC
NO SQL
BEGIN
  IF p_ultimo_riego IS NULL OR p_intervalo_dias IS NULL OR p_intervalo_dias <= 0 THEN
    RETURN NULL;
  END IF;
  RETURN DATE_ADD(p_ultimo_riego, INTERVAL p_intervalo_dias DAY);
END//

-- Importe de insumos con descuento (%) e IVA 16 %
DROP FUNCTION IF EXISTS fn_calcular_costo_insumo//
CREATE FUNCTION fn_calcular_costo_insumo(p_precio DECIMAL(10,2), p_cantidad INT, p_descuento DECIMAL(5,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
NO SQL
BEGIN
  DECLARE v_subtotal DECIMAL(12,2);
  SET v_subtotal = (p_precio * p_cantidad) * (1 - (p_descuento / 100));
  RETURN ROUND(v_subtotal * 1.16, 2);
END//

-- ---------------------------------------------------------------------
-- 5.1 STORED PROCEDURES transaccionales
-- ---------------------------------------------------------------------
-- (a) Registrar un cuidado (lo invoca el cliente Java por JDBC)
DROP PROCEDURE IF EXISTS sp_registrar_cuidado//
CREATE PROCEDURE sp_registrar_cuidado(
  IN p_id_planta INT,
  IN p_id_tipo_cuidado INT,
  IN p_id_usuario INT,
  IN p_cantidad DECIMAL(8,2),
  IN p_nota VARCHAR(250),
  OUT p_mensaje VARCHAR(150)
)
BEGIN
  DECLARE v_estado VARCHAR(20) DEFAULT NULL;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_mensaje = 'ERROR: operación revertida; revisa IDs y restricciones.';
  END;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_estado = NULL;

  START TRANSACTION;
  SELECT estado INTO v_estado FROM plantas WHERE id_planta = p_id_planta FOR UPDATE;
  IF v_estado IS NULL OR v_estado = 'BAJA' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La planta no existe o está dada de baja';
  END IF;
  INSERT INTO registro_cuidado(id_planta,id_tipo_cuidado,id_usuario,cantidad,unidad,nota)
  VALUES (p_id_planta,p_id_tipo_cuidado,p_id_usuario,p_cantidad,NULL,p_nota);
  COMMIT;
  SET p_mensaje = 'OK: cuidado registrado y confirmado.';
END//

-- (b) Usar un insumo en un cuidado: valida y descuenta stock con bloqueo FOR UPDATE
DROP PROCEDURE IF EXISTS sp_usar_insumo//
CREATE PROCEDURE sp_usar_insumo(
  IN p_id_registro INT,
  IN p_id_insumo INT,
  IN p_cantidad INT,
  OUT p_mensaje VARCHAR(150)
)
BEGIN
  DECLARE v_stock INT DEFAULT NULL;
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    SET p_mensaje = 'ERROR: transacción revertida por fallo SQL o restricción.';
  END;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_stock = NULL;

  IF p_cantidad IS NULL OR p_cantidad <= 0 THEN
    SET p_mensaje = 'RECHAZADO: la cantidad debe ser mayor que cero.';
  ELSE
    START TRANSACTION;
    SELECT stock_actual INTO v_stock FROM insumos WHERE id_insumo = p_id_insumo FOR UPDATE;
    IF v_stock IS NULL THEN
      ROLLBACK;
      SET p_mensaje = 'RECHAZADO: el insumo no existe.';
    ELSEIF v_stock >= p_cantidad THEN
      UPDATE insumos SET stock_actual = stock_actual - p_cantidad WHERE id_insumo = p_id_insumo;
      INSERT INTO uso_insumo (id_registro,id_insumo,cantidad) VALUES (p_id_registro,p_id_insumo,p_cantidad);
      COMMIT;
      SET p_mensaje = 'ÉXITO: insumo utilizado y stock actualizado.';
    ELSE
      ROLLBACK;
      SET p_mensaje = CONCAT('RECHAZADO: stock insuficiente (disponible: ', v_stock, ').');
    END IF;
  END IF;
END//

-- ---------------------------------------------------------------------
-- 5.3 TRIGGERS
-- ---------------------------------------------------------------------
-- (a) Auditoría de cada cuidado registrado
DROP TRIGGER IF EXISTS trg_auditar_registro_cuidado//
CREATE TRIGGER trg_auditar_registro_cuidado
AFTER INSERT ON registro_cuidado
FOR EACH ROW
BEGIN
  INSERT INTO bitacora_auditoria(tabla_afectada,accion,descripcion,usuario_bd)
  VALUES ('registro_cuidado','INSERT',
          CONCAT('Registro ',NEW.id_registro,'; planta=',NEW.id_planta,'; tipo=',NEW.id_tipo_cuidado),
          USER());
END//

-- (b) Auditoría de cambios de precio y de stock en insumos
DROP TRIGGER IF EXISTS trg_auditar_cambio_insumo//
CREATE TRIGGER trg_auditar_cambio_insumo
AFTER UPDATE ON insumos
FOR EACH ROW
BEGIN
  IF OLD.precio_unitario <> NEW.precio_unitario THEN
    INSERT INTO bitacora_auditoria(tabla_afectada,accion,descripcion,usuario_bd)
    VALUES ('insumos','UPDATE_PRECIO',
            CONCAT('SKU ',NEW.clave_sku,': $',OLD.precio_unitario,' -> $',NEW.precio_unitario),
            USER());
  END IF;
  IF OLD.stock_actual <> NEW.stock_actual THEN
    INSERT INTO bitacora_auditoria(tabla_afectada,accion,descripcion,usuario_bd)
    VALUES ('insumos','UPDATE_STOCK',
            CONCAT('SKU ',NEW.clave_sku,': stock ',OLD.stock_actual,' -> ',NEW.stock_actual),
            USER());
  END IF;
END//

-- (c) Control: no permitir cuidados sobre plantas dadas de baja
DROP TRIGGER IF EXISTS trg_validar_cuidado_planta//
CREATE TRIGGER trg_validar_cuidado_planta
BEFORE INSERT ON registro_cuidado
FOR EACH ROW
BEGIN
  DECLARE v_estado VARCHAR(20) DEFAULT NULL;
  SELECT estado INTO v_estado FROM plantas WHERE id_planta = NEW.id_planta;
  IF v_estado = 'BAJA' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No se pueden registrar cuidados en una planta dada de baja';
  END IF;
END//
DELIMITER ;

-- ---------------------------------------------------------------------
-- Vista que usa la función de próximo riego (fechas de riego pendientes)
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_proximo_riego AS
SELECT p.id_planta, p.nombre AS planta, e.nombre_comun AS especie,
       DATE(MAX(r.fecha_cuidado)) AS ultimo_riego,
       fn_calcular_proximo_riego(DATE(MAX(r.fecha_cuidado)), e.intervalo_riego_dias) AS proximo_riego
FROM plantas p
JOIN especies e ON e.id_especie = p.id_especie
LEFT JOIN registro_cuidado r ON r.id_planta = p.id_planta AND r.id_tipo_cuidado = 1
WHERE p.estado <> 'BAJA'
GROUP BY p.id_planta, p.nombre, e.nombre_comun, e.intervalo_riego_dias;

-- ---------------------------------------------------------------------
-- Permisos requeridos por el cliente JDBC y por los cuidadores
-- ---------------------------------------------------------------------
GRANT EXECUTE ON PROCEDURE cuidado_plantas.sp_registrar_cuidado TO 'rol_cuidador';
GRANT EXECUTE ON PROCEDURE cuidado_plantas.sp_usar_insumo TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.vw_proximo_riego TO 'rol_cuidador';
GRANT SELECT ON cuidado_plantas.vw_proximo_riego TO 'rol_lector';

-- ---------------------------------------------------------------------
-- PRUEBAS (descomenta y ejecuta; guarda capturas del resultado)
-- ---------------------------------------------------------------------
-- SELECT fn_calcular_proximo_riego(CURDATE(), 7) AS proximo_riego;
-- SELECT fn_calcular_costo_insumo(89.50, 2, 10.00) AS importe_con_iva;   -- 186.88
-- SELECT * FROM vw_proximo_riego ORDER BY proximo_riego;
--
-- CALL sp_registrar_cuidado(1,1,2,0.25,'Prueba académica',@m1);   SELECT @m1;   -- OK
-- CALL sp_registrar_cuidado(999,1,2,0.25,'Planta inexistente',@m2); SELECT @m2; -- ERROR / revertido
--
-- CALL sp_usar_insumo(4,3,2,@m3);   SELECT @m3;    -- ÉXITO (insumo 3, stock 30)
-- CALL sp_usar_insumo(4,15,5,@m4);  SELECT @m4;    -- RECHAZADO: stock insuficiente
--
-- UPDATE insumos SET precio_unitario = 99.00 WHERE id_insumo = 1;   -- dispara trg_auditar_cambio_insumo
-- SELECT * FROM bitacora_auditoria ORDER BY id_evento DESC;
