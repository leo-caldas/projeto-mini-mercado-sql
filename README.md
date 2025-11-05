Descrição do projeto:
A ideia do projeto é criar o banco de dados de uma rede de Mini Mercados de condomínio. O objetivo de ter um banco de dados é poder utilizá-los para criar um relacionamento com os clientes e realizar ações de marketing personalizadas.

Tabelas do projeto:
  - Unidade
    - Organizar os dados de cada unidade de Mini Mercado. Saber o endereço, data da inauguração etc...  
  - Categorias
    - Organizar os produtos
  - Produtos
    - Organizar as informações de cada produto  
  - Clientes
    - Organizar os dados pessoais dos clientes
  - Carrinho
    - Organizar os produtos que estão sendo adquiridos
  - Vendas
    - Organizar os dados daquela venda. Quem comprou, o que comprou, quando comprou etc...

 Atributos de cada tabela:
   - Unidade
     - id (PK)
     - endereco
     - data_inauguracao 
   - Categorias
     - id (PK)
     - nome
     - qtd_produtos
   - Produtos
     - id (PK)
     - nome
     - preco
     - categoria_id (FK)
     - estoque
     - qtd_vendas_produto
     - total_vendido
   - Clientes
     - id (PK)
     - nome
     - sobrenome
     - cpf
     - data_nascimento
     - total_gasto
     - data_ultima_compra
     - unidade_id (FK)
   - Carrinho
     - id
     - produto_id (FK)
     - venda_id (FK)
   - Vendas
     - id (PK)
     - cliente_id (FK)
     - unidade_id (FK)
     - produto_id (FK)
     - valor_total
     - qtd_itens
     - data_compra
