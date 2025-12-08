DELIMITER //

CREATE TRIGGER trg_nova_venda_produto
AFTER INSERT ON vendas
FOR EACH ROW
BEGIN
	UPDATE produtos
    SET
		qtd_vendas = COALESCE(qtd_vendas,0) + NEW.qtd_itens,
        total_vendido = COALESCE(total_vendido, 0) + NEW.valor_total
        WHERE id = NEW.produto_id;
END