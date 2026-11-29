-- 1. Fornecedor
CREATE TABLE fornecedor (
    id INT PRIMARY KEY,
    nome_empresa VARCHAR(100) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL
);

-- 2. Seller
CREATE TABLE seller (
    id INT PRIMARY KEY,
    nome_loja VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    endereco_rua VARCHAR(100) NOT NULL,
    endereco_numero INT NOT NULL,
    data_cadastro DATE NOT NULL
);

-- 3. Marketplace
CREATE TABLE marketplace (
    id INT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    taxa_comissao DECIMAL(5,2) NOT NULL
);

-- 4. Configuracao_Fiscal (1:1 com Seller)
CREATE TABLE configuracao_fiscal (
    id INT PRIMARY KEY,
    seller_id INT NOT NULL UNIQUE REFERENCES seller(id),
    regime_tributario VARCHAR(50) NOT NULL,
    inscricao_estadual VARCHAR(20) NOT NULL,
    certificado_digital BOOLEAN NOT NULL DEFAULT FALSE
);

-- 5. Telefone_Seller (Multivalorado)
CREATE TABLE telefone_seller (
    id INT PRIMARY KEY,
    seller_id INT NOT NULL REFERENCES seller(id),
    telefone VARCHAR(20) NOT NULL
);

-- 6. Seller_Marketplace (N:N)
CREATE TABLE seller_marketplace (
    seller_id INT NOT NULL REFERENCES seller(id),
    marketplace_id INT NOT NULL REFERENCES marketplace(id),
    token_api VARCHAR(100) NOT NULL,
    status_conexao VARCHAR(20) NOT NULL,
    PRIMARY KEY (seller_id, marketplace_id)
);

-- 7. Produto
CREATE TABLE produto (
    id INT PRIMARY KEY,
    fornecedor_id INT NOT NULL REFERENCES fornecedor(id),
    nome VARCHAR(100) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    preco_custo DECIMAL(10,2) NOT NULL,
    descricao TEXT
);

-- 8. Estoque (Triplo)
CREATE TABLE estoque (
    produto_id INT PRIMARY KEY REFERENCES produto(id),
    quantidade_principal INT NOT NULL DEFAULT 0,
    quantidade_apoio INT NOT NULL DEFAULT 0,
    quantidade_critico INT NOT NULL DEFAULT 0
);

-- 9. Pedido
CREATE TABLE pedido (
    id INT PRIMARY KEY,
    seller_id INT NOT NULL REFERENCES seller(id),
    produto_id INT NOT NULL REFERENCES produto(id),
    quantidade INT NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status VARCHAR(30) NOT NULL,
    data_pedido DATE NOT NULL,
    data_pagamento DATE
);

-- 10. Ordem_Producao
CREATE TABLE ordem_producao (
    id INT PRIMARY KEY,
    produto_id INT NOT NULL REFERENCES produto(id),
    quantidade INT NOT NULL,
    setor_atual VARCHAR(30) NOT NULL,
    urgente BOOLEAN NOT NULL DEFAULT FALSE,
    data_criacao DATE NOT NULL
);