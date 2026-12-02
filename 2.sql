USE vendas_lab2_db;

-- ---------------------------------------------------------------------
-- Tarefa 2
-- Liste cada cliente e a quantidade total de produtos solicitados, 
-- ordenados pela maior quantidade total.
-- ---------------------------------------------------------------------
SELECT  clientes.nome_cliente, SUM(pedidos.quantidade) AS quantidade_total
FROM pedidos
INNER JOIN clientes ON pedidos.id_cliente = clientes.id_cliente
GROUP BY clientes.nome_cliente
ORDER BY quantidade_total DESC;