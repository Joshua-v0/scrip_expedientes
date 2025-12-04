CREATE DATABASE IF NOT EXISTS parcial_bd;
USE parcial_bd;

-- USUARIOS
CREATE TABLE IF NOT EXISTS Usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    usuario VARCHAR(100) NOT NULL,
    contraseña VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS Login (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_hora_login DATETIME DEFAULT CURRENT_TIMESTAMP,
    estado_login ENUM('exitoso', 'fallido') DEFAULT 'exitoso',
    FOREIGN KEY (usuario_id) REFERENCES Usuarios(id)
);

#ASEGURADORAS
CREATE TABLE IF NOT EXISTS Aseguradoras(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

# ABOGADOS
CREATE TABLE IF NOT EXISTS Abogados(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

-- TIPOS DE PROCESO
CREATE TABLE IF NOT EXISTS TiposProceso(
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL UNIQUE
);

#EXPEDIENTES
CREATE TABLE IF NOT EXISTS Expedientes(
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_expediente INT,
    conductor VARCHAR(100),

    aseguradora_id INT,
    abogado_id INT,
    tipo_proceso_id INT,

    numero_caso INT,
    fecha_inicio DATE,
    fecha_finalizacion DATE,
    juzgado VARCHAR(50),
    formato VARCHAR(50),

    FOREIGN KEY (aseguradora_id) REFERENCES Aseguradoras(id),
    FOREIGN KEY (abogado_id) REFERENCES Abogados(id),
    FOREIGN KEY (tipo_proceso_id) REFERENCES TiposProceso(id)
);
