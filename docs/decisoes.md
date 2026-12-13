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

O único status considerado será o delivered. A justificativa é que ele comprova que o pedido foi comprado,aprovado e entregue, enquantos os outros status representam incerteza. Ademais o status delivered representa 97.02% dos pedidos, já os status cancelado e indisponivel não chegaram a gerar receita, e os outros status não representam uma venda concluída. Excluir esses status da análise representa um perda em pedidos que foram feitos mas ainda não foram concluídos.

Um pedido pode ter várias linhas em orders_payment (2.996 pedidos), porque o cliente pode dividir o pagamento entre formas diferentes, como cartão e voucher. Cada linha é uma parte do valor pago, não uma alternativa. Por isso o valor do pedido é a soma das linhas, calculada por order_id antes de juntar com as demais tabelas, para não duplicar linhas.

Como essa análise deseja saber também quando cada cliente gasta na empresa, será necessário incluir o valor do frete na análise. O pagamento total reflete na soma entre preço do produto e valor do frete, ou seja o quanto o cliente gastou no pedido. 12% dos cliente muda de quintil quando o frete é considerado. Além disso os pedidos onde (preço + frete) é diferente do valor do pagamento, representa apenas 0,3% do total de 96.478 pedidos, logo será irrelevante se o método escolhido for (preço + frete) ou valor de pagamento.

A data de referencia será a ultima data de compra de um pedido no dataset


