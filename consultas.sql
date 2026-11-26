SELECT
    u.id_usuario,
    u.nombres,
    u.apellidos,
    p.id_pedido,
    p.estado,
    p.total
FROM usuarios u
INNER JOIN pedidos_usuario p
    ON u.id_usuario = p.id_usuario
ORDER BY p.id_pedido;


SELECT
    p.id_pedido,
    u.nombres,
    l.id_libro,
    l.titulo,
    d.cantidad,
    d.precio_unitario,
    d.cantidad * d.precio_unitario AS subtotal_libro
FROM detalle_pedido d
INNER JOIN pedidos_usuario p
    ON d.id_pedido = p.id_pedido
INNER JOIN usuarios u
    ON p.id_usuario = u.id_usuario
INNER JOIN libro l
    ON d.id_libro = l.id_libro
ORDER BY p.id_pedido;

SELECT
    categoria,
    COUNT(*) AS cantidad_libros
FROM libro
GROUP BY categoria
ORDER BY categoria;