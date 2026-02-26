-- 1. Crie o banco de dados: db_pizzaria_legal
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

-- 2. Crie a tabela tb_categorias (2 atributos além da PK)
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    descricao VARCHAR(255) NOT NULL, -- Ex: Salgada, Doce, Vegana
    tamanho VARCHAR(50),             -- Ex: Brotinho, Média, Grande
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_pizzas (4 atributos além da PK)
CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    ingredientes VARCHAR(500),
    preco DECIMAL(8,2),              -- Usando Decimal para valores monetários
    borda_recheada BOOLEAN,          -- Atributo extra relevante
    categoria_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Criar a Foreign Key da tb_categorias na tb_pizzas
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5. Insira 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (descricao, tamanho) VALUES 
('Salgada Tradicional', 'Grande'),
('Salgada Especial', 'Média'),
('Doce', 'Brotinho'),
('Vegana', 'Grande'),
('Premium', 'Família');

-- 6. Insira 8 registros na tabela tb_pizzas (com Chave Estrangeira)
INSERT INTO tb_pizzas (nome, ingredientes, preco, borda_recheada, categoria_id) VALUES 
('Mussarela', 'Molho, mussarela e orégano', 40.00, false, 1),
('Calabresa', 'Molho, calabresa e cebola', 45.50, true, 1),
('Margherita', 'Mussarela, manjericão e tomate', 55.00, false, 2),
('Chocolate com Morango', 'Chocolate ao leite e morangos frescos', 35.00, false, 3),
('Frango com Catupiry', 'Frango desfiado e catupiry original', 60.00, true, 2),
('Shimeji Veg', 'Cogumelos shimeji e queijo vegano', 85.00, false, 4),
('Trufa Negra', 'Azeite trufado e cogumelos especiais', 110.00, true, 5),
('Moda da Casa', 'Mussarela, presunto, ovos e palmito', 52.00, true, 2);

-- 7. SELECT: pizzas cujo valor seja maior do que R$ 45,00
SELECT * FROM tb_pizzas WHERE preco > 45.00;

-- 8. SELECT: pizzas cujo valor esteja no intervalo R$ 50,00 e R$ 100,00
SELECT * FROM tb_pizzas WHERE preco BETWEEN 50.00 AND 100.00;

-- 9. SELECT utilizando LIKE: pizzas que possuam a letra M no nome
SELECT * FROM tb_pizzas WHERE nome LIKE '%M%';

-- 10. SELECT utilizando INNER JOIN (unindo tb_pizzas com tb_categorias)
SELECT tb_pizzas.nome, tb_pizzas.preco, tb_categorias.descricao 
FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_categorias.id = tb_pizzas.categoria_id;

-- 11. SELECT utilizando INNER JOIN: apenas pizzas de uma categoria específica (Ex: Doces)
SELECT tb_pizzas.nome, tb_pizzas.preco, tb_categorias.descricao 
FROM tb_pizzas 
INNER JOIN tb_categorias ON tb_categorias.id = tb_pizzas.categoria_id
WHERE tb_categorias.descricao = 'Doce';