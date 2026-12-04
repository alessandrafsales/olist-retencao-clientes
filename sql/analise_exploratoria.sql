-- Arquivo Análise Exploratória
--------------------------------------------------------------------------
-- Análise tabela customers
-- Objetivo: entender a diferença entre customer_id e customer_unique_id.
-- Achado: 99.441 cadastros, 96.096 pessoas reais
SELECT COUNT(*) AS qtd_registros,
       COUNT(DISTINCT customer_unique_id) AS qtd_clientes,
	   COUNT(DISTINCT customer_id) AS qtd_cadastros
FROM customers;

-- Pessoas com mais de um cadastro, da que tem mais para a que tem menos 
-- Maior nº de cadastros de uma pessoa: 17
SELECT customer_unique_id,
	   COUNT(*) qtd_cadastros
FROM customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY qtd_cadastros DESC
LIMIT 1;

-- Quantidade de pessoas com mais de um cadastro: 2.997. 
SELECT COUNT(*) AS pessoas_com_mais_de_um_cadastro
FROM (SELECT customer_unique_id,
	         COUNT(*) AS qtd_cadastros
             FROM customers
             GROUP BY customer_unique_id
             HAVING COUNT(*) > 1) AS lista;
--------------------------------------------------------------------------
-- Análise da tabela orders: 99441 pedidos
SELECT COUNT(*) FROM orders;

-- Quantidade de status possíveis: 8; 
SELECT COUNT(DISTINCT order_status) 
FROM orders;

-- Quantidade de pedidos por status:
SELECT order_status,
	   COUNT(*) AS qtd_pedidos
FROM orders
GROUP BY order_status
ORDER BY qtd_pedidos DESC;

-- Período coberto pelos pedidos: 2016-09-04 21:15:19 - 2018-10-17 17:30:18
SELECT MIN(order_purchase_timestamp) AS primeira_compra,
       MAX(order_purchase_timestamp) AS ultima_compra
FROM orders;

-- Quantos nulos há em cada coluna de data:
SELECT COUNT(*)
FROM orders
WHERE order_purchase_timestamp IS NULL;
-- Achado: 0

SELECT COUNT(*)
FROM orders
WHERE order_approved_at IS NULL;
-- Achado: 160

SELECT COUNT(*)
FROM orders
WHERE order_delivered_carrier_date IS NULL;
-- Achado: 1783

SELECT COUNT(*)
FROM orders
WHERE order_delivered_customer_date IS NULL;
-- Achado: 2965

SELECT COUNT(*)
FROM orders
WHERE order_estimated_delivery_date IS NULL;
-- Achado: 0

-- Pedidos sem data de entrega por status:
SELECT order_status,
	   COUNT(*) AS qtd_pedidos
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY qtd_pedidos DESC;
-- Achado: Status em que os pedidos ainda não foram para entrega e delivered tem 8 sem data

-- Status em que há datas de entrega registradas.
SELECT order_status,
	   COUNT(*) AS pedidos_com_data_entrega
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
GROUP BY order_status;
-- Achado: 96470 delivered e 6 canceled

-- Pedidos sem cadastro correspondente em customers (linhas órfãs):
SELECT COUNT(*) AS pedidos_orfaos
FROM orders 
LEFT JOIN customers ON orders.customer_id = customers.customer_id
WHERE customers.customer_id IS NULL;
-- Achado: 0

-- Cadastros sem pedido correspondente em orders:
SELECT COUNT(*) AS cadastros_sem_pedido
FROM customers 
LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.customer_id IS NULL;
-- Achado: 0 (relação um-para-um entre orders e customers)

-- Quantidade de clientes com mais de 1 pedido registrado:  
SELECT COUNT(*) AS pessoas_com_recompra_qualquer_status
FROM (SELECT customers.customer_unique_id
	    FROM orders 
	    JOIN customers ON orders.customer_id = customers.customer_id
		GROUP BY customers.customer_unique_id
		HAVING COUNT(DISTINCT orders.order_id) > 1) AS lista;
-- Achado: 2997

-- Pessoas com mais de um pedido entregue:
SELECT COUNT(*) AS pessoas_com_mais_de_um_entregue
FROM (SELECT customers.customer_unique_id
		FROM orders 
		JOIN customers ON orders.customer_id = customers.customer_id
		WHERE orders.order_status = 'delivered'
		GROUP BY customers.customer_unique_id
		HAVING COUNT(DISTINCT orders.order_id) > 1) AS lista;
-- Achado: 2801

-- Pessoas com mais de um pedido cancelado ou indisponível:
SELECT COUNT(*) AS pessoas_com_mais_de_um_cancelado_ou_indisponivel
FROM (SELECT customers.customer_unique_id
		FROM orders 
		JOIN customers ON orders.customer_id = customers.customer_id
		WHERE order_status IN ('canceled', 'unavailable')
		GROUP BY customers.customer_unique_id
		HAVING COUNT(DISTINCT orders.order_id) > 1) AS lista;
-- Achado: 13

-- Taxa de recompra = pessoas com 2+ pedidos entregues / pessoas com 1+ pedido entregue.
WITH recompradores AS (
         SELECT customers.customer_unique_id
	     FROM orders 
		 JOIN customers ON orders.customer_id = customers.customer_id
		 WHERE orders.order_status = 'delivered'
		 GROUP BY customers.customer_unique_id
		 HAVING COUNT(DISTINCT orders.order_id) > 1
),
compradores AS (
		SELECT customers.customer_unique_id
		FROM orders 
		JOIN customers ON orders.customer_id = customers.customer_id
		WHERE orders.order_status = 'delivered'
		GROUP BY customers.customer_unique_id
)
SELECT (SELECT COUNT(*) FROM recompradores) AS qtd_recompradores,
       (SELECT COUNT(*) FROM compradores)   AS qtd_compradores,
       ROUND((SELECT COUNT(*) FROM recompradores)::numeric / (SELECT COUNT(*) FROM compradores),2) * 100 AS taxa_recompra_pct;
-- Achado: recompradores 2801, compradores 93358, taxa 3,00%
