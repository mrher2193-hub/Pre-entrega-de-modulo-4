-- =====================================================
-- Consulta 1: Rentabilidad por categoría
-- Problema de negocio:
-- Permite conocer qué categorías generan más ingresos y
-- unidades vendidas para tomar decisiones comerciales.
-- ====================================================

SELECT
    p.categoria,
    SUM(v.cantidad) AS unidades_vendidas,
    SUM(v.cantidad * p.precio) AS ingreso_total
FROM ventas AS v
JOIN productos AS p
ON v.idproducto = p.idproducto
GROUP BY p.categoria
HAVING SUM(v.cantidad) > 2;


-- =====================================================
-- Consulta 2: Clientes escurridizos
-- Problema de negocio:
-- Identifica los clientes registrados que todavía no
-- realizaron ninguna compra.
-- ====================================================

SELECT
    c.idcliente,
    c.nombre,
    c.apellido,
    COALESCE(COUNT(v.idventa), 0) AS compras
FROM clientes AS c
LEFT JOIN ventas AS v
ON c.idcliente = v.idcliente
GROUP BY
    c.idcliente,
    c.nombre,
    c.apellido
HAVING COUNT(v.idventa) = 0;


-- =====================================================
-- Consulta 3: Top de compras por cliente
-- Problema de negocio:
-- Muestra el cliente, el producto comprado y la fecha de
-- su última compra.
-- ====================================================

SELECT
    c.nombre AS cliente,
    c.apellido,
    p.nombre AS producto,
    COUNT(v.idventa) AS cantidad_compras,
    MAX(v.fecha_venta) AS ultima_compra
FROM clientes AS c
JOIN ventas AS v
ON c.idcliente = v.idcliente
JOIN productos AS p
ON v.idproducto = p.idproducto
GROUP BY
    c.nombre,
    c.apellido,
    p.nombre
ORDER BY cantidad_compras DESC;
