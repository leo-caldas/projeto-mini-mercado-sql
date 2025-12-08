CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_atualizar_preco_produto`(
	IN p_produto_id INT,
    IN p_novo_preco DECIMAL (10,2)
)
BEGIN
	UPDATE produtos
    SET preco = p_novo_preco
    WHERE id = p_produto_id;
END