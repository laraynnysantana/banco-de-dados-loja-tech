USE loja_tech;

SELECT nome, email 
FROM clientes;

SELECT nome, preco 
FROM produtos 
WHERE preco < 500.00;

SELECT * 
FROM pedidos 
WHERE status = 'pendente';

SELECT nome, preco 
FROM produtos 
ORDER BY preco DESC;

SELECT id_produto, nome, preco 
FROM produtos 
WHERE nome LIKE '%Monitor%';

SELECT nome, estoque 
FROM produtos 
WHERE id_categoria = 3 AND estoque > 40;

SELECT COUNT(*) AS total_clientes 
FROM clientes;

SELECT SUM(valor_total) AS faturamento_bruto 
FROM pedidos;

SELECT p.nome AS produto, c.nome AS categoria 
FROM produtos p
INNER JOIN categorias c ON p.id_categoria = c.id_categoria;

SELECT p.id_pedido, p.status, p.valor_total 
FROM pedidos p
INNER JOIN clientes c ON p.id_cliente = c.id_cliente
WHERE c.nome = 'Ana Silva';

DROP PROCEDURE IF EXISTS listar_categorias_ativas;
DELIMITER //
CREATE PROCEDURE listar_categorias_ativas()
BEGIN
    SELECT id_categoria, nome, descricao
    FROM categorias
    WHERE ativo = TRUE
    ORDER BY nome ASC;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS buscar_pedidos_por_status;
DELIMITER //
CREATE PROCEDURE buscar_pedidos_por_status(
    IN p_status VARCHAR(20)
)
BEGIN
    SELECT id_pedido, id_cliente, data_pedido, valor_total
    FROM pedidos
    WHERE status = p_status;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS inserir_categoria;
DELIMITER //
CREATE PROCEDURE inserir_categoria(
    IN p_nome VARCHAR(100),
    IN p_descricao TEXT
)
BEGIN
    INSERT INTO categorias (nome, descricao)
    VALUES (p_nome, p_descricao);
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS atualizar_telefone_cliente;
DELIMITER //
CREATE PROCEDURE atualizar_telefone_cliente(
    IN p_id_cliente INT,
    IN p_telefone VARCHAR(15)
)
BEGIN
    UPDATE clientes
    SET telefone = p_telefone
    WHERE id_cliente = p_id_cliente;
END //
DELIMITER ;

DROP PROCEDURE IF EXISTS contar_produtos_categoria;
DELIMITER //
CREATE PROCEDURE contar_produtos_categoria(
    IN p_id_categoria INT,
    OUT p_total INT
)
BEGIN
    SELECT COUNT(*) INTO p_total
    FROM produtos
    WHERE id_categoria = p_id_categoria;
END //
DELIMITER ;
