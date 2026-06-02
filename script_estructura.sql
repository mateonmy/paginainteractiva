-- SCRIPT DE CREACIÓN DE TABLAS - PROYECTO CUIDADO PERSONAL KIDS
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    correo VARCHAR(100) UNIQUE NOT NULL,
    clave VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL,
    estado VARCHAR(15) DEFAULT 'ACTIVO'
);

CREATE TABLE bitacora (
    id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES usuarios(id) ON DELETE CASCADE,
    accion VARCHAR(255) NOT NULL,
    fecha_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserción inicial del Administrador para la calificación
INSERT INTO usuarios (nombre, correo, clave, role, estado) 
VALUES ('Admin Mateo', 'admin@correo.com', 'admin1234', 'ADMINISTRADOR', 'ACTIVO');