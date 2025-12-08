CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_venda`(
	IN p_cliente_id INT,
    IN p_unidade_id INT,
    IN p_produto_id INT,
    IN p_qtd INT
)
BEGIN
	DECLARE v_preco DECIMAL (10,2);
    DECLARE v_total DECIMAL (10,2);
    
    SELECT preco INTO v_preco
    FROM produtos
    WHERE id = p_produto_id;
    
    SET v_total = v_preco * p_qtd;
    
    INSERT INTO vendas (valor_total, qtd_itens, data_compra, cliente_id, unidade_id, produto_id)
    VALUES (v_total, p_qtd, NOW(), p_cliente_id, p_unidade_id, p_produto_id);
    
    INSERT INTO carrinho (produto_id, venda_id)
    VALUES (p_produto_id, LAST_INSERT_ID());
END