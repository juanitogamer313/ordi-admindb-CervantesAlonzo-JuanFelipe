USE Cervantes_Alonzo_JuanFelipe;

INSERT INTO empleados (codigo_empleado, nombre, apellido, correo, telefono) VALUES
('EMP001','Juan','Pérez','juan.perez@example.com','9991234567');

INSERT INTO almacenes (codigo, nombre, ciudad, direccion) VALUES
('ALM01','Almacén Mérida','Mérida','Calle 60 #123');

INSERT INTO clientes (codigo_cliente, nombre, contacto, telefono, correo) VALUES
('CLI001','Electronix SA','María López','9992345678','mlopez@electronix.com');

INSERT INTO proveedores (codigo_proveedor, nombre, contacto, telefono, correo) VALUES
('PROV01','Distribuidores MX','Luis García','9993456789','luis.garcia@distmx.com');

INSERT INTO productos (sku, nombre, descripcion, unidad, precio) VALUES
('SKU-USB-C-001','Cable USB C','Cable USB tipo C 1m','pieza',45.50);