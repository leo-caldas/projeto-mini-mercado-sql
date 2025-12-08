DELIMITER //

CREATE TRIGGER trg_nova_venda_cliente
AFTER INSERT ON vendas
FOR EACH ROW
BEGIN
	UPDATE clientes
	SET 
		total_gasto = COALESCE(total_gasto,0) + NEW.valor_total,
        data_ultima_compra = NEW.data_compra
	WHERE id = NEW.cliente_id;

END
