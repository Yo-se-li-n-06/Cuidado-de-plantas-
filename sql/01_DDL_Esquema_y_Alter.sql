-- =====================================================================
-- Unidad 1: DDL (Lenguaje de Definición de Datos)
-- Proyecto: Sistema de apoyo al cuidado de plantas (cuidado_plantas)
-- SGBD: MySQL 8.0.16+ (los CHECK solo se aplican desde 8.0.16)
-- Ejecutar UNA vez. Para repetir la prueba: DROP DATABASE cuidado_plantas;
-- =====================================================================
CREATE DATABASE IF NOT EXISTS cuidado_plantas
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cuidado_plantas;

-- ---------------------------------------------------------------------
-- 1.2 Creación del esquema (7 tablas) con constraints (1.2.b)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS especies (
  id_especie INT AUTO_INCREMENT PRIMARY KEY,
  nombre_comun VARCHAR(100) NOT NULL,
  nombre_cientifico VARCHAR(140) NOT NULL UNIQUE,
  horas_luz_diarias TINYINT UNSIGNED NOT NULL DEFAULT 4,
  intervalo_riego_dias SMALLINT UNSIGNED NOT NULL,
  humedad_recomendada TINYINT UNSIGNED NOT NULL DEFAULT 50,
  observaciones VARCHAR(250),
  CONSTRAINT chk_especie_luz CHECK (horas_luz_diarias <= 24),
  CONSTRAINT chk_especie_riego CHECK (intervalo_riego_dias > 0),
  CONSTRAINT chk_especie_humedad CHECK (humedad_recomendada <= 100)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre_usuario VARCHAR(40) NOT NULL UNIQUE,
  nombre_completo VARCHAR(120) NOT NULL,
  perfil ENUM('ADMIN','CUIDADOR','LECTOR') NOT NULL DEFAULT 'LECTOR',
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  fecha_alta TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tipos_cuidado (
  id_tipo_cuidado INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL UNIQUE,
  descripcion VARCHAR(200)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS plantas (
  id_planta INT AUTO_INCREMENT PRIMARY KEY,
  id_especie INT NOT NULL,
  nombre VARCHAR(100) NOT NULL,
  ubicacion VARCHAR(100) NOT NULL,
  fecha_adquisicion DATE,
  estado ENUM('ACTIVA','RECUPERACION','BAJA') NOT NULL DEFAULT 'ACTIVA',
  fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_plantas_especies FOREIGN KEY (id_especie)
    REFERENCES especies(id_especie) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS registro_cuidado (
  id_registro INT AUTO_INCREMENT PRIMARY KEY,
  id_planta INT NOT NULL,
  id_tipo_cuidado INT NOT NULL,
  id_usuario INT NOT NULL,
  fecha_cuidado DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  cantidad DECIMAL(8,2),
  unidad VARCHAR(30),
  nota VARCHAR(250),
  CONSTRAINT chk_cantidad_no_negativa CHECK (cantidad IS NULL OR cantidad >= 0),
  CONSTRAINT fk_cuidado_plantas FOREIGN KEY (id_planta)
    REFERENCES plantas(id_planta) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_cuidado_tipos FOREIGN KEY (id_tipo_cuidado)
    REFERENCES tipos_cuidado(id_tipo_cuidado) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_cuidado_usuarios FOREIGN KEY (id_usuario)
    REFERENCES usuarios(id_usuario) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Inventario de insumos (fertilizantes, sustratos, macetas...). Es el recurso
-- compartido que permite probar concurrencia, stock y bloqueos (Unidades 3, 4 y 5).
CREATE TABLE IF NOT EXISTS insumos (
  id_insumo INT AUTO_INCREMENT PRIMARY KEY,
  clave_sku VARCHAR(20) NOT NULL UNIQUE,
  nombre VARCHAR(100) NOT NULL,
  precio_unitario DECIMAL(8,2) NOT NULL,
  stock_actual INT NOT NULL DEFAULT 0,
  CONSTRAINT chk_insumo_precio CHECK (precio_unitario > 0),
  CONSTRAINT chk_insumo_stock CHECK (stock_actual >= 0)
) ENGINE=InnoDB;

-- Insumos consumidos en cada registro de cuidado (detalle).
CREATE TABLE IF NOT EXISTS uso_insumo (
  id_uso INT AUTO_INCREMENT PRIMARY KEY,
  id_registro INT NOT NULL,
  id_insumo INT NOT NULL,
  cantidad INT NOT NULL,
  CONSTRAINT chk_uso_cantidad CHECK (cantidad > 0),
  CONSTRAINT fk_uso_registro FOREIGN KEY (id_registro)
    REFERENCES registro_cuidado(id_registro) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT fk_uso_insumo FOREIGN KEY (id_insumo)
    REFERENCES insumos(id_insumo) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS bitacora_auditoria (
  id_evento BIGINT AUTO_INCREMENT PRIMARY KEY,
  tabla_afectada VARCHAR(64) NOT NULL,
  accion VARCHAR(32) NOT NULL,
  descripcion VARCHAR(500) NOT NULL,
  usuario_bd VARCHAR(128) NOT NULL,
  fecha_evento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- 1.2.a Modificación posterior del esquema (ALTER TABLE)
-- ---------------------------------------------------------------------
-- (1) Agregar una columna nueva
ALTER TABLE plantas ADD COLUMN notas_generales VARCHAR(300) NULL;
-- (2) Modificar la precisión de un campo decimal (8,2 -> 10,2)
ALTER TABLE insumos MODIFY COLUMN precio_unitario DECIMAL(10,2) NOT NULL;
-- (3) Agregar índices compuestos
ALTER TABLE registro_cuidado ADD INDEX idx_cuidado_planta_fecha (id_planta, fecha_cuidado);
ALTER TABLE plantas ADD INDEX idx_plantas_especie_estado (id_especie, estado);

-- Verificación sugerida (para captura de pantalla):
-- SHOW TABLES;
-- DESCRIBE insumos;
-- SHOW INDEX FROM registro_cuidado;
