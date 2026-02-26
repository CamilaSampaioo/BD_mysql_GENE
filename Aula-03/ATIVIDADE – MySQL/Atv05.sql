-- 1. Crie o banco de dados: db_construindo_vidas
CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

-- 2. Crie a tabela tb_categorias (2 atributos além da PK)
CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT,
    setor VARCHAR(255) NOT NULL, -- Ex: Hidráulica, Elétrica, Tintas
    disponibilidade BOOLEAN,     -- Se o setor está ativo para vendas
    PRIMARY KEY (id)
);

-- 3. Crie a tabela tb_produtos (4 atributos além da PK)
CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2),         -- Aumentado para 10 dígitos para itens caros
    estoque INT,
    marca VARCHAR(255),
    categoria_id BIGINT,
    PRIMARY KEY (id),
    -- 4. Criar a Foreign Key da tb_categorias na tb_produtos
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

-- 5. Insira 5 registros na tabela tb_categorias
INSERT INTO tb_categorias (setor, disponibilidade) VALUES 
('Hidráulica', true),
('Elétrica', true),
('Pisos e Revestimentos', true),
('Ferramentas', true),
('Iluminação', true);

-- 6. Insira 8 registros na tabela tb_produtos (com Chave Estrangeira)
INSERT INTO tb_produtos (nome, preco, estoque, marca, categoria_id) VALUES 
('Tubo PVC 100mm', 120.00, 50, 'Tigre', 1),
('Fio Flexível 2.5mm', 180.50, 30, 'Sil', 2),
('Porcelanato Bege', 85.00, 100, 'Portobello', 3),
('Chuveiro Elétrico', 145.00, 15, 'Lorenzetti', 2),
('Alicate Universal', 75.00, 25, 'Tramontina', 4),
('Lâmpada LED 12W', 15.00, 200, 'Philips', 5),
('Caixa d Água 500L', 250.00, 5, 'Fortlev', 1),
('Torneira Gourmet', 320.00, 10, 'Deca', 1);

-- 7. SELECT: produtos cujo valor seja maior do que R$ 100,00
SELECT * FROM tb_produtos WHERE preco > 100.00;

-- 8. SELECT: produtos cujo valor esteja no intervalo R$ 70,00 e R$ 150,00
SELECT * FROM tb_produtos WHERE preco BETWEEN 70.00 AND 150.00;

-- 9. SELECT utilizando LIKE: produtos que possuam a letra C no nome
SELECT * FROM tb_produtos WHERE nome LIKE '%C%';

-- 10. SELECT utilizando INNER JOIN (unindo tb_produtos com tb_categorias)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.setor 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id;

-- 11. SELECT utilizando INNER JOIN: apenas produtos de uma categoria específica (Ex: Hidráulica)
SELECT tb_produtos.nome, tb_produtos.preco, tb_categorias.setor 
FROM tb_produtos 
INNER JOIN tb_categorias ON tb_categorias.id = tb_produtos.categoria_id
WHERE tb_categorias.setor = 'Hidráulica';