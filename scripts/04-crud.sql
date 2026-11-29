-- 1. CREATE (Inserir)
INSERT INTO seller (id, nome_loja, email, cnpj, endereco_rua, endereco_numero, data_cadastro) 
VALUES (999, 'Loja Teste CRUD', 'teste@crud.com', '99999999999999', 'Rua Teste', 100, '2025-01-01') RETURNING *;

-- 2. READ (Consultar)
SELECT * FROM seller WHERE id = 999;

-- 3. UPDATE (Atualizar)
UPDATE seller SET nome_loja = 'Loja Teste Alterada' WHERE id = 999 RETURNING *;

-- 4. DELETE (Excluir)
DELETE FROM seller WHERE id = 999 RETURNING *;

-- 5. Provar que excluiu
SELECT * FROM seller WHERE id = 999;