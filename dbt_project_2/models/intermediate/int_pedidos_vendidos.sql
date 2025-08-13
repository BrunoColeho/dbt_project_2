{{ config(tags=['vendas']) }}


with pedidos as (
    select
    *
    from {{ ref('stg_pedidos') }}
),

cliente as (
    select * 
    from
    {{ ref('stg_clientes') }}
),

itens_pedidos as (
    select
    *
    from {{ ref('stg_itens_pedidos') }}
),

produtos as (
    select
    *
    from {{ ref('stg_produtos') }}    
),

pagamentos as (
    select
    *
    from {{ ref('stg_pagamentos') }}
),

categorias as (
select
*
from {{ ref('stg_categorias') }}

),

joined as (
    select
    c.nome as nome_cliente,
    c.email,
    p.data_pedido,
    pg.valor,
    pg.metodo,
    p.status,
    pg.data_pagamento,
    pr.nome as nome_produto,
    cat.nome as nome_categoria,
    ip.quantidade,
    ip.preco_unitario,
    from
    pedidos p
    left join cliente c on p.cliente_id = c.id
    left join pagamentos pg on p.id = pg.pedido_id
    left join itens_pedidos ip on p.id = ip.pedido_id
    left join produtos pr on ip.produto_id = pr.id
    left join categorias cat on pr.categoria_id = cat.id
)

select * from joined