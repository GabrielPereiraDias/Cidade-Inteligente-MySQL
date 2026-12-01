CREATE DATABASE IF NOT EXISTS cantina_aula;
USE cantina_aula;
CREATE TABLE estoque (
id INT PRIMARY KEY,
nome VARCHAR(40) NOT NULL,
saldo INT NOT NULL
) ENGINE=InnoDB;
CREATE TABLE venda (
id INT PRIMARY KEY,
qtd INT NOT NULL
) ENGINE=InnoDB;
INSERT INTO estoque VALUES (1, 'Suco', 10);

DELIMITER $$
CREATE PROCEDURE ver_estoque(IN p_id INT)
BEGIN
SELECT nome, saldo
FROM estoque
WHERE id = p_id;
END$$ -- Aqui termina o CREATE PROCEDURE inteiro.
DELIMITER ;

CALL ver_estoque(1);
CALL ver_estoque(99);

START TRANSACTION;
UPDATE estoque SET saldo = saldo + 10
WHERE id = 1;
SELECT saldo FROM estoque WHERE id = 1;

COMMIT;
SELECT saldo FROM estoque WHERE id = 1;

START TRANSACTION;
UPDATE estoque SET saldo = saldo - 3
WHERE id = 1;
SELECT saldo FROM estoque WHERE id = 1;

ROLLBACK;
SELECT saldo FROM estoque WHERE inomed = 1;



 