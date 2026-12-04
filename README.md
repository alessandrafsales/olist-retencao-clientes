# Perfil de clientes e retenção: análise de recompra no e-commerce Olist

> **Status: em andamento.** Este README é atualizado conforme o projeto avança.

## Contexto
Este projeto simula o trabalho de uma analista de Marketing e CRM de um marketplace brasileiro. A direção percebeu que a maior parte dos clientes compra uma única vez e quer entender quem são os clientes, quanto valem e onde agir para aumentar a recompra.

## Perguntas de negócio
- Quem são os clientes e onde estão (região, estado, ticket médio)?
- Que percentual de clientes compra mais de uma vez, e como isso evolui ao longo do tempo?
- Quais segmentos de clientes (RFM) concentram a maior parte da receita?
- Que categorias de produto atraem clientes de maior valor?
- A experiência de entrega e a avaliação do cliente influenciam a satisfação e a recompra?

**Público do dashboard:** gerente de Marketing e CRM.

**Decisão esperada:** definir ações de retenção por segmento (reativação, fidelização, cross-sell).

## Dados
- **Fonte:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Conteúdo:** pedidos, clientes, itens, pagamentos, avaliações, produtos e vendedores, em 9 arquivos CSV.
- Os CSVs **não estão neste repositório**. Para reproduzir, baixe-os no link acima e importe para o PostgreSQL.

## Ferramentas
- PostgreSQL (preparação e exploração dos dados com SQL)
- Power BI (modelagem, medidas em DAX e dashboard)
- Git e GitHub (versionamento e documentação)

## Estrutura do repositório
```
├── README.md
├── sql/
│   ├── create_tables.sql        # criação das tabelas
│   └── analise_exploratoria.sql # exploração inicial dos dados
```

## Como reproduzir
1. Baixe os CSVs do Kaggle.
2. Crie um banco de dados no PostgreSQL e execute sql/create_tables.sql.
3. Importe cada CSV na tabela correspondente, mapeando as colunas pelo nome (a ordem das colunas da tabela deve ser igual à do CSV).
4. Execute os scripts de análise na pasta sql/.

## Análises até agora

| Medida | Valor |
|---|---|
| Cadastros (`customer_id`) | 99.441 |
| Pessoas distintas (`customer_unique_id`) | 96.096 |
| Maior número de cadastros de uma mesma pessoa | 17 |
| Pedidos (`order_id`) | 99.441 |
| Status dos pedidos (`order_status`) | 8 |
| Período coberto pelos pedidos | 2016-09-04 21:15:19 - 2018-10-17 17:30:18 |
| Pessoas com mais de um pedido (qualquer status) | 2.997 |
| Recompradores (2+ pedidos entregues) | 2.801 |
| Compradores (1+ pedido entregue) | 93.358 |
| Taxa de recompra | 3,00% |

## Decisões e limitações
 **Três identificadores no Olist**: `order_id` identifica o pedido; `customer_id` é gerado a cada pedido; `customer_unique_id` identifica a pessoa. Por isso, pessoas são contadas por `customer_unique_id` e as tabelas são ligadas por `customer_id`.

 **Erro de importação corrigido**: Na primeira carga, a ordem das colunas da tabela customers estava diferente da do CSV e os dados foram para as colunas erradas, sem mensagem de erro. A contagem de linhas bateu, mas a conferência dos valores revelou o problema. Desde então, a ordem das colunas segue a do CSV e cada importação é validada comparando valores e nomes de coluna.

 **Sem dados de campanhas**: O dataset não traz canais de mídia nem campanhas pagas. A análise foca em perfil, valor, recompra e satisfação do cliente.

 **Período limitado**. Os dados cobrem apenas parte da operação da Olist e não representam o mercado como um todo.

 **Datas de entrega inconsistentes.** Há 8 pedidos no status delivered sem data de entrega e 6 pedidos no status canceled com data de entrega.

 **Critérios de recompra.** Recompra = pessoa com 2 ou mais pedidos com status `delivered`. A base da taxa são as pessoas com pelo menos um pedido `delivered`. Pedidos cancelados ou indisponíveis não contam como compra.

**Pessoas sem pedido entregue.** 2.738 pessoas (96.096 − 93.358) não têm nenhum pedido `delivered` e ficam fora da base da taxa de recompra.

## Próximos passos

- [ ] Importar as demais tabelas e validar cada uma
- [x] Confirmar a taxa de recompra cruzando `customers` e `orders`
- [ ] Construir a segmentação RFM em SQL
- [ ] Modelar o esquema estrela e as medidas em DAX no Power BI
- [ ] Montar o dashboard, os insights e as recomendações
- [ ] Publicar o dashboard e adicionar prints e link a este README

## Autora
**Alessandra Sales | [LinkedIn](https://www.linkedin.com/in/alessandrafsales/) | [GitHub](https://github.com/alessandrafsales)**