-- Relatório 1: Sellers em ordem alfabética
SELECT nome_loja, email FROM seller ORDER BY nome_loja;

-- Relatório 2: Produtos acima de R$ 100
SELECT nome, sku, preco_custo FROM produto WHERE preco_custo > 100.00 ORDER BY preco_custo DESC;

-- Relatório 3: Pedidos aguardando pagamento
SELECT id, valor_total, data_pedido FROM pedido WHERE status = 'Aguardando Pagamento' ORDER BY data_pedido;

-- Relatório 4: Telefones dos Sellers (JOIN)
SELECT s.nome_loja, t.telefone FROM telefone_seller t JOIN seller s ON s.id = t.seller_id ORDER BY s.nome_loja, t.telefone;

-- Relatório 5: Produtos com estoque principal abaixo de 10
SELECT p.nome, e.quantidade_principal FROM estoque e JOIN produto p ON p.id = e.produto_id WHERE e.quantidade_principal < 10 ORDER BY e.quantidade_principal;

-- Relatório 6: Sellers e seus Pedidos (JOIN Triplo)
SELECT s.nome_loja, p.nome AS produto, ped.quantidade, ped.valor_total FROM pedido ped JOIN seller s ON s.id = ped.seller_id JOIN produto p ON p.id = ped.produto_id ORDER BY s.nome_loja;

-- Relatório 7: Ordens de produção urgentes
SELECT op.id, p.nome AS produto, op.setor_atual FROM ordem_producao op JOIN produto p ON p.id = op.produto_id WHERE op.urgente = TRUE ORDER BY op.id;

-- Relatório 8: Marketplaces do Seller 1
SELECT s.nome_loja, m.nome AS marketplace, sm.status_conexao FROM seller_marketplace sm JOIN seller s ON s.id = sm.seller_id JOIN marketplace m ON m.id = sm.marketplace_id WHERE s.id = 1;

-- Relatório 9: Tempo de processamento dos pedidos (Derivado)
SELECT id, data_pedido, data_pagamento, (data_pagamento - data_pedido) AS dias_processamento FROM pedido WHERE data_pagamento IS NOT NULL ORDER BY dias_processamento DESC;

-- Relatório 10: Fornecedores com produtos em estoque crítico
SELECT f.nome_empresa, p.nome AS produto, e.quantidade_critico FROM fornecedor f JOIN produto p ON p.id = f.id JOIN estoque e ON e.produto_id = p.id WHERE e.quantidade_critico > 0 ORDER BY f.nome_empresa;