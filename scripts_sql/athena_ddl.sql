-- Criando o Banco de Dados
CREATE DATABASE IF NOT EXISTS comex_db;

-- Criando a Tabela Fato Externa
CREATE EXTERNAL TABLE IF NOT EXISTS comex_db.fComex (
    co_munc STRING,
    co_pais STRING,
    co_ncm STRING,
    vl_fob DOUBLE
)
PARTITIONED BY (Tipo_Operacao STRING, ano STRING)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ';'
STORED AS TEXTFILE
LOCATION 's3://seu-bucket-comex/dados/'
TBLPROPERTIES ('skip.header.line.count'='1');

-- Recuperando as partições estruturadas no S3
MSCK REPAIR TABLE comex_db.fComex;
