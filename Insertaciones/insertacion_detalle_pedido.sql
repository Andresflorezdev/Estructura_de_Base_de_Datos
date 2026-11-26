INSERT INTO detalle_pedido (
    id_pedido,
    id_libro,
    cantidad,
    precio_unitario
)
VALUES
-- Pedido 1
(1, 'LIB001', 3, 65000),

-- Pedido 2
(2, 'LIB002', 5, 55000),
(2, 'LIB005', 2, 38000),

-- Pedido 3
(3, 'LIB003', 1, 48000),

-- Pedido 4
(4, 'LIB001', 6, 65000),
(4, 'LIB006', 1, 52000),

-- Pedido 5
(5, 'LIB002', 4, 55000),
(5, 'LIB004', 1, 42000);