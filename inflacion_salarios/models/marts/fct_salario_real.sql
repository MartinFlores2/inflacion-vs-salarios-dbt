{{ config(materialized='table') }}

with salarios as (
    select
        mes,
        indice_salarios_nivel_general as indice_salarios
    from {{ ref('stg_salarios') }}
    where indice_salarios_nivel_general is not null
),

ipc as (
    select
        mes,
        indice_ipc
    from {{ ref('stg_ipc') }}
    where region = 'nacional'
),

meses_comunes as (
    select
        s.mes,
        s.indice_salarios,
        i.indice_ipc
    from salarios s
    inner join ipc i on s.mes = i.mes
),

base as (
    select
        indice_salarios as salarios_base,
        indice_ipc as ipc_base
    from meses_comunes
    where mes = (select min(mes) from meses_comunes)
)

select
    m.mes,
    m.indice_salarios,
    m.indice_ipc,
    m.indice_salarios / b.salarios_base * 100 as salarios_base_100,
    m.indice_ipc / b.ipc_base * 100 as ipc_base_100,
    (m.indice_salarios / b.salarios_base) / (m.indice_ipc / b.ipc_base) * 100 as salario_real
from meses_comunes m
cross join base b
order by m.mes