# ecommerce-database-mysql

Banco de dados relacional de uma loja virtual, feito em MySQL 8+.

## O que o projeto demonstra
- Criação de tabelas (`CREATE TABLE`)
- `PRIMARY KEY` e `FOREIGN KEY`
- Relacionamentos 1:N e N:N (pedidos ↔ produtos via `itens_pedido`)
- `JOIN` (INNER e LEFT)
- `GROUP BY` e `HAVING`
- Consultas de vendas e faturamento

## Modelo de dados
```
categorias 1──N produtos 1──N itens_pedido N──1 pedidos N──1 clientes
                                                  │
                                                  1
                                                  │
                                                  N
                                              pagamentos
```

| Tabela | Descrição |
|---|---|
| clientes | Dados de quem compra |
| categorias | Agrupamento de produtos |
| produtos | Itens à venda, com preço e estoque |
| pedidos | Cabeçalho da compra (cliente, data, status) |
| itens_pedido | Produtos de cada pedido, com preço no momento da compra |
| pagamentos | Pagamentos de cada pedido |

## Como executar
```bash
mysql -u root -p < 01_schema.sql
mysql -u root -p < 02_dados.sql
mysql -u root -p < 03_consultas.sql
```

## Consultas incluídas
Pedidos por cliente, total por pedido, faturamento total, por categoria e por mês,
produtos mais vendidos, melhores clientes, recebido por forma de pagamento,
pedidos sem pagamento e categorias acima de uma meta.
