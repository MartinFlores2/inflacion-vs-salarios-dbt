with ordenado as (
    select
        mes,
        lag(mes) over (order by mes) as mes_anterior
    from {{ ref('fct_salario_real') }}
)

select
    mes,
    mes_anterior
from ordenado
where mes_anterior is not null
  and mes <> add_months(mes_anterior, 1)