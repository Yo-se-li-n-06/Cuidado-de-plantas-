-- Unidad 2: DML, consultas y vistas. Usar después del script 01 y solo una vez.
USE cuidado_plantas;

INSERT INTO especies (id_especie,nombre_comun,nombre_cientifico,horas_luz_diarias,intervalo_riego_dias,humedad_recomendada) VALUES
(1,'Monstera deliciosa','Monstera deliciosa',4,7,60),(2,'Poto','Epipremnum aureum',3,7,50),(3,'Sansevieria','Dracaena trifasciata',5,18,35),(4,'Sábila','Aloe vera',6,14,35),(5,'Cuna de Moisés','Spathiphyllum wallisii',3,5,65),(6,'Ficus lyrata','Ficus lyrata',6,7,50),(7,'Cinta','Chlorophytum comosum',4,6,50),(8,'Jade','Crassula ovata',6,14,35),(9,'Helecho espada','Nephrolepis exaltata',3,4,70),(10,'Lavanda','Lavandula angustifolia',8,7,40),(11,'Romero','Salvia rosmarinus',8,7,40),(12,'Albahaca','Ocimum basilicum',6,3,55),(13,'Orquídea mariposa','Phalaenopsis amabilis',3,7,65),(14,'Calatea','Goeppertia makoyana',3,5,70),(15,'Cactus barril','Echinocactus grusonii',8,21,30);

INSERT INTO usuarios (id_usuario,nombre_usuario,nombre_completo,perfil) VALUES
(1,'cuidador01','Usuario de prueba 01','ADMIN'),(2,'cuidador02','Usuario de prueba 02','CUIDADOR'),(3,'cuidador03','Usuario de prueba 03','LECTOR'),(4,'cuidador04','Usuario de prueba 04','CUIDADOR'),(5,'cuidador05','Usuario de prueba 05','LECTOR'),(6,'cuidador06','Usuario de prueba 06','CUIDADOR'),(7,'cuidador07','Usuario de prueba 07','LECTOR'),(8,'cuidador08','Usuario de prueba 08','CUIDADOR'),(9,'cuidador09','Usuario de prueba 09','LECTOR'),(10,'cuidador10','Usuario de prueba 10','CUIDADOR'),(11,'cuidador11','Usuario de prueba 11','LECTOR'),(12,'cuidador12','Usuario de prueba 12','CUIDADOR'),(13,'cuidador13','Usuario de prueba 13','LECTOR'),(14,'cuidador14','Usuario de prueba 14','CUIDADOR'),(15,'cuidador15','Usuario de prueba 15','LECTOR');

INSERT INTO tipos_cuidado (id_tipo_cuidado,nombre,descripcion) VALUES
(1,'RIEGO','Aplicación de agua'),(2,'FERTILIZACION','Aplicación de nutrientes'),(3,'PODA','Retiro de hojas o ramas'),(4,'TRASPLANTE','Cambio de maceta o sustrato'),(5,'LIMPIEZA','Limpieza de hojas'),(6,'REVISION','Inspección general');

INSERT INTO plantas (id_planta,id_especie,nombre,ubicacion,fecha_adquisicion,estado,notas_generales) VALUES
(1,1,'Monstera sala','Sala','2025-02-01','ACTIVA','Luz indirecta'),(2,2,'Poto oficina','Oficina','2025-03-11','ACTIVA','Colgante'),(3,3,'Sansevieria entrada','Entrada','2025-01-15','ACTIVA','Riego moderado'),(4,4,'Sábila cocina','Cocina','2025-04-03','ACTIVA','Sol directo'),(5,5,'Spath pasillo','Pasillo','2025-02-17','ACTIVA','Revisar humedad'),(6,6,'Ficus ventana','Sala','2025-05-05','RECUPERACION','Observar hojas'),(7,7,'Cinta escritorio','Oficina','2025-03-22','ACTIVA',''),(8,8,'Jade terraza','Terraza','2025-01-09','ACTIVA','Buen drenaje'),(9,9,'Helecho baño','Baño','2025-06-12','ACTIVA','Ambiente húmedo'),(10,10,'Lavanda patio','Patio','2025-04-19','ACTIVA','Mucha luz'),(11,11,'Romero patio','Patio','2025-03-01','ACTIVA','Sustrato drenante'),(12,12,'Albahaca cocina','Cocina','2025-06-01','ACTIVA','Cosecha frecuente'),(13,13,'Orquídea estudio','Estudio','2025-02-27','ACTIVA','Luz filtrada'),(14,14,'Calatea dormitorio','Dormitorio','2025-05-18','ACTIVA','Evitar sol directo'),(15,15,'Cactus balcón','Balcón','2025-01-20','ACTIVA','Riego escaso');

INSERT INTO registro_cuidado (id_planta,id_tipo_cuidado,id_usuario,fecha_cuidado,cantidad,unidad,nota) VALUES
(1,1,2,'2026-11-01 09:00:00',0.50,'L','Riego regular'),(2,1,4,'2026-11-02 09:00:00',0.30,'L',''),(3,1,6,'2026-11-03 09:00:00',0.20,'L',''),(4,1,8,'2026-11-04 09:00:00',0.25,'L',''),(5,1,10,'2026-11-05 09:00:00',0.40,'L',''),(6,2,12,'2026-11-06 09:00:00',0.10,'kg','Abono orgánico'),(7,1,14,'2026-11-07 09:00:00',0.30,'L',''),(8,1,2,'2026-11-08 09:00:00',0.15,'L',''),(9,5,4,'2026-11-09 09:00:00',NULL,NULL,'Limpieza de hojas'),(10,1,6,'2026-11-10 09:00:00',0.40,'L',''),(11,3,8,'2026-11-11 09:00:00',NULL,NULL,'Poda ligera'),(12,1,10,'2026-11-12 09:00:00',0.20,'L',''),(13,6,12,'2026-11-13 09:00:00',NULL,NULL,'Inspección visual'),(14,1,14,'2026-11-14 09:00:00',0.30,'L',''),(15,1,2,'2026-11-15 09:00:00',0.10,'L','');

-- CRUD de ejemplo; las instrucciones UPDATE/DELETE están comentadas para evitar alterar la muestra.
-- INSERT INTO plantas (id_especie,nombre,ubicacion) VALUES (1,'Planta nueva','Patio');
-- UPDATE plantas SET ubicacion='Ventana' WHERE id_planta=1;
-- DELETE FROM registro_cuidado WHERE id_registro=15; -- ejemplo controlado; FK no deja borrar plantas con historial.

-- Funciones, agrupamiento, conversión, ordenamiento y HAVING.
SELECT UPPER(nombre) AS planta_mayuscula, CONCAT(ubicacion,' / ',estado) AS resumen,
       CAST(id_planta AS CHAR) AS id_texto
FROM plantas ORDER BY ubicacion, nombre;
SELECT nombre_comun, COUNT(*) AS total_especies,
       AVG(intervalo_riego_dias) AS promedio_dias, MAX(humedad_recomendada) AS humedad_maxima
FROM especies GROUP BY nombre_comun HAVING COUNT(*) >= 1 ORDER BY promedio_dias DESC;

-- INNER JOIN: historial con planta, especie, tipo y usuario.
SELECT p.nombre AS planta,e.nombre_comun AS especie,t.nombre AS cuidado,r.fecha_cuidado,u.nombre_completo
FROM registro_cuidado r JOIN plantas p ON p.id_planta=r.id_planta
JOIN especies e ON e.id_especie=p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado=r.id_tipo_cuidado
JOIN usuarios u ON u.id_usuario=r.id_usuario ORDER BY r.fecha_cuidado DESC;

-- LEFT JOIN: plantas que aún no tienen cuidados registrados.
SELECT p.id_planta,p.nombre FROM plantas p LEFT JOIN registro_cuidado r ON r.id_planta=p.id_planta
WHERE r.id_registro IS NULL;

-- Subconsulta escalar: especies con intervalo de riego superior al promedio.
SELECT nombre_comun,intervalo_riego_dias FROM especies
WHERE intervalo_riego_dias > (SELECT AVG(intervalo_riego_dias) FROM especies);

-- EXISTS: plantas con algún cuidado registrado durante noviembre de 2026.
SELECT p.nombre FROM plantas p WHERE EXISTS (
 SELECT 1 FROM registro_cuidado r WHERE r.id_planta=p.id_planta
 AND r.fecha_cuidado >= '2026-11-01' AND r.fecha_cuidado < '2026-12-01');

-- UNION: directorio unificado de plantas y especies.
SELECT 'PLANTA' AS categoria,nombre AS etiqueta,ubicacion AS detalle FROM plantas
UNION
SELECT 'ESPECIE',nombre_comun,nombre_cientifico FROM especies;

CREATE OR REPLACE VIEW vw_ultimos_cuidados AS
SELECT p.id_planta,p.nombre AS planta,e.nombre_comun AS especie,t.nombre AS tipo_cuidado,
       r.fecha_cuidado,r.cantidad,r.unidad,r.nota
FROM registro_cuidado r JOIN plantas p ON p.id_planta=r.id_planta
JOIN especies e ON e.id_especie=p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado=r.id_tipo_cuidado;

CREATE OR REPLACE VIEW vw_resumen_cuidado_mensual AS
SELECT DATE_FORMAT(r.fecha_cuidado,'%Y-%m') AS mes,e.nombre_comun AS especie,
       t.nombre AS tipo_cuidado,COUNT(*) AS total_eventos,SUM(COALESCE(r.cantidad,0)) AS cantidad_total
FROM registro_cuidado r JOIN plantas p ON p.id_planta=r.id_planta
JOIN especies e ON e.id_especie=p.id_especie
JOIN tipos_cuidado t ON t.id_tipo_cuidado=r.id_tipo_cuidado
GROUP BY DATE_FORMAT(r.fecha_cuidado,'%Y-%m'),e.nombre_comun,t.nombre;
