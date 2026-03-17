CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    valor DECIMAL(10,2),
    data_pedido DATETIME,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);