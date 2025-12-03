USE Cervantes_Alonzo_JuanFelipe;

CREATE TABLE IF NOT EXISTS roles (
	id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL UNIQUE,
	nombre_mostrar VARCHAR(150) NOT NULL,
	descripcion TEXT,
	creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS permisos (
	id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL UNIQUE,
	descripcion TEXT,
	creado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS rol_permisos (
	rol_id INT NOT NULL,
	permiso_id INT NOT NULL,
	PRIMARY KEY (rol_id, permiso_id),
	CONSTRAINT fk_rp_rol FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE CASCADE,
	CONSTRAINT fk_rp_permiso FOREIGN KEY (permiso_id) REFERENCES permisos(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS empleado_roles (
	empleado_id INT NOT NULL,
	rol_id INT NOT NULL,
	asignado_en TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (empleado_id, rol_id),
	CONSTRAINT fk_er_empleado FOREIGN KEY (empleado_id) REFERENCES empleados(id) ON DELETE CASCADE,
	CONSTRAINT fk_er_rol FOREIGN KEY (rol_id) REFERENCES roles(id) ON DELETE CASCADE
);

INSERT IGNORE INTO permisos (nombre, descripcion) VALUES
('READ','Permiso de lectura (consultas)'),
('WRITE','Permiso de escritura (insertar/registros)'),
('MODIFY','Permiso de modificación (actualizar/eliminar)');

INSERT IGNORE INTO roles (nombre, nombre_mostrar, descripcion) VALUES
('ADMIN','Administrador','Acceso total: leer, escribir y modificar'),
('ALMACENISTA','Almacenista','Acceso para escribir y leer en módulos de almacén'),
('AUXILIAR_ALMACEN','AuxiliarAlmacen','Acceso de solo lectura en almacén');

INSERT IGNORE INTO rol_permisos (rol_id, permiso_id) VALUES
	((SELECT id FROM roles WHERE nombre = 'ADMIN'), (SELECT id FROM permisos WHERE nombre = 'READ')),
	((SELECT id FROM roles WHERE nombre = 'ADMIN'), (SELECT id FROM permisos WHERE nombre = 'WRITE')),
	((SELECT id FROM roles WHERE nombre = 'ADMIN'), (SELECT id FROM permisos WHERE nombre = 'MODIFY')),
	((SELECT id FROM roles WHERE nombre = 'ALMACENISTA'), (SELECT id FROM permisos WHERE nombre = 'READ')),
	((SELECT id FROM roles WHERE nombre = 'ALMACENISTA'), (SELECT id FROM permisos WHERE nombre = 'WRITE')),
	((SELECT id FROM roles WHERE nombre = 'AUXILIAR_ALMACEN'), (SELECT id FROM permisos WHERE nombre = 'READ'));

