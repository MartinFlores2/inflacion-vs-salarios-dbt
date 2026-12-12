with base as (
    select
        indice_tiempo as mes,
        ipc_ng_nacional as nacional,
        ipc_ng_gba as gba,
        ipc_ng_pampeana as pampeana,
        ipc_ng_nea as nea,
        ipc_ng_noa as noa,
        ipc_ng_cuyo as cuyo,
        ipc_ng_patagonia as patagonia
    from {{ source('inflacion_bronze', 'ipc_raw') }}
)

select mes, region, indice_ipc
from base
unpivot (
    indice_ipc for region in (nacional, gba, pampeana, nea, noa, cuyo, patagonia)
)