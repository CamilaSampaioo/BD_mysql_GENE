-- 1. Crie o banco de dados: db_farmacia_bem_estar
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

-- 2. Crie a tabela tb_categorias (2 atributos além da PK)
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    tipo VARCHAR(255) NOT NULL,       -- Ex: Medicamento, Cosmético, Higiene
    receita_obrigatoria BOOLEAN,      -- Indica se precisa de prescrição médica
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_produtos (4 atributos além da PK)
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    laboratorio VARCHAR(255),
    validade DATE,
    preco DECIMAL(8,2),
    categoria_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Criar a Foreign Key da tb_categorias na tb_produtos
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5. Insira 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (tipo, receita_obrigatoria) VALUES 
('Antibiótico', true),
('Analgesico', false),
('Cosmético', false),
('Suplemento', false),
('Higiene Pessoal', false);

-- 6. Insira 8 registros na tabela tb_produtos (com Chave Estrangeira)
INSERT INTO tb_produtos (nome, laboratorio, validade, preco, categoria_id) VALUES 
('Amoxicilina', 'Medley', '2027-10-20', 65.00, 1),
('Dipirona', 'EMS', '2026-05-15', 12.50, 2),
('Protetor Solar', 'La Roche', '2028-01-10', 95.00, 3),
('Vitamina C', 'Sundown', '2027-08-30', 45.00, 4),
('Shampoo Anticaspa', 'Vichy', '2027-12-05', 70.00, 5),
('Creme Hidratante', 'Cerave', '2028-03-22', 85.00, 3),
('Paracetamol', 'Eurofarma', '2026-09-12', 8.00, 2),
('Azitromicina', 'Aché', '2027-02-14', 55.00, 1);

-- 7. SELECT: produtos cujo valor seja maior do que R$ 50,00
SELECT * FROM tb_produtos WHERE preco > 50.00;

-- 8. SELECT: produtos cujo valor esteja no intervalo R$ 5,00 e R$ 60,00
SELECT * FROM tb_produtos WHERE preco BETWEEN 5.00 AND 60.00;

-- 9. SELECT utilizando LIKE: produtos que possuam a letra C no nome
SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

-- 10. SELECT utilizando INNER JOIN (unindo tb_produtos com tb_categorias)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.tipo 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id;

-- 11. SELECT utilizando INNER JOIN: apenas produtos de uma categoria específica (Ex: Cosméticos)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.tipo 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id
WHERE tb_categorias.tipo = 'Cosmético';