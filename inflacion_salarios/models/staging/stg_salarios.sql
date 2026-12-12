select
    indice_tiempo as mes,
    indice_salarios as indice_salarios_nivel_general,
    indice_salarios_registrado,
    indice_salarios_registrado_sector_privado,
    indice_salarios_registrado_sector_publico,
    indice_salarios_no_registrado_sector_privado
from {{ source('inflacion_bronze', 'salarios_raw') }}