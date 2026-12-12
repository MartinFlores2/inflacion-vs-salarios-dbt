# inflacion-vs-salarios-dbt

# ¿Los sueldos le ganan a la inflación? (Argentina, 2016–2026)

**El problema:** el índice de precios (IPC) y el índice de salarios del INDEC se publican por separado, con bases en meses distintos. Compararlos a mano en una planilla es lento y es fácil equivocarse.

**Qué resuelve este proyecto:** los cruza mes a mes en un modelo ordenado, con tests, para responder si los sueldos le ganaron a la inflación y hasta qué mes vale la respuesta.

**Para quién:** cualquiera que necesite esa comparación sin armarla a mano.

**Datos:** datos.gob.ar (INDEC), originales en `data/raw/`. **Estado:** en construcción (Databricks y dbt).