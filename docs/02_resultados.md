## Escopo que será analisado:
Serão analisados apenas 3.12% dos clientes, que representam a porcentagem dos clientes que fizeram mais de 1 pedido.

## Pedidos sem item:
Existem 775 pedidos sem item, seus respectivos status são:
- 164 com status cancelado
- 603 com status indisponível
- 5 com status criado
- 2 com status cobrado
- 1 com status despachado

Os últimos 3 citados são pedidos ainda em execução então não representam erro.

## Tabelas com linhas/chaves repetidas:
As tabelas não possuem linhas inteiras repetidas, apenas chaves repetidas, o que não representa um problema. Dentre as chaves repetidas estão:
- customer_id(customers)
- zip_code_prefix(geolocation)
- order_item_id(items)
- order_id(payment)
- order_id(reviews)

## Erros em datas do pedido:
- 0 pedidos foram aprovados antes de serem comprados
- 680 pedidos tem data de entrega da transportadora anterior a data de aprovação
- 20 tem data de entrega do cliente antes anterior a data de entrega da transportadora
Esses 680 é um valor aproximado visto que foram comparados data truncadas em dia, caso tenha ocorrido uma anomalia entre pedidos feito no mesmo dia, isso não teria sido notado. As métricas não serão afetadas por essas datas incosistentes, logo serão desconsideradas.

## Preços com valor 0:
- 0 items com preço 0
- 383 items com frete grátis(não representa problema)
- 9 linhas sem pagamento(suspeito):
    Dentre esses:
    - 3 com status cancelado
    - 4 com status entregue
    - 2 com status despachado

