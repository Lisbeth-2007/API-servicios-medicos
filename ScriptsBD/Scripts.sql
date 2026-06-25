CREATE DATABASE bdserviciosmedicos;
/

CREATE TABLE servicios (
    id INT NOT NULL AUTO_INCREMENT,
    codigo VARCHAR(10) NOT NULL,
    nombre VARCHAR(500) NOT NULL,
    precio DECIMAL(8,2) NOT NULL,
    estado BOOLEAN NOT NULL,
    requiereAutorizacion BOOLEAN NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL,
    PRIMARY KEY (id)
);
/

CREATE TABLE autorizaciones (
    id INT NOT NULL AUTO_INCREMENT,
    nombreAfiliado VARCHAR(200) NOT NULL,
    documentoAfiliado VARCHAR(15) NOT NULL,
    idServicioAutorizado INT NOT NULL,
    estado BOOLEAN NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NULL,
    PRIMARY KEY (id)
);
/