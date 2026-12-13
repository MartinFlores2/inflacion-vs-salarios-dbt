with referencia as (
    select cast('2016-12-01' as date) as mes, 100.0 as esperado
    union all select cast('2019-12-01' as date), 82.2
    union all select cast('2023-12-01' as date), 64.7
    union all select cast('2024-03-01' as date), 62.1
    union all select cast('2026-09-01' as date), 78.5
)

select
    r.mes,
    r.esperado,
    f.salario_real
from referencia r
left join {{ ref('fct_salario_real') }} f
    on r.mes = f.mes
where f.salario_real is null
   or abs(f.salario_real - r.esperado) > 0.1