A unidade de cliente seguida será a chave customer_unique_id, a escolha é justificada pela sua unicidade diante das tabelas,
permitindo acompanhar o cliente de forma única. O que prova a escolha que é que customer_id possui 99 mil linhas distintas enquanto customer_unique_id possui 96 mil linhas distintas, ou seja se repete mais representando um cliente que comprou mais de 1 vez

Os pedidos possuem 8 status diferentes:
- shipped(1107 linhas) 
- unavailable(609 linhas)
- invoiced(314 linhas)
- created(5 linhas)
- approved(2 linhas)
- processing(301 linhas)
- delivered(96478 linhas)
- canceled(625 linhas)

O único status considerado será o delivered. A justificativa é que ele comprova que o pedido foi comprado,aprovado e entregue, enquantos os outros status representam incerteza. Ademais o status delivered representa 97.02% dos pedidos, oque já é uma margem mais do que suficiente para análise.

Como essa análise deseja saber também quando cada cliente gasta na empresa, será necessário incluir o valor do frete na análise. O pagamento total reflete na soma entre preço do produto e valor do frete, ou seja o quanto o cliente gastou no pedido.

A data de referencia será a ultima data de compra de um pedido no dataset


