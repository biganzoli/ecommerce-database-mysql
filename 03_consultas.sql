USE loja_virtual;

-- 1. JOIN: pedidos com nome do cliente
SELECT p.id_pedido, c.nome AS cliente, p.data_pedido, p.status
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
ORDER BY p.data_pedido;

-- 2. JOIN múltiplo: itens de cada pedido com produto e categoria
SELECT p.id_pedido, pr.nome AS produto, cat.nome AS categoria,
       i.quantidade, i.preco_unitario,
       i.quantidade * i.preco_unitario AS subtotal
FROM itens_pedido i
JOIN pedidos p     ON p.id_pedido = i.id_pedido
JOIN produtos pr   ON pr.id_produto = i.id_produto
JOIN categorias cat ON cat.id_categoria = pr.id_categoria
ORDER BY p.id_pedido;

-- 3. Valor total de cada pedido
SELECT p.id_pedido, c.nome AS cliente,
       SUM(i.quantidade * i.preco_unitario) AS total_pedido
FROM pedidos p
JOIN clientes c     ON c.id_cliente = p.id_cliente
JOIN itens_pedido i ON i.id_pedido = p.id_pedido
GROUP BY p.id_pedido, c.nome
ORDER BY total_pedido DESC;

-- 4. Faturamento total (ignora pedidos cancelados)
SELECT SUM(i.quantidade * i.preco_unitario) AS faturamento_total
FROM itens_pedido i
JOIN pedidos p ON p.id_pedido = i.id_pedido
WHERE p.status <> 'cancelado';

-- 5. Faturamento por categoria
SELECT cat.nome AS categoria,
       SUM(i.quantidade * i.preco_unitario) AS faturamento
FROM itens_pedido i
JOIN produtos pr    ON pr.id_produto = i.id_produto
JOIN categorias cat ON cat.id_categoria = pr.id_categoria
JOIN pedidos p      ON p.id_pedido = i.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY cat.nome
ORDER BY faturamento DESC;

-- 6. Produtos mais vendidos (quantidade)
SELECT pr.nome, SUM(i.quantidade) AS unidades_vendidas
FROM itens_pedido i
JOIN produtos pr ON pr.id_produto = i.id_produto
JOIN pedidos p   ON p.id_pedido = i.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY pr.nome
ORDER BY unidades_vendidas DESC
LIMIT 5;

-- 7. Faturamento mensal
SELECT DATE_FORMAT(p.data_pedido, '%Y-%m') AS mes,
       SUM(i.quantidade * i.preco_unitario) AS faturamento
FROM pedidos p
JOIN itens_pedido i ON i.id_pedido = p.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY mes
ORDER BY mes;

-- 8. Melhores clientes (total gasto)
SELECT c.nome, COUNT(DISTINCT p.id_pedido) AS qtd_pedidos,
       SUM(i.quantidade * i.preco_unitario) AS total_gasto
FROM clientes c
JOIN pedidos p      ON p.id_cliente = c.id_cliente
JOIN itens_pedido i ON i.id_pedido = p.id_pedido
WHERE p.status <> 'cancelado'
GROUP BY c.id_cliente, c.nome
ORDER BY total_gasto DESC;

-- 9. Recebido por forma de pagamento
SELECT forma_pagamento, COUNT(*) AS qtd, SUM(valor) AS total_recebido
FROM pagamentos
GROUP BY forma_pagamento;

-- 10. LEFT JOIN: pedidos sem pagamento registrado
SELECT p.id_pedido, p.status, c.nome AS cliente
FROM pedidos p
JOIN clientes c ON c.id_cliente = p.id_cliente
LEFT JOIN pagamentos pg ON pg.id_pedido = p.id_pedido
WHERE pg.id_pagamento IS NULL;

-- 11. HAVING: categorias com faturamento acima de R$ 500
SELECT cat.nome AS categoria, SUM(i.quantidade * i.preco_unitario) AS faturamento
FROM itens_pedido i
JOIN produtos pr    ON pr.id_produto = i.id_produto
JOIN categorias cat ON cat.id_categoria = pr.id_categoria
GROUP BY cat.nome
HAVING faturamento > 500;
