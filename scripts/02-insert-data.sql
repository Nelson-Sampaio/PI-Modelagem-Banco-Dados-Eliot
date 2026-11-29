-- 1. Fornecedor (500)
INSERT INTO fornecedor (id, nome_empresa, cnpj, email, telefone)
SELECT 
    i, 
    'Fornecedor ' || i, 
    LPAD(i::TEXT, 14, '0'), 
    'fornecedor' || i || '@fabrica.com',
    '(16) 9999-' || LPAD(i::TEXT, 4, '0')
FROM generate_series(1, 500) AS i;

-- 2. Seller (500)
INSERT INTO seller (id, nome_loja, email, cnpj, endereco_rua, endereco_numero, data_cadastro)
SELECT 
    i, 
    'Loja ' || i, 
    'seller' || i || '@loja.com', 
    LPAD((i + 1000)::TEXT, 14, '0'),
    'Rua das Vendas', 
    i, 
    '2025-01-01'::DATE + (i || ' days')::INTERVAL
FROM generate_series(1, 500) AS i;

-- 3. Marketplace (500)
INSERT INTO marketplace (id, nome, taxa_comissao)
SELECT 
    i, 
    'Marketplace ' || i, 
    (10 + (i % 20))::DECIMAL(5,2)
FROM generate_series(1, 500) AS i;

-- 4. Configuracao_Fiscal (500 registros)
INSERT INTO configuracao_fiscal (id, seller_id, regime_tributario, inscricao_estadual, certificado_digital)
SELECT i, i, CASE WHEN i % 2 = 0 
THEN 'Simples Nacional' 
ELSE 'Lucro Presumido' 
END, 'IE-' || LPAD(i::TEXT, 8, '0'), 
CASE WHEN i % 3 = 0 
THEN TRUE 
ELSE FALSE 
END
FROM generate_series(1, 500) AS i;

-- 5. Telefone_Seller (500)
INSERT INTO telefone_seller (id, seller_id, telefone)
SELECT 
    i, 
    (i % 500) + 1, 
    '(11) 8888-' || LPAD(i::TEXT, 4, '0')
FROM generate_series(1, 500) AS i;

-- 6. Seller_Marketplace (500)
INSERT INTO seller_marketplace (seller_id, marketplace_id, token_api, status_conexao)
SELECT 
    i, 
    (i % 500) + 1, 
    'TOKEN-' || i, 
    CASE WHEN i % 2 = 0 THEN 'Ativo' ELSE 'Inativo' END
FROM generate_series(1, 500) AS i;

-- 7. Produto (500)
INSERT INTO produto (id, fornecedor_id, nome, sku, preco_custo, descricao)
SELECT 
    i, 
    (i % 500) + 1, 
    'Produto ' || i, 
    'SKU-' || LPAD(i::TEXT, 5, '0'), 
    (50 + (i % 100))::DECIMAL(10,2),
    'Descrição do produto ' || i
FROM generate_series(1, 500) AS i;

-- 8. Estoque (500)
INSERT INTO estoque (produto_id, quantidade_principal, quantidade_apoio, quantidade_critico)
SELECT 
    i, 
    (i % 100), 
    (i % 20), 
    (i % 5)
FROM generate_series(1, 500) AS i;

-- 9. Pedido (500)
INSERT INTO pedido (id, seller_id, produto_id, quantidade, valor_total, status, data_pedido, data_pagamento)
SELECT 
    i, 
    (i % 500) + 1, 
    (i % 500) + 1, 
    (i % 5) + 1, 
    ((i % 5) + 1) * 100.00, 
    CASE WHEN i % 3 = 0 THEN 'Pago' ELSE 'Aguardando Pagamento' END,
    '2025-03-01'::DATE + (i || ' days')::INTERVAL,
    CASE WHEN i % 3 = 0 THEN '2025-03-02'::DATE + (i || ' days')::INTERVAL ELSE NULL END
FROM generate_series(1, 500) AS i;

-- 10. Ordem_Producao (500)
INSERT INTO ordem_producao (id, produto_id, quantidade, setor_atual, urgente, data_criacao)
SELECT 
    i, 
    (i % 500) + 1, 
    (i % 20) + 1, 
    CASE WHEN i % 4 = 0 THEN 'Corte' WHEN i % 4 = 1 THEN 'Costura' WHEN i % 4 = 2 THEN 'Almoxarifado' ELSE 'Estoque' END, 
    CASE WHEN i % 5 = 0 THEN TRUE ELSE FALSE END,
    '2025-04-01'::DATE + (i || ' days')::INTERVAL
FROM generate_series(1, 500) AS i;