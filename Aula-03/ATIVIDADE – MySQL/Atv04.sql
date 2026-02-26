-- 1. Crie o banco de dados: db_cidade_das_carnes
CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

-- 2. Crie a tabela tb_categorias (2 atributos além da PK)
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    descricao VARCHAR(255) NOT NULL, -- Ex: Bovinos, Suínos, Aves
    setor VARCHAR(50) NOT NULL,               -- Ex: Congelados, Frescos
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_produtos (4 atributos além da PK)
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(8,2),
    quantidade_estoque INT,
    unidade_medida VARCHAR(20),      -- Ex: KG, Peça, Bandeja
    categoria_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Criar a Foreign Key da tb_categorias na tb_produtos
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5. Insira 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (descricao, setor) VALUES 
('Bovino', 'Cortes Nobres'),
('Suíno', 'Cortes Tradicionais'),
('Aves', 'Congelados'),
('Embutidos', 'Defumados'),
('Petiscos', 'Diversos');

-- 6. Insira 8 registros na tabela tb_produtos (com Chave Estrangeira)
INSERT INTO tb_produtos (nome, preco, quantidade_estoque, unidade_medida, categoria_id) VALUES 
('Picanha', 89.90, 20, 'KG', 1),
('Costela', 45.00, 15, 'KG', 1),
('Lombo Suíno', 35.00, 10, 'KG', 2),
('Asa de Frango', 22.00, 50, 'KG', 3),
('Coração de Frango', 32.00, 30, 'Bandeja', 3),
('Salame Italiano', 55.00, 12, 'Unidade', 4),
('Cupim', 65.00, 8, 'KG', 1),
('Linguiça Toscana', 28.00, 40, 'KG', 4);

-- 7. SELECT: produtos cujo valor seja maior do que R$ 50,00
SELECT * FROM tb_produtos WHERE preco > 50.00;

-- 8. SELECT: produtos cujo valor esteja no intervalo R$ 50,00 e R$ 150,00
SELECT * FROM tb_produtos WHERE preco BETWEEN 50.00 AND 150.00;

-- 9. SELECT utilizando LIKE: produtos que possuam a letra C no nome
SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

-- 10. SELECT utilizando INNER JOIN (unindo tb_produtos com tb_categorias)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.descricao 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id;

-- 11. SELECT utilizando INNER JOIN: apenas produtos de uma categoria específica (Ex: Aves)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.descricao 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id
WHERE tb_categorias.descricao = 'Aves';