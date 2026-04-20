 -- 1 Creamos roles
CREATE TABLE roles (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


INSERT INTO roles (nombre) VALUES ('admin'), ('empleado'), ('cliente');

-- 2. creamos la tabla usuarios que depende de roles
CREATE TABLE usuarios (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    
    tipo_documento ENUM('CC', 'TI') NOT NULL, 
    documento VARCHAR(50) NOT NULL UNIQUE, 
    correo VARCHAR(150),
    telefono VARCHAR(20),
    
    -- Restricción: Solo permite 'activo' o 'inactivo'
    estado ENUM('activo', 'inactivo') DEFAULT 'activo', 
    edad INT,
    
    id_rol INT NOT NULL,
    FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);

-- 3 Escriba una consulta SQL para: Contar cuántos usuarios tienen email que termine en @gmail.com
SELECT * FROM usuarios u 
WHERE u.correo like("%@gmail.com");

-- Actualizar estado = 'INACTIVO' donde edad > 60 
UPDATE usuarios 
SET estado = 'INACTIVO' WHERE edad > 60;

-- Eliminar usuarios sin email
DELETE FROM usuarios WHERE correo = null;

