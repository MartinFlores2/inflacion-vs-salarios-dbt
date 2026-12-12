-- Capa Bronze: copia fiel de los CSV originales de datos.gob.ar (INDEC).
-- Sin limpieza: la transformacion la hace dbt (capa staging).
-- Ejecutar en Databricks SQL Editor. Los CSV se suben antes al volume raw_csv.

CREATE SCHEMA IF NOT EXISTS workspace.inflacion_bronze;
CREATE VOLUME IF NOT EXISTS workspace.inflacion_bronze.raw_csv;

CREATE OR REPLACE TABLE workspace.inflacion_bronze.salarios_raw AS
SELECT * FROM read_files(
  '/Volumes/workspace/inflacion_bronze/raw_csv/indice-salarios-periodicidad-mensual-base-octubre-2016.csv',
  format => 'csv', header => true);

CREATE OR REPLACE TABLE workspace.inflacion_bronze.ipc_raw AS
SELECT * FROM read_files(
  '/Volumes/workspace/inflacion_bronze/raw_csv/indice-precios-al-consumidor-nivel-general-base-diciembre-2016-mensual.csv',
  format => 'csv', header => true);