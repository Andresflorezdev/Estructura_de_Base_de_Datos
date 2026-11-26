INSERT INTO pedidos_usuario (
    id_direccion,
    estado,
    subtotal,
    costo_envio,
    total,
    id_usuario
)
VALUES
(1, 'pendiente', 65000, 8000, 73000, 3),
(2, 'confirmado', 93000, 8000, 101000, 4),
(3, 'cancelado', 48000, 8000, 56000, 5),
(4, 'pendiente', 117000, 0, 117000, 6),
(5, 'confirmado', 97000, 8000, 105000, 3);