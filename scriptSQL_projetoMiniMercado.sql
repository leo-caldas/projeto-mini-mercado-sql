CREATE SCHEMA projeto_mercado;

CREATE TABLE unidades (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    cep VARCHAR(9) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    data_inauguracao DATETIME
);

CREATE TABLE categorias (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL UNIQUE,
    qtd_produtos INT NOT NULL
);

CREATE TABLE produtos (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL UNIQUE,
    preco DECIMAL NOT NULL,
    estoque INT NOT NULL, 
    qtd_vendas INT, 
    total_vendido DECIMAL,
    categoria_id INT,
    CONSTRAINT fk_categoria_id
		FOREIGN KEY (categoria_id)
        REFERENCES categorias (id)
);

CREATE TABLE clientes (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(45) NOT NULL,
    sobrenome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    total_gasto DECIMAL,
    data_ultima_compra TIMESTAMP,
    unidade_id INT,
    CONSTRAINT fk_unidade_id_clientes
		FOREIGN KEY (unidade_id)
        REFERENCES unidades (id)
);

CREATE TABLE vendas (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    valor_total DECIMAL NOT NULL,
    qtd_itens INT NOT NULL,
    data_compra TIMESTAMP,
    cliente_id INT,
	CONSTRAINT fk_cliente_id
		FOREIGN KEY (cliente_id)
        REFERENCES clientes (id),
	unidade_id INT,
    CONSTRAINT fk_unidade_id_vendas
		FOREIGN KEY (unidade_id)
        REFERENCES unidades (id),
	produto_id INT,
    CONSTRAINT fk_produto_id_vendas
		FOREIGN KEY (produto_id)
        REFERENCES produtos (id)
);

CREATE TABLE carrinho (
	id INT NOT NULL,
    produto_id INT,
	CONSTRAINT fk_produto_id_carrinho
		FOREIGN KEY (produto_id)
        REFERENCES produtos (id),
	venda_id INT,
    CONSTRAINT fk_venda_id
		FOREIGN KEY (venda_id)
        REFERENCES vendas (id)
);
	
    
    
	
    
    