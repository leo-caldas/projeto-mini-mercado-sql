CREATE 
    ALGORITHM = UNDEFINED 
    DEFINER = `root`@`localhost` 
    SQL SECURITY DEFINER
VIEW `vw_ranking_clientes` AS
    SELECT 
        `c`.`id` AS `cliente_id`,
        CONCAT(`c`.`nome`, ' ', `c`.`sobrenome`) AS `nome_completo`,
        `c`.`unidade_id` AS `unidade_referencia`,
        `c`.`total_gasto` AS `total_gasto`
    FROM
        `clientes` `c`
    ORDER BY `c`.`total_gasto` DESC