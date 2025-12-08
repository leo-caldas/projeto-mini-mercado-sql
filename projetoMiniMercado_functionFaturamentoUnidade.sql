CREATE DEFINER=`root`@`localhost` FUNCTION `fn_faturamento_unidade`(id_unidade INT) RETURNS decimal(10,2)
    READS SQL DATA
BEGIN
	DECLARE faturamento DECIMAL (10,2);
    
    SELECT SUM(valor_total) INTO faturamento
    FROM vendas
    WHERE unidade_id = id_unidade;
    IF faturamento IS NULL THEN
		SET faturamento = 0.00;
        END IF;
    
RETURN faturamento;
END