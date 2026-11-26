CREATE TYPE rol_usuario AS ENUM (
    'admin',
    'user'
);

CREATE TYPE categoria_libro AS ENUM (
    'literatura_colombiana',
    'poesía_colombiana',
    'Historia_y_Crónicas_de_Colombia',
    'Literatura_infantil_y_Juvenil colombiana',
    'Literatura_contemporánea',
    'Realismo_mágico'
);

CREATE TYPE region_libro AS ENUM (
    'Caribe',
	'Andina',
	'Pacífica',
	'Orinoquía',
	'Amazónica',
	'Insular'
);

CREATE TYPE estado_pedido AS ENUM (
    'pendiente',
    'confirmado',
	'cancelado'
);

CREATE TABLE usuarios (
    id_usuario BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    rol rol_usuario NOT NULL DEFAULT 'user',
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(10),
    password VARCHAR(255) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE
);


CREATE TABLE libro (
    id_libro VARCHAR(10) PRIMARY KEY,
    titulo VARCHAR(200) NOT NULL,
    autor VARCHAR(150) NOT NULL,
    descripcion TEXT,
    editorial VARCHAR(150),
    fecha_publicacion DATE,
	categoria categoria_libro NOT NULL,
	region region_libro NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    imagen_url TEXT,
    activo BOOLEAN DEFAULT TRUE
);


CREATE TABLE pedidos_usuario (
    id_pedido BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_direccion INT,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado estado_pedido NOT NULL DEFAULT 'pendiente',
    subtotal DECIMAL(10,2) NOT NULL,
    costo_envio DECIMAL(10,2),
    total DECIMAL(10,2) NOT NULL,
    id_usuario BIGINT NOT NULL,

    CONSTRAINT fk_pedido_usuario
        FOREIGN KEY (id_usuario)
        REFERENCES usuarios(id_usuario)
);


CREATE TABLE detalle_pedido (
    id_detalle INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_pedido BIGINT NOT NULL,
    id_libro VARCHAR(10) NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedidos_usuario(id_pedido),

    CONSTRAINT fk_detalle_libro
        FOREIGN KEY (id_libro)
        REFERENCES libro(id_libro)
);


CREATE INDEX idx_detalle_pedido_producto
ON detalle_pedido(id_pedido, id_libro);

