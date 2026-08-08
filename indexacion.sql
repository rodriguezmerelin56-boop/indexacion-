=====CREACIÓN DE TABLAS===== ##
*/
-- Tabla Clientes
CREATE TABLE clientes (
    id_cliente     SERIAL        PRIMARY KEY,
    nombre         VARCHAR(100)  NOT NULL,
    apellido       VARCHAR(100)  NOT NULL,
    email          VARCHAR(150)  UNIQUE NOT NULL,
    telefono       VARCHAR(20),
    direccion      VARCHAR(255),
    fecha_registro DATE          DEFAULT CURRENT_DATE
);

-- Tabla Productos
CREATE TABLE productos (
    id_producto  SERIAL        PRIMARY KEY,
    nombre       VARCHAR(150)  NOT NULL,
    descripcion  TEXT,
    precio       NUMERIC(10,2) NOT NULL,
    stock        INT           NOT NULL DEFAULT 0,
    categoria    VARCHAR(100)
);

-- Tabla Compras

/*
	=====INSERCIÓN DE DATOS ===== ##
*/

-- Clientes
INSERT INTO clientes (nombre, apellido, email, telefono)
SELECT
    'Nombre_'   || i,
    'Apellido_' || i,
    'cliente'   || i || '@email.com',
    '555-' || LPAD(i::TEXT, 7, '0')
FROM generate_series(1, 10000) AS i;

-- Productos
INSERT INTO productos (nombre, precio, stock, categoria)
SELECT
    'Producto_' || i,
    (random() * 1000)::NUMERIC(10,2),
    (random() * 500)::INT,
    (ARRAY['Electrónica','Ropa','Alimentos','Hogar','Deportes'])[ceil(random()*5)::INT]
FROM generate_series(1, 1000) AS i;

-- Compras
INSERT INTO compras (id_cliente, id_producto, cantidad, precio_unitario, fecha_compra, estado)
SELECT
    (random() * 9999 + 1)::INT,
    (random() * 999  + 1)::INT,
    (random() * 10   + 1)::INT,
    (random() * 1000)::NUMERIC(10,2),
    NOW() - (random() * INTERVAL '2 years'),
    (ARRAY['pendiente','completada','cancelada'])[ceil(random()*3)::INT]
FROM generate_series(1, 500000) AS i;


EXPLAIN ANALYZE
SELECT *
FROM compras
WHERE id_cliente = 3005;

create index idx_compras_clientes
on compras(id_cliente);

EXPLAIN ANALYZE
SELECT *
FROM compras
WHERE id_cliente = 3005;
