USE vendas_lab2_db;

-- ---------------------------------------------------------------------
-- Tarefa 4
-- Encontre clientes que fizeram pelo menos dois pedidos em dezembro 
-- de 2023, com cada pedido totalizando mais de R$ 100. Exiba seus
-- nomes e o número de pedidos qualificados.
-- ---------------------------------------------------------------------
SELECT clientes.nome_cliente, COUNT(pedidos.id_pedido) AS total_pedidos
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
WHERE  pedidos.data_pedido >= '2023-12-01'
AND pedidos.data_pedido < '2024-01-01'
AND pedidos.total > 100
GROUP BY clientes.nome_cliente
HAVING COUNT(pedidos.id_pedido) >=2;