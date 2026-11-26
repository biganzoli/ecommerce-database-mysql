-- Banco de dados de uma loja virtual (MySQL 8+)
DROP DATABASE IF EXISTS loja_virtual;
CREATE DATABASE loja_virtual CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE loja_virtual;

CREATE TABLE clientes (
    id_cliente    INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    cidade        VARCHAR(80),
    estado        CHAR(2),
    data_cadastro DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE produtos (
    id_produto   INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(120) NOT NULL,
    preco        DECIMAL(10,2) NOT NULL CHECK (preco >= 0),
    estoque      INT NOT NULL DEFAULT 0 CHECK (estoque >= 0),
    id_categoria INT NOT NULL,
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE pedidos (
    id_pedido   INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente  INT NOT NULL,
    data_pedido DATE NOT NULL,
    status      ENUM('pendente','pago','enviado','entregue','cancelado') NOT NULL DEFAULT 'pendente',
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

CREATE TABLE itens_pedido (
    id_item        INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido      INT NOT NULL,
    id_produto     INT NOT NULL,
    quantidade     INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10,2) NOT NULL,  -- preço no momento da compra
    CONSTRAINT fk_item_pedido  FOREIGN KEY (id_pedido)  REFERENCES pedidos(id_pedido),
    CONSTRAINT fk_item_produto FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

CREATE TABLE pagamentos (
    id_pagamento   INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido      INT NOT NULL,
    forma_pagamento ENUM('cartao','pix','boleto') NOT NULL,
    valor          DECIMAL(10,2) NOT NULL,
    data_pagamento DATE,
    CONSTRAINT fk_pagamento_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido)
);
