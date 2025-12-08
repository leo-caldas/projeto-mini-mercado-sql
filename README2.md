**DESCRIÇÃO DE VIEWS**
  - **VIEW 1: Ranking de Clientes (vw_ranking_clientes)**
    - **Objetivo:** O objetivo dessa view é facilitar o entendimento/organização de quais clientes geram mais receita para o Mini Mercado. Dessa forma, podem ser realizadas ações de recompensas para os principais da rede e de cada unidade
    - **Tabelas que compõem:** Clientes 
  - **VIEW 2: Ranking de Unidades (vw_ranking_unidades)**
    - **Objetivo:** Assim como o ranking de clientes, o objetivo dessa view é facilitar o entendimento de quais unidades geram mais lucro/receita. Podendo gerar recompensas e dar mais clareza sobre onde devem ser investidos mais recursos
    - **Tabelas que compõem:** Unidades (fornece os dados da loja) e Vendas (fornece os dados transacionais para o cálculo de faturamento)

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**DESCRIÇÃO DE FUNCTIONS**
  - **FUNCTION 1: Faturamento da Unidade (fn_faturamento_unidade)**
    - **Objetivo:** O objetivo dessa function é agir como uma calculadora de ROI de cada unidade. Ela recebe o ID de uma unidade e retorna o total vendido nela até o momento
    - **Tabelas que compõem:** Vendas (a função realiza uma leitura nessa tabela, filtrando pela coluna unidade_id) 
  - **FUNCTION 2: Ticket Médio por Cliente (fn_ticket_medio_cliente)**
    - **Objetivo:** Essa função tem como objetivo qualificar o perfil de consumo de cada cliente calculando o ticket médio das compras dele
    - **Tabelas que compõem:** Vendas (a função acessa o histórico de compras filtrando pelo cliente_id e aplica a função AVG sobre os valores totais)

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**DESCRIÇÃO DE STORED PROCEDURES**
  - **STORED PROCEDURE 1: Registro de vendas (sp_registrar_venda)**
    - **Objetivo:** O objetivo dessa SP é garantir a integridade e consistência dos dados no momento da venda, de forma que não falte nenhum dado no registro
    - **Tabelas que compõem:** Produtos, vendas e carrinho
  - **STORED PROCEDURE 2: Atualizar preço do produto (sp_atualizar_preco_produto)**
    - **Objetivo:** O objetivo dessa SP é facilitar a manutenção dos produtos na parte de atualização de preços e garantir que não falte nenhum dado quando forem feitas alterações
    - **Tabelas que compõem:** Produtos

---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

**DESCRIÇÃO DE TRIGGERS**
  - **TRIGGER 1: Registro de venda - Clientes (trg_nova_venda_cliente)**
    - **Objetivo:** Atualizar o perfil do cliente com informações de vendas (total_gasto e data_ultima_compra)
    - **Tabelas que compõem:** Vendas e Clientes
  - **TRIGGER 2: Registro de venda - Produtos (trg_nova_venda_produto)**
    - **Objetivo:** Atualizar os produtos com informações de vendas (total_vendido e qtd_vendas)
    - **Tabelas que compõem:** Vendas e Produtos
