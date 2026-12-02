-- =====================================================================
-- Unidad 2: DML, consultas y vistas
-- Ejecutar DESPUÉS del script 01 y UNA sola vez.
-- Datos 100 % ficticios.
-- =====================================================================
USE cuidado_plantas;

-- ---------------------------------------------------------------------
-- 2.1 INSERT masivo (poblado inicial)
-- ---------------------------------------------------------------------
INSERT INTO especies (id_especie,nombre_comun,nombre_cientifico,horas_luz_diarias,intervalo_riego_dias,humedad_recomendada) VALUES
(1,'Monstera deliciosa','Monstera deliciosa',4,7,60),(2,'Poto','Epipremnum aureum',3,7,50),
(3,'Sansevieria','Dracaena trifasciata',5,18,35),(4,'Sábila','Aloe vera',6,14,35),
(5,'Cuna de Moisés','Spathiphyllum wallisii',3,5,65),(6,'Ficus lyrata','Ficus lyrata',6,7,50),
(7,'Cinta','Chlorophytum comosum',4,6,50),(8,'Jade','Crassula ovata',6,14,35),
(9,'Helecho espada','Nephrolepis exaltata',3,4,70),(10,'Lavanda','Lavandula angustifolia',8,7,40),
(11,'Romero','Salvia rosmarinus',8,7,40),(12,'Albahaca','Ocimum basilicum',6,3,55),
(13,'Orquídea mariposa','Phalaenopsis amabilis',3,7,65),(14,'Calatea','Goeppertia makoyana',3,5,70),
(15,'Cactus barril','Echinocactus grusonii',8,21,30);

INSERT INTO usuarios (id_usuario,nombre_usuario,nombre_completo,perfil) VALUES
(1,'cuidador01','Usuario de prueba 01','ADMIN'),(2,'cuidador02','Usuario de prueba 02','CUIDADOR'),
(3,'cuidador03','Usuario de prueba 03','LECTOR'),(4,'cuidador04','Usuario de prueba 04','CUIDADOR'),
(5,'cuidador05','Usuario de prueba 05','LECTOR'),(6,'cuidador06','Usuario de prueba 06','CUIDADOR'),
(7,'cuidador07','Usuario de prueba 07','LECTOR'),(8,'cuidador08','Usuario de prueba 08','CUIDADOR'),
(9,'cuidador09','Usuario de prueba 09','LECTOR'),(10,'cuidador10','Usuario de prueba 10','CUIDADOR'),
(11,'cuidador11','Usuario de prueba 11','LECTOR'),(12,'cuidador12','Usuario de prueba 12','CUIDADOR'),
(13,'cuidador13','Usuario de prueba 13','LECTOR'),(14,'cuidador14','Usuario de prueba 14','CUIDADOR'),
(15,'cuidador15','Usuario de prueba 15','LECTOR');

INSERT INTO tipos_cuidado (id_tipo_cuidado,nombre,descripcion) VALUES
(1,'RIEGO','Aplicación de agua'),(2,'FERTILIZACION','Aplicación de nutrientes'),
(3,'PODA','Retiro de hojas o ramas'),(4,'TRASPLANTE','Cambio de maceta o sustrato'),
(5,'LIMPIEZA','Limpieza de hojas'),(6,'REVISION','Inspección general');

INSERT INTO plantas (id_planta,id_especie,nombre,ubicacion,fecha_adquisicion,estado,notas_generales) VALUES
(1,1,'Monstera sala','Sala','2025-02-01','ACTIVA','Luz indirecta'),
(2,2,'Poto oficina','Oficina','2025-03-11','ACTIVA','Colgante'),
(3,3,'Sansevieria entrada','Entrada','2025-01-15','ACTIVA','Riego moderado'),
(4,4,'Sábila cocina','Cocina','2025-04-03','ACTIVA','Sol directo'),
(5,5,'Spath pasillo','Pasillo','2025-02-17','ACTIVA','Revisar humedad'),
(6,6,'Ficus ventana','Sala','2025-05-05','RECUPERACION','Observar hojas'),
(7,7,'Cinta escritorio','Oficina','2025-03-22','ACTIVA',NULL),
(8,8,'Jade terraza','Terraza','2025-01-09','ACTIVA','Buen drenaje'),
(9,9,'Helecho baño','Baño','2025-06-12','ACTIVA','Ambiente húmedo'),
(10,10,'Lavanda patio','Patio','2025-04-19','ACTIVA','Mucha luz'),
(11,11,'Romero patio','Patio','2025-03-01','ACTIVA','Sustrato drenante'),
(12,12,'Albahaca cocina','Cocina','2025-06-01','ACTIVA','Cosecha frecuente'),
(13,13,'Orquídea estudio','Estudio','2025-02-27','ACTIVA','Luz filtrada'),
(14,14,'Calatea dormitorio','Dormitorio','2025-05-18','ACTIVA','Evitar sol directo'),
(15,15,'Cactus balcón','Balcón','2025-01-20','ACTIVA','Riego escaso');

INSERT INTO insumos (id_insumo,clave_sku,nombre,precio_unitario,stock_actual) VALUES
(1,'FERT-001','Fertilizante universal líquido',89.50,25),
(2,'FERT-002','Abono orgánico humus 1 kg',65.00,40),
(3,'SUST-001','Sustrato universal 5 L',75.00,30),
(4,'SUST-002','Sustrato para cactus 5 L',82.00,20),
(5,'MACE-001','Maceta plástica 15 cm',35.00,50),
(6,'MACE-002','Maceta de barro 20 cm',58.00,35),
(7,'MACE-003','Maceta plástica 25 cm',48.00,28),
(8,'PIED-001','Piedra volcánica 2 kg',45.00,40),
(9,'PERL-001','Perlita 4 L',52.00,25),
(10,'COCO-001','Fibra de coco 5 L',60.00,18),
(11,'ASPE-001','Aspersor 500 ml',38.00,30),
(12,'HERR-001','Tijeras de poda',120.00,10),
(13,'TUTO-001','Tutor de bambú',12.00,100),
(14,'NEEM-001','Aceite de neem 250 ml',95.00,12),
(15,'JABO-001','Jabón potásico 500 ml',110.00,1);   -- stock = 1 a propósito: prueba de concurrencia (U4)

-- Cuidados: 3 registros antiguos (REVISION de 2025, para el DELETE) y el resto de noviembre 2026.
-- La planta 15 queda sin cuidados a propósito (para el LEFT JOIN).
INSERT INTO registro_cuidado (id_registro,id_planta,id_tipo_cuidado,id_usuario,fecha_cuidado,cantidad,unidad,nota) VALUES
(1,1,6,2,'2025-03-10 09:00:00',NULL,NULL,'Revisión antigua'),
(2,3,6,2,'2025-04-12 09:00:00',NULL,NULL,'Revisión antigua'),
(3,8,6,2,'2025-05-20 09:00:00',NULL,NULL,'Revisión antigua'),
(4,1,1,2,'2026-11-01 09:00:00',0.50,'L','Riego regular'),
(5,2,1,4,'2026-11-02 09:00:00',0.30,'L',NULL),
(6,3,1,6,'2026-11-03 09:00:00',0.20,'L',NULL),
(7,4,1,8,'2026-11-04 09:00:00',0.25,'L',NULL),
(8,5,1,10,'2026-11-05 09:00:00',0.40,'L',NULL),
(9,6,2,12,'2026-11-06 09:00:00',0.10,'kg','Abono orgánico'),
(10,7,1,14,'2026-11-07 09:00:00',0.30,'L',NULL),
(11,8,1,2,'2026-11-08 09:00:00',0.15,'L',NULL),
(12,9,5,4,'2026-11-09 09:00:00',NULL,NULL,'Limpieza de hojas'),
(13,10,1,6,'2026-11-10 09:00:00',0.40,'L',NULL),
(14,11,3,8,'2026-11-11 09:00:00',NULL,NULL,'Poda ligera'),
(15,12,1,10,'2026-11-12 09:00:00',0.20,'L',NULL),
(16,13,6,12,'2026-11-13 09:00:00',NULL,NULL,'Inspección visual'),
(17,14,1,14,'2026-11-14 09:00:00',0.30,'L',NULL),
(18,1,1,2,'2026-11-08 09:00:00',0.50,'L',NULL),
(19,1,2,4,'2026-11-10 09:00:00',0.05,'kg','Fertilizante líquido'),
(20,2,1,4,'2026-11-09 09:00:00',0.30,'L',NULL),
(21,3,1,6,'2026-11-20 09:00:00',0.20,'L',NULL),
(22,4,1,8,'2026-11-18 09:00:00',0.25,'L',NULL),
(23,5,1,10,'2026-11-10 09:00:00',0.40,'L',NULL),
(24,6,1,12,'2026-11-13 09:00:00',0.30,'L',NULL),
(25,7,1,14,'2026-11-13 09:00:00',0.30,'L',NULL),
(26,8,1,2,'2026-11-22 09:00:00',0.15,'L',NULL),
(27,10,1,6,'2026-11-17 09:00:00',0.40,'L',NULL),
(28,12,1,10,'2026-11-15 09:00:00',0.20,'L',NULL),
(29,12,2,10,'2026-11-20 09:00:00',0.05,'kg','Abono orgánico'),
(30,1,1,2,'2026-11-15 09:00:00',0.50,'L',NULL),
(31,1,1,2,'2026-11-22 09:00:00',0.50,'L',NULL),
(32,2,3,4,'2026-11-25 09:00:00',NULL,NULL,'Poda de puntas'),
(33,13,1,12,'2026-11-20 09:00:00',0.25,'L',NULL),
(34,14,1,14,'2026-11-21 09:00:00',0.30,'L',NULL),
(35,9,1,4,'2026-11-12 09:00:00',0.30,'L',NULL);

INSERT INTO uso_insumo (id_registro,id_insumo,cantidad) VALUES
(9,2,1),(19,1,1),(29,2,1);

-- ---------------------------------------------------------------------
-- 2.1 UPDATE condicional y DELETE controlado
-- (SQL_SAFE_UPDATES se desactiva solo para estas sentencias, por si usas Workbench)
-- ---------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

-- UPDATE: ajuste de precios por inflación (+5 %) solo en fertilizantes
UPDATE insumos SET precio_unitario = ROUND(precio_unitario * 1.05, 2)
WHERE clave_sku LIKE 'FERT-%';

-- UPDATE: cambio de ubicación de una planta
UPDATE plantas SET ubicacion = 'Ventana' WHERE id_planta = 1;

-- DELETE controlado: revisiones con más de un año de antigüedad
DELETE FROM registro_cuidado
WHERE id_tipo_cuidado = 6 AND fecha_cuidado < DATE_SUB(CURDATE(), INTERVAL 1 YEAR);

SET SQL_SAFE_UPDATES = 1;

-- ---------------------------------------------------------------------
-- 2.2 y 2.3 Consultas, funciones, conversión, agrupamiento y ordenamiento
-- ---------------------------------------------------------------------
-- Funciones de cadena, fecha (TIMESTAMPDIFF) y conversión (CAST / CONVERT)
SELECT UPPER(nombre) AS planta_mayuscula,
       CONCAT(ubicacion,' / ',estado) AS resumen,
       TIMESTAMPDIFF(MONTH, fecha_adquisicion, CURDATE()) AS meses_con_nosotros,
       TIMESTAMPDIFF(DAY, fecha_adquisicion, CURDATE()) AS dias_con_nosotros,
       CAST(id_planta AS CHAR) AS id_texto,
       CONVERT(fecha_adquisicion, CHAR) AS fecha_texto
FROM plantas
ORDER BY ubicacion, nombre;

-- Agregación (COUNT, SUM, AVG, MAX) + GROUP BY + HAVING + ORDER BY multicriterio
SELECT t.nombre AS tipo_cuidado,
       COUNT(*) AS total_eventos,
       SUM(COALESCE(r.cantidad,0)) AS cantidad_total,
       ROUND(AVG(r.cantidad),2) AS cantidad_promedio,
       MAX(r.fecha_cuidado) AS ultimo_evento
FROM registro_cuidado r
JOIN tipos_cuidado t ON t.id_tipo_cuidado = r.id_tipo_cuidado
GROUP BY t.nombre
HAVING COUNT(*) >= 2
ORDER BY total_eventos DESC, t.nombre ASC;

-- Plantas por ubicación (solo ubicaciones con más de una planta)
SELECT ubicacion, COUNT(*) AS total_plantas
FROM plantas
GROUP BY ubicacion
HAVING COUNT(*) > 1
ORDER BY total_plantas DESC, ubicacion;

-- ---------------------------------------------------------------------
-- 2.4 JOINs
-- ---------------------------------------------------------------------
-- INNER JOIN: historial con planta, especie, tipo de cuidado y usuario
SELECT p.nombre AS planta, e.nombre_comun AS especie, t.nombre AS cuidado,
       r.fecha_cuidado, u.nombre_completo
FROM registro_cuidado r
JOIN plantas p ON p.id_planta = r.id_planta
JOIN especies e ON e.id_especie = p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado = r.id_tipo_cuidado
JOIN usuarios u ON u.id_usuario = r.id_usuario
ORDER BY r.fecha_cuidado DESC;

-- LEFT JOIN: plantas que aún no tienen cuidados registrados
SELECT p.id_planta, p.nombre
FROM plantas p
LEFT JOIN registro_cuidado r ON r.id_planta = p.id_planta
WHERE r.id_registro IS NULL;

-- LEFT JOIN: insumos que nunca se han utilizado
SELECT i.id_insumo, i.nombre
FROM insumos i
LEFT JOIN uso_insumo u ON u.id_insumo = i.id_insumo
WHERE u.id_uso IS NULL;

-- ---------------------------------------------------------------------
-- 2.5 Subconsultas
-- ---------------------------------------------------------------------
-- Escalar en WHERE: insumos con precio superior al promedio
SELECT nombre, precio_unitario FROM insumos
WHERE precio_unitario > (SELECT AVG(precio_unitario) FROM insumos)
ORDER BY precio_unitario DESC;

-- Escalar en WHERE: especies que se riegan con menos frecuencia que el promedio
SELECT nombre_comun, intervalo_riego_dias FROM especies
WHERE intervalo_riego_dias > (SELECT AVG(intervalo_riego_dias) FROM especies);

-- EXISTS: plantas con algún cuidado durante noviembre de 2026
SELECT p.nombre FROM plantas p
WHERE EXISTS (SELECT 1 FROM registro_cuidado r
              WHERE r.id_planta = p.id_planta
                AND r.fecha_cuidado >= '2026-11-01' AND r.fecha_cuidado < '2026-12-01');

-- IN: usuarios con más de 3 cuidados registrados en noviembre de 2026
SELECT nombre_completo FROM usuarios
WHERE id_usuario IN (SELECT id_usuario FROM registro_cuidado
                     WHERE fecha_cuidado >= '2026-11-01' AND fecha_cuidado < '2026-12-01'
                     GROUP BY id_usuario HAVING COUNT(*) > 3);

-- ---------------------------------------------------------------------
-- 2.6 Operadores SET
-- ---------------------------------------------------------------------
-- UNION (elimina duplicados): directorio de plantas y especies
SELECT 'PLANTA' AS categoria, nombre AS etiqueta, ubicacion AS detalle FROM plantas
UNION
SELECT 'ESPECIE', nombre_comun, nombre_cientifico FROM especies;

-- UNION ALL (conserva todo): usuarios del sistema y plantas, con su rol institucional
SELECT 'USUARIO' AS categoria, nombre_completo AS etiqueta, perfil AS detalle FROM usuarios
UNION ALL
SELECT 'PLANTA', nombre, estado FROM plantas;

-- ---------------------------------------------------------------------
-- 2.7 Vistas
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_ultimos_cuidados AS
SELECT p.id_planta, p.nombre AS planta, e.nombre_comun AS especie, t.nombre AS tipo_cuidado,
       r.fecha_cuidado, r.cantidad, r.unidad, r.nota
FROM registro_cuidado r
JOIN plantas p ON p.id_planta = r.id_planta
JOIN especies e ON e.id_especie = p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado = r.id_tipo_cuidado;

CREATE OR REPLACE VIEW vw_resumen_cuidado_mensual AS
SELECT DATE_FORMAT(r.fecha_cuidado,'%Y-%m') AS mes, e.nombre_comun AS especie,
       t.nombre AS tipo_cuidado, COUNT(*) AS total_eventos,
       SUM(COALESCE(r.cantidad,0)) AS cantidad_total
FROM registro_cuidado r
JOIN plantas p ON p.id_planta = r.id_planta
JOIN especies e ON e.id_especie = p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado = r.id_tipo_cuidado
GROUP BY DATE_FORMAT(r.fecha_cuidado,'%Y-%m'), e.nombre_comun, t.nombre;

-- Verificación sugerida:
-- SELECT * FROM vw_resumen_cuidado_mensual ORDER BY mes, especie;
