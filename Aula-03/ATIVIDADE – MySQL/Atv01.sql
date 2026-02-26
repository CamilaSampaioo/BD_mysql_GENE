-- 1. Crie um banco de dados: db_generation_game_online
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

-- 2. Crie a tabela tb_classes (pelo menos 2 atributos além da PK)
CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT,
    tipo_classe VARCHAR(255) NOT NULL, -- Atributo 1
    elemento VARCHAR(255),             -- Atributo 2
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_personagens (4 atributos além da PK)
CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,        -- Atributo 1
    nivel INT,                         -- Atributo 2
    ataque INT,                        -- Atributo 3
    defesa INT,                        -- Atributo 4
    classe_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Crie a Foreign Key da tb_classes na tb_personagens
    FOREIGN KEY (classe_id) REFERENCES tb_classes(id)
);

-- 5. Insira 5 registros na tabela tb_classes
INSERT INTO tb_classes (tipo_classe, elemento) VALUES 
('Guerreiro', 'Terra'),
('Mago', 'Fogo'),
('Arqueiro', 'Vento'),
('Assassino', 'Sombra'),
('Clérigo', 'Luz');

-- 6. Insira 8 registros na tabela tb_personagens (com Chave Estrangeira)
INSERT INTO tb_personagens (nome, nivel, ataque, defesa, classe_id) VALUES 
('Arthur', 50, 2500, 1800, 1),
('Morgana', 45, 3000, 800, 2),
('Robin', 40, 2100, 1200, 3),
('Akali', 48, 2800, 900, 4),
('Celine', 35, 1200, 2500, 5),
('Cronos', 60, 3500, 1500, 1),
('Luna', 42, 1900, 1100, 3),
('Cedrico', 30, 1500, 1300, 2);

-- 7. SELECT: personagens com poder de ataque maior do que 2000
SELECT * FROM tb_personagens WHERE ataque > 2000;

-- 8. SELECT: personagens com poder de defesa no intervalo 1000 e 2000
SELECT * FROM tb_personagens WHERE defesa BETWEEN 1000 AND 2000;

-- 9. SELECT utilizando LIKE: personagens que possuam a letra C no nome
SELECT * FROM tb_personagens WHERE nome LIKE '%C%';

-- 10. SELECT utilizando INNER JOIN (unindo as duas tabelas)
SELECT * FROM tb_personagens 
INNER JOIN tb_classes ON tb_classes.id = tb_personagens.classe_id;

-- 11. SELECT utilizando INNER JOIN: apenas personagens de uma classe específica (ex: Arqueiros)
SELECT tb_personagens.nome, tb_personagens.nivel, tb_classes.tipo_classe 
FROM tb_personagens 
INNER JOIN tb_classes ON tb_classes.id = tb_personagens.classe_id
WHERE tb_classes.tipo_classe = 'Arqueiro';