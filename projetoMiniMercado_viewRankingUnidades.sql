CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `vw_ranking_unidades` AS
    SELECT 
        `u`.`id` AS `unidade_id`,
        `u`.`endereco` AS `endereco`,
        COUNT(`v`.`id`) AS `total_vendas_realizadas`,
        SUM(`v`.`valor_total`) AS `faturamento_acumulado`
    FROM
        (`unidades` `u`
        LEFT JOIN `vendas` `v` ON ((`u`.`id` = `v`.`unidade_id`)))
    GROUP BY `u`.`id` , `u`.`endereco`
    ORDER BY `faturamento_acumulado` DESC