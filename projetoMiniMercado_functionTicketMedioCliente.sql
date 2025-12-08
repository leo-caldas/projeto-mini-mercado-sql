CREATE DEFINER=`root`@`localhost` FUNCTION `fn_ticket_medio_cliente`(id_do_cliente INT) RETURNS decimal(10,2)
    READS SQL DATA
BEGIN
	DECLARE media_gasto DECIMAL (10,2);
    SELECT AVG(valor_total) INTO media_gasto
    FROM vendas
    WHERE cliente_id = id_do_cliente;
    IF media_gasto IS NULL THEN
		SET media_gasto = 0.00;
	END IF;
RETURN media_gasto;
END