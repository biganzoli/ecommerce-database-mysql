USE loja_virtual;

INSERT INTO categorias (nome) VALUES
('Eletrônicos'), ('Livros'), ('Casa'), ('Esportes');

INSERT INTO clientes (nome, email, cidade, estado, data_cadastro) VALUES
('Ana Souza',   'ana@email.com',   'São Paulo',       'SP', '2026-01-10'),
('Bruno Lima',  'bruno@email.com', 'Rio de Janeiro',  'RJ', '2026-02-05'),
('Carla Dias',  'carla@email.com', 'Belo Horizonte',  'MG', '2026-03-12'),
('Diego Rocha', 'diego@email.com', 'São Bernardo do Campo', 'SP', '2026-04-20'),
('Elaine Costa','elaine@email.com','Curitiba',        'PR', '2026-05-30');

INSERT INTO produtos (nome, preco, estoque, id_categoria) VALUES
('Fone Bluetooth',        199.90, 50, 1),
('Smartwatch',            599.00, 20, 1),
('Livro SQL na Prática',   89.90, 100, 2),
('Livro Java Básico',      79.90, 80, 2),
('Jogo de Panelas',       249.00, 30, 3),
('Tênis de Corrida',      349.90, 40, 4),
('Bola de Futebol',        99.90, 60, 4);

INSERT INTO pedidos (id_cliente, data_pedido, status) VALUES
(1, '2026-09-03', 'entregue'),
(2, '2026-09-15', 'entregue'),
(1, '2026-10-02', 'enviado'),
(3, '2026-10-10', 'pago'),
(4, '2026-10-21', 'cancelado'),
(5, '2026-11-05', 'pago'),
(2, '2026-11-12', 'pendente');

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 1, 199.90),
(1, 3, 2,  89.90),
(2, 2, 1, 599.00),
(3, 6, 1, 349.90),
(3, 7, 2,  99.90),
(4, 5, 1, 249.00),
(4, 4, 1,  79.90),
(5, 1, 2, 199.90),
(6, 2, 1, 599.00),
(6, 3, 1,  89.90),
(7, 7, 1,  99.90);

INSERT INTO pagamentos (id_pedido, forma_pagamento, valor, data_pagamento) VALUES
(1, 'pix',    379.70, '2026-09-03'),
(2, 'cartao', 599.00, '2026-09-15'),
(3, 'cartao', 549.70, '2026-10-02'),
(4, 'boleto', 328.90, '2026-10-12'),
(6, 'pix',    688.90, '2026-11-05');
