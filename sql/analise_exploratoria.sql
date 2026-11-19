-- Arquivo Análise Exploratória
--------------------------------------------------------------------------
-- Objetivo: entender a diferença entre customer_id e customer_unique_id.
-- Achado: 99.441 cadastros, 96.096 pessoas reais
SELECT COUNT(*) AS qtd_registros,
       COUNT(DISTINCT customer_unique_id) AS qtd_clientes,
	   COUNT(DISTINCT customer_id) AS qtd_cadastros
FROM customers;
--------------------------------------------------------------------------
-- Pessoas com mais de um cadastro, da que tem mais para a que tem menos 
-- Maior nº de cadastros de uma pessoa: 17
SELECT customer_unique_id,
	   COUNT(*) qtd_cadastros
FROM customers
GROUP BY customer_unique_id
HAVING COUNT(*) > 1
ORDER BY qtd_cadastros DESC
LIMIT 1;
--------------------------------------------------------------------------
-- Quantidade de pessoas com mais de um cadastro: 2.997. 
SELECT COUNT(*) AS pessoas_com_mais_de_um_cadastro
FROM (SELECT customer_unique_id,
	         COUNT(*) AS qtd_cadastros
             FROM customers
             GROUP BY customer_unique_id
             HAVING COUNT(*) > 1) AS lista;