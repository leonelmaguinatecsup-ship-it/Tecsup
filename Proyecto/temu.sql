CREATE DATABASE temu;

USE temu;

SELECT * INTO temu_backup FROM temu;

WITH duplicados AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY goods_id ORDER BY goods_id) AS fila
    FROM temu
)
DELETE FROM duplicados WHERE fila > 1;

DELETE FROM temu WHERE sales_volume IS NULL;

DELETE FROM temu WHERE price <= 0;

SELECT COUNT(*) AS total_filas FROM temu;

SELECT * FROM temu;