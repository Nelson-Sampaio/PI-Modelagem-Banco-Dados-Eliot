# Trabalho Final - Modelagem de Banco de Dados

**Projeto Interdisciplinar: Eliot 1.0 - Sistema de Gestão de Estoque para Dropshipping**

**Aluno:** Nelson Marques Sampaio (e equipe)
**Curso:** Desenvolvimento de Software Multiplataforma (DSM) - Fatec Franca
**Disciplina:** Modelagem de Banco de Dados
**Professor:** MARCIO MAESTRELO FUNES

---

## 1. Cenário

O **Eliot 1.0** é um ecossistema ERP Multilojas desenvolvido como parte do Projeto Interdisciplinar (PI) do curso de DSM. Ele resolve o problema crítico de **"Venda Fantasma"** no modelo de dropshipping, onde múltiplos vendedores (Sellers) anunciam o mesmo produto que já não existe no estoque físico do Fornecedor. 

O sistema conecta Fornecedores e Sellers em tempo real, controlando o **Estoque Triplo** (Principal, Apoio e Crítico), gerenciando o fluxo de pagamento via PIX, emitindo etiquetas de envio e controlando as **Ordens de Produção (OP)** no Kanban da fábrica.

**Entidades Principais:** Seller, Marketplace, Fornecedor, Produto, Estoque, Pedido, Ordem de Produção, entre outras.

---

## 2. Modelagem Conceitual (DER)

O Diagrama Entidade-Relacionamento (DER) foi construído seguindo as regras do Modelo Entidade-Relacionamento (MER), contemplando:
- **Atributos Simples:** Nome, Email, SKU, Preço de Custo.
- **Atributos Compostos:** Endereço do Seller (Rua + Número).
- **Atributos Multivalorados:** Telefones do Seller (tabela separada).
- **Atributos Derivados:** Tempo de Processamento do Pedido (Data de Pagamento - Data do Pedido).
- **Relacionamentos:**
  - **1:1 (Um para Um):** Seller ↔ Configuracao_Fiscal (cada seller tem uma única configuração fiscal).
  - **1:N:** Fornecedor → Produto; Seller → Pedido.
  - **N:N:** Seller ↔ Marketplace (via Seller_Marketplace).

![Diagrama DER](images/DER.png)

---

## 3. Modelagem Lógica Relacional

A transformação do DER para o modelo lógico resultou nas seguintes tabelas:

| Tabela                  | Chave Primária (PK)          | Chaves Estrangeiras (FK)     | Atributos Principais          |
| :---                    | :---                         | :---                         | :---                          |
| **fornecedor**          | `id`                         | -                            | nome_empresa, cnpj, email     |
| **seller**              | `id`                         | -                            | nome_loja, email, cnpj, endereco_rua, endereco_numero |
| **marketplace**         | `id`                         | -                            | nome, taxa_comissao           |
| **configuracao_fiscal** | `id`                         | `seller_id`                  | regime_tributario, inscricao_estadual, certificado_digital |
| **seller_marketplace**  | `seller_id`, `marketplace_id`| `seller_id`, `marketplace_id`| token_api, status_conexao     |
| **produto**             | `id`                         | `fornecedor_id`              | nome, sku, preco_custo, descricao |
| **estoque**             | `produto_id`                 | `produto_id`                 | quantidade_principal, quantidade_apoio, quantidade_critico |
| **pedido**              | `id`                         | `seller_id`, `produto_id`    | quantidade, valor_total, status, data_pedido, data_pagamento |
| **ordem_producao**      | `id`                         | `produto_id`                 | quantidade, setor_atual, urgente, data_criacao |

---

## 4. Modelagem Física (Implementação no Supabase)

As tabelas foram implementadas no Supabase (PostgreSQL) garantindo a integridade referencial com o uso de `PRIMARY KEY` e `FOREIGN KEY`.

### Scripts SQL de Criação

*(Os scripts completos estão disponíveis na pasta `scripts/` do repositório).*

### Prints da Estrutura no Supabase

**1. Criação das Tabelas:**
*Tela mostrando o SQL Editor do Supabase com o script de criação das 10 tabelas executado com sucesso.*

![Tabelas Criadas](images/criandoTabelas.png)

**2. Relação das Tabelas:**
*Visualização do diagrama de relacionamentos gerado automaticamente pelo Supabase.*

![Relações das Tabelas](images/tabelasRealcoes.png)

**3. Tabela de Fornecedores:**
*Estrutura da tabela `fornecedor` no Table Editor.*

![Tabela Fornecedor](images/tabelaFornecedor.png)

**4. Tabela de Sellers:**
*Estrutura da tabela `seller` no Table Editor.*

![Tabela Seller](images/tabelaVendedor.png)

**5. Tabela de Marketplaces:**
*Estrutura da tabela `marketplace` no Table Editor.*

![Tabela Marketplace](images/tabelaMarketplace.png)

**6. Tabela de Configuração Fiscal (Relacionamento 1:1):**
*Estrutura da tabela `configuracao_fiscal` no Table Editor.*

![Tabela Config Fiscal](images/tabelaVendedor_Fiscais.png)

**7. Tabela de Telefones do Seller (Atributo Multivalorado):**
*Estrutura da tabela `telefone_seller` no Table Editor.*

![Tabela Telefone](images/tabelaTelefone_Vendedor.png)

**8. Tabela Seller_Marketplace (Relacionamento N:N):**
*Estrutura da tabela `seller_marketplace` no Table Editor.*

![Tabela Seller Marketplace](images/tabelaMarketplace_Vendedor.png)

**9. Tabela de Produtos:**
*Estrutura da tabela `produto` no Table Editor.*

![Tabela Produto](images/tabelaProduto.png)

**10. Tabela de Estoque Triplo:**
*Estrutura da tabela `estoque` no Table Editor.*

![Tabela Estoque](images/tabelaEstoqueTriplo.png)

**11. Tabela de Pedidos:**
*Estrutura da tabela `pedido` no Table Editor.*

![Tabela Pedido](images/tabelaPedidos1.png)

**12. Tabela de Ordens de Produção:**
*Estrutura da tabela `ordem_producao` no Table Editor.*

![Tabela Ordem Producao](images/tabelaOrdem_Peoducao.png)

---

## 5. Dados

Para simular um ambiente real de operação, o banco de dados foi populado com **500 registros em cada uma das 10 tabelas** (totalizando 5.000 registros).

Para garantir agilidade e consistência, utilizamos a função nativa do PostgreSQL `generate_series` nos scripts de inserção. Isso permitiu criar dados fictícios, mas seguindo as regras de negócio do Eliot 1.0:

- **Pedidos:** 1/3 dos pedidos foram marcados como "Pago" (com `data_pagamento` preenchida) e 2/3 como "Aguardando Pagamento" (`data_pagamento` nula).
- **Estoque Triplo:** As quantidades de Estoque Principal, Apoio e Crítico foram geradas com valores proporcionais para simular produtos em diferentes níveis de alerta.
- **Ordens de Produção:** 20% das ordens foram marcadas como urgentes (`urgente = TRUE`) para simular os gargalos de produção.
- **Datas:** As datas de cadastro, pedidos e produções foram distribuídas ao longo do ano de 2025 para permitir a criação de relatórios temporais.

### Prints dos Dados Inseridos

**Inserção em Massa:**
*Script SQL de inserção em massa (500 registros por tabela) sendo executado no SQL Editor.*

![Inserir Dados](images/inserirDadosFicticios.png)

**Exemplo de Dados na Tabela de Pedidos:**
*Visualização da tabela `pedido` mostrando a consistência entre o status e a data de pagamento.*

![Dados Pedido](images/tabelaPedidos1.png)
![Dados Pedido](images/tabelaPedidos2.png)

**Exemplo de Dados na Tabela de Produtos:**
*Visualização da tabela `produto` com 500 registros de SKUs e preços.*

![Dados Produto](images/tabelaProduto.png)

---

## 6. CRUD

Foram realizadas as quatro operações básicas na tabela `seller`:

- **Create (Inserir):** Criação de um seller temporário (id 999).
- **Read (Consultar):** Busca do seller pelo id.
- **Update (Atualizar):** Alteração do nome da loja.
- **Delete (Excluir):** Exclusão do seller e verificação de que a linha foi removida.

**Print da operação de Create:**
![CRUD Create](images/aplicandoCreate.png)

**Print da operação de Read:**
![CRUD Read](images/aplicandoRead.png)

**Print da operação de Update:**
![CRUD Update](images/aplicandoUpdate.png)

**Print da operação de Delete:**
![CRUD Delete](images/aplicandoDelete.png)

**Confirmação de que o registro foi excluído (Select retornando vazio):**
![Confirmação Delete](images/confirmandoDelete.png)

---

## 7. Relatórios

Foram elaboradas 10 consultas SQL para responder a perguntas de negócio, utilizando `SELECT`, `WHERE`, `ORDER BY` e `JOIN`.

| # | Descrição | Consulta |
| :--- | :--- | :--- |
| 1 | Sellers em ordem alfabética | `SELECT nome_loja, email FROM seller ORDER BY nome_loja;` |
| 2 | Produtos acima de R$ 100 | `SELECT nome, sku, preco_custo FROM produto WHERE preco_custo > 100.00 ORDER BY preco_custo DESC;` |
| 3 | Pedidos aguardando pagamento | `SELECT id, valor_total, data_pedido FROM pedido WHERE status = 'Aguardando Pagamento' ORDER BY data_pedido;` |
| 4 | Telefones dos Sellers (JOIN) | `SELECT s.nome_loja, t.telefone FROM telefone_seller t JOIN seller s ON s.id = t.seller_id ORDER BY s.nome_loja;` |
| 5 | Produtos com estoque baixo | `SELECT p.nome, e.quantidade_principal FROM estoque e JOIN produto p ON p.id = e.produto_id WHERE e.quantidade_principal < 10 ORDER BY e.quantidade_principal;` |
| 6 | Sellers e seus Pedidos (JOIN Triplo) | `SELECT s.nome_loja, p.nome AS produto, ped.quantidade, ped.valor_total FROM pedido ped JOIN seller s ON s.id = ped.seller_id JOIN produto p ON p.id = ped.produto_id ORDER BY s.nome_loja;` |
| 7 | Ordens de produção urgentes | `SELECT op.id, p.nome AS produto, op.setor_atual FROM ordem_producao op JOIN produto p ON p.id = op.produto_id WHERE op.urgente = TRUE ORDER BY op.id;` |
| 8 | Marketplaces do Seller 1 | `SELECT s.nome_loja, m.nome AS marketplace, sm.status_conexao FROM seller_marketplace sm JOIN seller s ON s.id = sm.seller_id JOIN marketplace m ON m.id = sm.marketplace_id WHERE s.id = 1;` |
| 9 | Tempo de processamento (Derivado) | `SELECT id, data_pedido, data_pagamento, (data_pagamento - data_pedido) AS dias_processamento FROM pedido WHERE data_pagamento IS NOT NULL ORDER BY dias_processamento DESC;` |
| 10 | Fornecedores com estoque crítico | `SELECT f.nome_empresa, p.nome AS produto, e.quantidade_critico FROM fornecedor f JOIN produto p ON p.id = f.id JOIN estoque e ON e.produto_id = p.id WHERE e.quantidade_critico > 0 ORDER BY f.nome_empresa;` |

### Prints dos Relatórios

**Exemplo de Relatório Gerado no Supabase:**
*Visualização do resultado de uma das consultas SQL executadas no SQL Editor.*

![Relatório Gerado](images/relatorioGerado.png)

*(Nota: Os demais relatórios seguem a mesma estrutura e foram executados com sucesso, conforme os scripts disponíveis na pasta `scripts/` do repositório).*