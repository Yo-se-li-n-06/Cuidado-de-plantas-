-- Unidad 4: pruebas manuales en dos ventanas SQL (Sesión A y Sesión B).
-- Usa una planta existente, por ejemplo id_planta=1. No ejecutes todo en una sola sesión.

-- PRUEBA 1: bloqueo pesimista de la misma planta.
-- SESIÓN A: ejecuta y deja la transacción abierta.
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT id_planta,nombre FROM cuidado_plantas.plantas WHERE id_planta=1 FOR UPDATE;
-- Mantén esta sesión abierta mientras pruebas la Sesión B.

-- SESIÓN B: esta consulta debe esperar mientras A retenga el bloqueo.
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT id_planta,nombre FROM cuidado_plantas.plantas WHERE id_planta=1 FOR UPDATE;
-- Regresa a A y ejecuta COMMIT; luego B debe continuar. Finaliza B con ROLLBACK.

-- PRUEBA 2: aislamiento y lecturas repetibles.
-- Sesión A:
-- SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
-- START TRANSACTION;
-- SELECT estado FROM cuidado_plantas.plantas WHERE id_planta=1;
-- Sesión B, en otra ventana:
-- UPDATE cuidado_plantas.plantas SET estado='RECUPERACION' WHERE id_planta=1;
-- COMMIT;
-- Repite el SELECT en A antes de cerrar transacción: REPEATABLE READ conserva la lectura de la transacción.
-- En A ejecuta COMMIT. Una nueva consulta verá el cambio. Restablece el estado original si fue modificado.

-- PRUEBA 3: control explícito y reversión.
-- START TRANSACTION;
-- UPDATE cuidado_plantas.plantas SET ubicacion='Ubicación temporal' WHERE id_planta=1;
-- SELECT ubicacion FROM cuidado_plantas.plantas WHERE id_planta=1;
-- ROLLBACK;
-- Verifica que la ubicación volvió a su valor anterior.

-- Registra en el reporte: isolation level, hora, orden de pasos, qué sesión esperó y resultado.
-- Toma capturas reales de ambas sesiones; oculta cualquier credencial antes de subirlas.
