-- Unidad 5: función, procedimiento almacenado transaccional y trigger.
USE cuidado_plantas;
DELIMITER //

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
  SELECT estado INTO v_estado FROM plantas WHERE id_planta=p_id_planta FOR UPDATE;
  IF v_estado IS NULL OR v_estado='BAJA' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='La planta no existe o está dada de baja';
  END IF;
  INSERT INTO registro_cuidado(id_planta,id_tipo_cuidado,id_usuario,cantidad,unidad,nota)
  VALUES(p_id_planta,p_id_tipo_cuidado,p_id_usuario,p_cantidad,NULL,p_nota);
  COMMIT;
  SET p_mensaje = 'OK: cuidado registrado y confirmado.';
END//

DROP TRIGGER IF EXISTS trg_auditar_registro_cuidado//
CREATE TRIGGER trg_auditar_registro_cuidado
AFTER INSERT ON registro_cuidado
FOR EACH ROW
BEGIN
  INSERT INTO bitacora_auditoria(tabla_afectada,accion,descripcion,usuario_bd)
  VALUES('registro_cuidado','INSERT',
    CONCAT('Registro ',NEW.id_registro,'; planta=',NEW.id_planta,'; tipo=',NEW.id_tipo_cuidado),
    CURRENT_USER());
END//
DELIMITER ;

-- Permisos requeridos por el cliente JDBC; ejecutar después de crear la vista (02) y el rol (03).
GRANT SELECT ON cuidado_plantas.vw_ultimos_cuidados TO 'rol_cuidador';
GRANT EXECUTE ON PROCEDURE cuidado_plantas.sp_registrar_cuidado TO 'rol_cuidador';

-- Pruebas locales (ID de muestra; el OUT debe indicar éxito).
-- SELECT fn_calcular_proximo_riego(CURDATE(),7) AS proximo_riego;
-- CALL sp_registrar_cuidado(1,1,2,0.25,'Prueba académica',@respuesta);
-- SELECT @respuesta;
-- SELECT * FROM bitacora_auditoria ORDER BY id_evento DESC;
