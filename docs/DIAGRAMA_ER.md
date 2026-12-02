# Diagrama entidad-relación

```mermaid
erDiagram
    ESPECIES ||--o{ PLANTAS : clasifica
    PLANTAS ||--o{ REGISTRO_CUIDADO : recibe
    TIPOS_CUIDADO ||--o{ REGISTRO_CUIDADO : categoriza
    USUARIOS ||--o{ REGISTRO_CUIDADO : registra
    REGISTRO_CUIDADO ||--o{ USO_INSUMO : consume
    INSUMOS ||--o{ USO_INSUMO : se_usa_en

    ESPECIES {
        int id_especie PK
        varchar nombre_comun
        varchar nombre_cientifico UK
        tinyint horas_luz_diarias
        smallint intervalo_riego_dias
        tinyint humedad_recomendada
        varchar observaciones
    }
    PLANTAS {
        int id_planta PK
        int id_especie FK
        varchar nombre
        varchar ubicacion
        date fecha_adquisicion
        enum estado
        timestamp fecha_registro
        varchar notas_generales
    }
    USUARIOS {
        int id_usuario PK
        varchar nombre_usuario UK
        varchar nombre_completo
        enum perfil
        boolean activo
        timestamp fecha_alta
    }
    TIPOS_CUIDADO {
        int id_tipo_cuidado PK
        varchar nombre UK
        varchar descripcion
    }
    REGISTRO_CUIDADO {
        int id_registro PK
        int id_planta FK
        int id_tipo_cuidado FK
        int id_usuario FK
        datetime fecha_cuidado
        decimal cantidad
        varchar unidad
        varchar nota
    }
    INSUMOS {
        int id_insumo PK
        varchar clave_sku UK
        varchar nombre
        decimal precio_unitario
        int stock_actual
    }
    USO_INSUMO {
        int id_uso PK
        int id_registro FK
        int id_insumo FK
        int cantidad
    }
    BITACORA_AUDITORIA {
        bigint id_evento PK
        varchar tabla_afectada
        varchar accion
        varchar descripcion
        varchar usuario_bd
        timestamp fecha_evento
    }
```

`BITACORA_AUDITORIA` no tiene llaves foráneas: la llenan los triggers de las tablas `registro_cuidado` e `insumos`.

Este diagrama corresponde al script `sql/01_DDL_Esquema_y_Alter.sql`; si cambias el esquema, actualiza también este archivo.
