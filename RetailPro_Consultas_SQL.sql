--Consulta 1. Exploración de la estructura de las tablas
SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name IN ('ventas', 'clientes')
ORDER BY table_name, ordinal_position;

--Consulta 2. Identificación del período de ventas disponible
SELECT
    MIN(fecha_venta) AS primera_venta,
    MAX(fecha_venta) AS ultima_venta,
    COUNT(*) AS cantidad_ventas
FROM ventas;

--Consulta 3. Análisis de ventas de los últimos 30 días
SELECT
    clientes.nombre,
    ventas.fecha_venta,
    ventas.cantidad * ventas.precio_unitario AS total_venta
FROM ventas
INNER JOIN clientes
    ON ventas.id_cliente = clientes.id_cliente
WHERE ventas.fecha_venta >= (
    SELECT MAX(fecha_venta) - 29
    FROM ventas
)
ORDER BY ventas.fecha_venta DESC;