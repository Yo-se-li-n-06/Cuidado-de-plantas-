# Diagrama entidad-relación preliminar

```mermaid
erDiagram
    ESPECIES ||--o{ PLANTAS : clasifica
    PLANTAS ||--o{ REGISTRO_CUIDADO : recibe
    TIPOS_CUIDADO ||--o{ REGISTRO_CUIDADO : categoriza
    USUARIOS ||--o{ REGISTRO_CUIDADO : registra

    ESPECIES {
        int id_especie PK
        varchar nombre_comun
        varchar nombre_cientifico UK
        int horas_luz_diarias
        int intervalo_riego_dias
        int humedad_recomendada
    }
    PLANTAS {
        int id_planta PK
        int id_especie FK
        varchar nombre
        varchar ubicacion
        date fecha_adquisicion
        enum estado
        varchar notas_generales
    }
    USUARIOS {
        int id_usuario PK
        varchar nombre_usuario UK
        varchar nombre_completo
        enum perfil
        boolean activo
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
```

El diagrama describe el diseño inicial. Debe cotejarse con el script DDL después de ejecutarlo y corregirlo si se modifica el esquema.
