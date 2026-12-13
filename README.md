# ¿Los sueldos le ganan a la inflación? (Argentina, 2016-2026)

**El problema:** el índice de precios (IPC) y el índice de salarios del INDEC se publican por separado y con bases en meses distintos. Compararlos a mano en una planilla es lento y es fácil equivocarse.

**Qué resuelve este proyecto:** los cruza mes a mes en un modelo ordenado y con tests, para responder si los sueldos le ganaron a la inflación y hasta qué mes vale la respuesta.

**Para quién:** cualquiera que necesite esa comparación sin armarla a mano.

## Qué responde hoy

Con base 100 en diciembre de 2016 (primer mes en que existen las dos series), el salario real, es decir, el índice de salarios dividido por el IPC nacional, quedó en **78,5 en septiembre de 2026**. Un salario promedio compra hoy alrededor de un 21,5 % menos que en diciembre de 2016. En marzo de 2024 llegó a 62,1.

## Cómo está armado

- **Bronze:** los CSV originales del INDEC (`data/raw/`) se cargan sin limpiar a tablas de Databricks (`ingesta/01_crear_bronze.sql`).
- **Staging (dbt):** `stg_salarios` renombra columnas y `stg_ipc` pasa las 7 regiones de formato ancho a largo.
- **Final (dbt):** `fct_salario_real` deja un mes por fila, con ambas series en base 100 y el salario real. La base se calcula de los datos, no está escrita a mano.

## Tests

7 tests de dbt, todos en verde:
- Mes único y sin nulos en las columnas clave.
- Continuidad mensual: no puede faltar ningún mes (probado con un hueco forzado para comprobar que falla).
- Reconciliación: el modelo debe coincidir con 5 valores de referencia calculados por separado.

## Límites

- Se usa solo el índice de salarios nivel general y el IPC nacional.
- La ventana común es diciembre 2016 a septiembre 2026 (118 meses). El IPC de octubre 2026 no tiene salario publicado todavía y queda afuera; no se rellena.
- Los CSV se descargaron a mano. Falta automatizar la carga desde la API de datos.gob.ar.

## Cómo correrlo

Requiere un workspace de Databricks con un SQL warehouse y dbt-databricks. Las credenciales van en `~/.dbt/profiles.yml`, fuera del repo.

**Datos:** datos.gob.ar (INDEC). **Estado:** en construcción.