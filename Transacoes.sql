START TRANSACTION;

INSERT INTO clientes (nome, email)
VALUES ('João Silva', 'joao@email.com');

INSERT INTO pedidos (cliente_id, valor, data_pedido)
VALUES (LAST_INSERT_ID(), 250.00, NOW());

-- Se tudo OK:
COMMIT;

-- Se der erro:
-- ROLLBACK;