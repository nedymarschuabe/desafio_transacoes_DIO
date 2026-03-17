DELIMITER $$

CREATE PROCEDURE criar_pedido(
    IN p_nome VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_valor DECIMAL(10,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    INSERT INTO clientes (nome, email)
    VALUES (p_nome, p_email);

    INSERT INTO pedidos (cliente_id, valor, data_pedido)
    VALUES (LAST_INSERT_ID(), p_valor, NOW());

    COMMIT;
END$$

DELIMITER ;